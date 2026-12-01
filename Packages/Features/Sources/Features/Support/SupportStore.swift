import DesignSystem
import Foundation
import Observation
import PrayerCore
import StoreKit
import SwiftUI

/// Die Unterstützung mit Zahlung (Phase 24, Spec § 15): die Beträge der Seite „Unterstützen“, die Käufe, der Stand des
/// Abos und die Erinnerung auf der Zeiten-Seite.
///
/// Der Store entsteht einmal mit der App (`RootView`) und hört ab dem Start auf den App Store (`start()`): Käufe, die
/// auf eine Freigabe gewartet haben, Verlängerungen des Abos und offene Transaktionen. Die Seite lädt die Preise, wenn
/// sie erscheint. Was er sich merkt, ist die Erinnerung – auf diesem Gerät, für dieses Gerät.
@MainActor
@Observable
public final class SupportStore {

    /// Wie die App beim Start ausgestattet ist.
    public struct Setup: Sendable {
        /// Wohin die Käufe gehen.
        public enum Backend: Equatable, Sendable {
            /// Zum App Store über StoreKit 2.
            case storeKit
            /// Nirgends: Mock-Preise in Euro und ein fester Ausgang (Debug, Tests).
            case fixture(FixtureSupportBackend.Scenario)
        }

        public var backend: Backend
        /// Wo die Erinnerung ihren Stand ablegt.
        public var reminder: SupportReminderStorage
        /// Zustand der Seite nach dem Laden der Preise, für die Debug-Argumente (`-debugSupport thanks` …).
        public var initialPhase: SupportPhase?
        /// Die Stufe beim Laden, für die Debug-Argumente: die kleinste (`low`) oder die größte (`top`).
        public var initialStep: InitialStep?
        /// Wohin die Seite beim Öffnen scrollt (Debug-Argumente, wie `S.scrollPos` im Prototyp).
        public var initialScroll: SupportScrollTarget?

        /// Die erste oder letzte Stufe.
        public enum InitialStep: Equatable, Sendable {
            case lowest, highest
        }

        public init(
            backend: Backend = .storeKit, reminder: SupportReminderStorage = .userDefaults(suiteName: nil),
            initialPhase: SupportPhase? = nil, initialStep: InitialStep? = nil, initialScroll: SupportScrollTarget? = nil
        ) {
            self.backend = backend
            self.reminder = reminder
            self.initialPhase = initialPhase
            self.initialStep = initialStep
            self.initialScroll = initialScroll
        }

        /// Die ausgelieferte App: App Store und die UserDefaults der App.
        public static let live = Setup()

        /// Mock-Preise ohne Zahlung und ohne fällige Erinnerung – für Aufnahmen mit `-debugFixtureTimes`.
        public static let fixture = Setup(backend: .fixture(FixtureSupportBackend.Scenario()), reminder: .ephemeral(nil))
    }

    // MARK: Zustand

    /// Der Zustand der Seite (`tip.state` im Prototyp).
    public private(set) var phase: SupportPhase = .loading
    /// Die Stufen der einmaligen Unterstützung, die der App Store liefert, und die gewählte.
    public private(set) var ladder = SupportLadder(tiers: [])
    /// Der Preis des Abos; `nil`, wenn der App Store das Abo nicht liefert.
    public private(set) var monthlyPrice: String?
    /// Der Stand des Abos.
    public private(set) var subscription: SupportSubscription = .none
    /// Ob der Stand des Abos gelesen ist. Vorher zeigt die App weder die Erinnerung noch schaltet sie das goldene Icon
    /// aus.
    public private(set) var knowsSubscription = false
    /// Was sich die Erinnerung merkt.
    public private(set) var reminder: SupportReminderRecord
    /// Wohin die Seite beim nächsten Öffnen scrollt (nur Debug-Argumente); gilt einmal.
    public private(set) var pendingScroll: SupportScrollTarget?

    /// Ob das Abo läuft: Abzeichen, goldenes Herz, goldenes Icon, keine Erinnerung (Spec § 15.3).
    public var isSupporter: Bool {
        subscription.isActive
    }

    @ObservationIgnored private let backend: any SupportBackend
    @ObservationIgnored private let reminderStorage: SupportReminderStorage
    @ObservationIgnored private let defaults: UserDefaults?
    @ObservationIgnored private let clock: any AppClock
    @ObservationIgnored private var initialPhase: SupportPhase?
    @ObservationIgnored private var initialStep: Setup.InitialStep?
    @ObservationIgnored private var listener: Task<Void, Never>?

    /// - Parameters:
    ///   - backend: der Weg zum App Store; ohne Angabe nach `setup`.
    ///   - clock: die Uhr der App – für die Erinnerung.
    public init(setup: Setup = .live, backend: (any SupportBackend)? = nil, clock: any AppClock) {
        switch setup.backend {
        case .storeKit:
            self.backend = backend ?? StoreKitSupportBackend()
        case .fixture(let scenario):
            self.backend = backend ?? FixtureSupportBackend(scenario: scenario, now: { clock.now })
        }
        reminderStorage = setup.reminder
        switch setup.reminder {
        case .userDefaults(let suiteName):
            let defaults = suiteName.flatMap { UserDefaults(suiteName: $0) } ?? .standard
            self.defaults = defaults
            reminder = Self.load(from: defaults)
        case .ephemeral(let start):
            defaults = nil
            reminder = start ?? SupportReminderRecord(firstLaunch: clock.now)
        }
        self.clock = clock
        initialPhase = setup.initialPhase
        initialStep = setup.initialStep
        pendingScroll = setup.initialScroll
    }

    // MARK: Start

    /// Beim Start der App: den ersten Start merken, auf den App Store hören und den Stand des Abos lesen. Ein zweiter
    /// Aufruf tut nichts.
    public func start() async {
        guard listener == nil else { return }
        if reminder.firstLaunch == nil {
            reminder.firstLaunch = clock.now
            save()
        }
        listener = backend.listen { [weak self] update in
            await self?.handle(update)
        }
        await refreshSubscription()
    }

    /// Liest den Stand des Abos neu – beim Start, wenn die App wieder vorn ist und wenn die Seite erscheint.
    public func refreshSubscription() async {
        let status = await backend.subscriptionStatus()
        subscription = status.subscription
        knowsSubscription = true
        if let payment = status.lastPayment {
            recordPayment(at: payment)
        }
    }

    // MARK: Seite

    /// Lädt die Preise, wenn die Seite erscheint. Ein Dank oder Hinweis von vorher bleibt stehen.
    public func load() async {
        if !phase.showsAmounts || ladder.isEmpty {
            phase = phase.applying(.startLoading)
        }
        do {
            let products = try await backend.loadProducts()
            let tiers = products.map { SupportTier(productID: $0.id, price: $0.price, displayPrice: $0.displayPrice) }
            var ladder = SupportLadder(tiers: tiers)
            switch initialStep {
            case .lowest: _ = ladder.step(by: -ladder.tiers.count)
            case .highest: _ = ladder.step(by: ladder.tiers.count)
            case nil: if let current = self.ladder.current { ladder.select(productID: current.productID) }
            }
            initialStep = nil
            self.ladder = ladder
            monthlyPrice = products.first { $0.id == SupportProducts.monthlyID }?.displayPrice
            phase = phase.applying(.loaded(hasTiers: !ladder.isEmpty, canMakePayments: backend.canMakePayments))
        } catch is CancellationError {
            return
        } catch {
            phase = phase.applying(.loadFailed)
        }
        if let initial = initialPhase {
            initialPhase = nil
            phase = initial
        }
    }

    /// Minus und Plus: eine Stufe weiter oder zurück.
    public func step(by delta: Int) {
        guard !phase.blocksButtons else { return }
        ladder.step(by: delta)
    }

    /// Kauft die gewählte Stufe oder das Abo. iOS zeigt sein Kauf-Fenster; die Seite zeigt solange den Drehkreis.
    public func buy(_ kind: SupportKind, using action: PurchaseAction?) async {
        let productID: String
        switch kind {
        case .once:
            guard let tier = ladder.current else { return }
            productID = tier.productID
        case .monthly:
            guard monthlyPrice != nil else { return }
            productID = SupportProducts.monthlyID
        }
        let started = phase.applying(.purchaseStarted(kind))
        guard started == .buying(kind) else { return }
        phase = started
        let result = await backend.purchase(productID, using: action)
        phase = phase.applying(.purchaseFinished(kind, result.outcome))
        if let paidAt = result.paidAt {
            recordPayment(at: paidAt)
        }
        if kind == .monthly, result.outcome == .success {
            await refreshSubscription()
        }
    }

    /// „Käufe wiederherstellen“: holt die Käufe dieses Apple Accounts und liest den Stand des Abos neu.
    public func restore() async {
        try? await backend.restore()
        await refreshSubscription()
    }

    /// Der Dank, wenn der App Store einen Kauf meldet, der gewartet hat; Zahlungen zählen für die Erinnerung.
    private func handle(_ update: SupportUpdate) async {
        switch update {
        case .paid(let kind, let date):
            recordPayment(at: date)
            if phase == .pending {
                phase = phase.applying(.approvedLater(kind))
            }
            if kind == .monthly {
                await refreshSubscription()
            }
        case .revoked:
            await refreshSubscription()
        }
    }

    /// Die Seite hat gescrollt, wohin die Debug-Argumente wollten.
    public func didScroll() {
        pendingScroll = nil
    }

    /// Die Seite ist zu: Dank und „Nicht abgeschlossen“ gelten nur bis dahin. Ein Kauf, der auf die Freigabe wartet,
    /// bleibt vermerkt.
    public func pageDidDisappear() {
        switch phase {
        case .thanks, .failed: phase = .ready
        default: break
        }
    }

    // MARK: Erinnerung

    /// Ob das Banner „Unterstütze Vaqt gerne …“ jetzt auf der Zeiten-Seite steht (Spec § 15.4). Erst, wenn der Stand des
    /// Abos bekannt ist – sonst sähe es kurz, wer ein Abo hat.
    public func isReminderDue(at now: Date) -> Bool {
        knowsSubscription && SupportReminder.isDue(at: now, record: reminder, subscriptionActive: isSupporter)
    }

    /// X oder Tippen auf das Banner: die nächsten 10 Tage Ruhe.
    public func dismissReminder() {
        reminder.lastDismissed = clock.now
        save()
    }

    private func recordPayment(at date: Date) {
        guard reminder.lastPayment.map({ $0 < date }) ?? true else { return }
        reminder.lastPayment = date
        save()
    }

    // MARK: Lesen und Schreiben

    /// Der Schlüssel in den UserDefaults der App.
    nonisolated static let key = "support.reminder"

    private static func load(from defaults: UserDefaults) -> SupportReminderRecord {
        guard let data = defaults.data(forKey: key),
              let record = try? JSONDecoder().decode(SupportReminderRecord.self, from: data)
        else { return SupportReminderRecord() }
        return record
    }

    private func save() {
        guard let defaults, let data = try? JSONEncoder().encode(reminder) else { return }
        defaults.set(data, forKey: Self.key)
    }
}

/// Wo die Erinnerung ihren Stand ablegt: in den UserDefaults der App (jedes Gerät für sich, Spec § 15.4) oder nur im
/// Speicher.
public enum SupportReminderStorage: Equatable, Sendable {
    case userDefaults(suiteName: String?)
    /// Nur im Speicher; ohne Startwert gilt der Start jetzt als erster Start – dann ist nichts fällig.
    case ephemeral(SupportReminderRecord?)
}

/// Wohin die Seite „Unterstützen“ beim Öffnen scrollt (`S.scrollPos['pg-support']` im Prototyp).
public enum SupportScrollTarget: String, Equatable, Sendable {
    /// Die Hinweiskarte über den Beträgen (240 im Prototyp).
    case note
    /// Die Gruppe „Einmalig unterstützen“ (420).
    case once
    /// Ganz nach unten (9999).
    case bottom
}
