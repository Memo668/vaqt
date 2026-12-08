#if DEBUG

import DesignSystem
import Foundation
import PrayerCore
import Testing
@testable import Features

/// Unterstützen mit Zahlung (Phase 24, Spec § 15): Preise laden, kaufen, Abo, Erinnerung, Debug-Argumente und das
/// goldene Icon – mit den Mock-Preisen (`FixtureSupportBackend`) statt des App Store.
@MainActor
@Suite("Unterstützen: Store")
struct SupportStoreTests {

    private let start = instant("2026-11-10", "14:25")
    private let german = Locale(identifier: "de_DE")

    private func store(
        _ change: (inout FixtureSupportBackend.Scenario) -> Void = { _ in },
        reminder: SupportReminderRecord? = nil, clock: TestClock? = nil
    ) -> (SupportStore, FixtureSupportBackend, TestClock) {
        let clock = clock ?? TestClock(start)
        var scenario = FixtureSupportBackend.Scenario()
        change(&scenario)
        let backend = FixtureSupportBackend(scenario: scenario, locale: german, now: { clock.now })
        let setup = SupportStore.Setup(backend: .fixture(scenario), reminder: .ephemeral(reminder))
        return (SupportStore(setup: setup, backend: backend, clock: clock), backend, clock)
    }

    // MARK: - Laden

    @Test("lädt 49 Stufen ab 0,99 €, startet bei 2,99 € und kennt den Preis des Abos")
    func loads() async {
        let (store, _, _) = store()
        #expect(store.phase == .loading)
        await store.load()
        #expect(store.phase == .ready)
        #expect(store.ladder.tiers.count == 49)
        #expect(store.ladder.current?.cents == 299)
        #expect(store.ladder.cheapest?.displayPrice == "0,99\u{00A0}€")
        #expect(store.monthlyPrice == "1,99\u{00A0}€")
    }

    @Test("ohne Freigabe der hohen Preise endet Plus bei 999,99 €; ohne Abo fehlt sein Preis")
    func partialProducts() async {
        let (store, _, _) = store { $0.upToCents = SupportProducts.withoutApprovalUpToCents; $0.hasSubscription = false }
        await store.load()
        #expect(store.ladder.tiers.count == 36)
        #expect(store.monthlyPrice == nil)
        store.step(by: 100)
        #expect(store.ladder.current?.cents == 99_999)
    }

    @Test("kein App Store: „Gerade nicht verfügbar“; Käufe gesperrt: „Käufe sind gesperrt“; erneut versuchen")
    func unavailableAndDisabled() async {
        let (unavailable, backend, _) = store { $0.hasProducts = false }
        await unavailable.load()
        #expect(unavailable.phase == .unavailable)
        backend.scenario.hasProducts = true
        await unavailable.load()
        #expect(unavailable.phase == .ready)
        let (disabled, _, _) = store { $0.canMakePayments = false }
        await disabled.load()
        #expect(disabled.phase == .disabled)
    }

    // MARK: - Kaufen

    @Test("einmalig: Kauf der gewählten Stufe, danach der Dank; die Zahlung zählt für die Erinnerung")
    func buyOnce() async {
        let (store, backend, clock) = store()
        await store.load()
        store.step(by: 2)
        await store.buy(.once, using: nil)
        #expect(backend.purchases == [SupportProducts.onceID(cents: 499)])
        #expect(store.phase == .thanks(.once))
        #expect(store.reminder.lastPayment == clock.now)
        // Man kann erneut geben.
        await store.buy(.once, using: nil)
        #expect(backend.purchases.count == 2)
    }

    @Test("abgebrochen: wieder bereit; Fehler: „Nicht abgeschlossen“; Freigabe ausstehend: „Wartet auf Bestätigung“")
    func outcomes() async {
        for (outcome, phase) in [(SupportPurchaseOutcome.cancelled, SupportPhase.ready), (.failed, .failed), (.pending, .pending)] {
            let (store, _, _) = store { $0.outcome = outcome }
            await store.load()
            await store.buy(.once, using: nil)
            #expect(store.phase == phase, "\(outcome)")
            #expect(store.reminder.lastPayment == nil)
        }
    }

    @Test("ein Kauf, der gewartet hat, zeigt nach der Freigabe den Dank; eine Verlängerung allein nicht")
    func approvedLater() async {
        let (store, backend, clock) = store { $0.outcome = .pending }
        await store.start()
        await store.load()
        await store.buy(.once, using: nil)
        #expect(store.phase == .pending)
        await backend.send(.paid(.once, at: clock.now))
        #expect(store.phase == .thanks(.once))
        #expect(store.reminder.lastPayment == clock.now)

        let (ready, readyBackend, _) = self.store()
        await ready.start()
        await ready.load()
        await readyBackend.send(.paid(.monthly, at: start))
        #expect(ready.phase == .ready)
    }

    @Test("monatlich: nach dem Abschluss läuft das Abo – Abzeichen, Herz, keine Erinnerung")
    func buyMonthly() async {
        let (store, backend, _) = store()
        await store.start()
        await store.load()
        #expect(!store.isSupporter)
        await store.buy(.monthly, using: nil)
        #expect(backend.purchases == [SupportProducts.monthlyID])
        #expect(store.phase == .thanks(.monthly))
        #expect(store.subscription == .renewing(on: FixtureSupportBackend.nextMonth(after: start)))
        #expect(store.isSupporter)
    }

    @Test("solange ein Kauf läuft oder die Preise laden, blättern Minus und Plus nicht")
    func noSteppingWhileBusy() async {
        let (store, _, _) = store()
        store.step(by: 1)
        #expect(store.ladder.current == nil)
        await store.load()
        store.step(by: 1)
        #expect(store.ladder.current?.cents == 399)
    }

    @Test("Verlassen der Seite: Dank und Fehler verschwinden, „Wartet“ bleibt")
    func leavingThePage() async {
        let (thanks, _, _) = store()
        await thanks.load()
        await thanks.buy(.once, using: nil)
        thanks.pageDidDisappear()
        #expect(thanks.phase == .ready)
        let (pending, _, _) = store { $0.outcome = .pending }
        await pending.load()
        await pending.buy(.once, using: nil)
        pending.pageDidDisappear()
        #expect(pending.phase == .pending)
    }

    @Test("wiederherstellen fragt den App Store und liest das Abo neu")
    func restore() async {
        let (store, backend, _) = store()
        backend.scenario.subscription = .ending(on: start)
        await store.restore()
        #expect(backend.restoreCount == 1)
        #expect(store.subscription == .ending(on: start))
        #expect(store.isSupporter)
    }

    // MARK: - Erinnerung

    @Test("Erinnerung: erst wenn der Stand des Abos bekannt ist, 10 Tage nach dem ersten Start, nach X 10 Tage Ruhe")
    func reminder() async {
        let clock = TestClock(start)
        let (store, _, _) = store(reminder: SupportReminderRecord(firstLaunch: start.addingTimeInterval(-11 * 86_400)), clock: clock)
        #expect(!store.isReminderDue(at: clock.now))
        await store.start()
        #expect(store.isReminderDue(at: clock.now))
        store.dismissReminder()
        #expect(!store.isReminderDue(at: clock.now))
        #expect(store.isReminderDue(at: clock.now.addingTimeInterval(SupportReminder.interval)))
    }

    @Test("mit laufendem Abo nie; der erste Start zählt ab jetzt")
    func reminderWithSubscription() async {
        let (subscribed, _, _) = store({ $0.subscription = .renewing(on: start) }, reminder: SupportReminderRecord(firstLaunch: .distantPast))
        await subscribed.start()
        #expect(!subscribed.isReminderDue(at: start))
        let (fresh, _, _) = store()
        await fresh.start()
        #expect(fresh.reminder.firstLaunch == start)
        #expect(!fresh.isReminderDue(at: start.addingTimeInterval(9 * 86_400)))
        #expect(fresh.isReminderDue(at: start.addingTimeInterval(10 * 86_400)))
    }

    @Test("die Erinnerung liegt in den UserDefaults der App und übersteht einen Neustart")
    func reminderPersists() async throws {
        let suite = "support.tests.\(UUID().uuidString)"
        defer { UserDefaults().removePersistentDomain(forName: suite) }
        let clock = TestClock(start)
        let first = SupportStore(
            setup: SupportStore.Setup(backend: .fixture(.init()), reminder: .userDefaults(suiteName: suite)), clock: clock
        )
        await first.start()
        first.dismissReminder()
        let second = SupportStore(
            setup: SupportStore.Setup(backend: .fixture(.init()), reminder: .userDefaults(suiteName: suite)), clock: clock
        )
        #expect(second.reminder.firstLaunch == start)
        #expect(second.reminder.lastDismissed == start)
    }

    // MARK: - Debug-Argumente

    @Test("-debugSupport stellt die Zustände der Referenzbilder her", arguments: [
        ("thanks", SupportPhase.thanks(.once), SupportScrollTarget.note),
        ("pending", .pending, .note),
        ("failed", .failed, .note),
        ("buying", .buying(.once), .once),
        ("sub-thanks", .thanks(.monthly), .note),
    ])
    func debugPhases(argument: String, phase: SupportPhase, scroll: SupportScrollTarget) async throws {
        let options = LaunchOptions(arguments: ["-debugFixtureTimes", "-debugSupport", argument])
        #expect(options.problems.isEmpty)
        let setup = try #require(options.supportSetup(now: start))
        #expect(setup.initialPhase == phase)
        #expect(setup.initialScroll == scroll)
        let store = SupportStore(setup: setup, clock: TestClock(start))
        await store.load()
        #expect(store.phase == phase)
    }

    @Test("-debugSupport: Abo, gekündigt, Erinnerung, kleinste und größte Stufe, nicht verfügbar")
    func debugStates() async throws {
        func setup(_ argument: String) throws -> SupportStore.Setup {
            try #require(LaunchOptions(arguments: ["-debugFixtureTimes", "-debugSupport", argument]).supportSetup(now: start))
        }
        let month = FixtureSupportBackend.nextMonth(after: start)
        #expect(try setup("sub").backend == .fixture({ var s = FixtureSupportBackend.Scenario(); s.subscription = .renewing(on: month); return s }()))
        #expect(try setup("sub-ending").initialScroll == .bottom)
        #expect(try setup("amounts").initialScroll == .bottom)
        let low = SupportStore(setup: try setup("low"), clock: TestClock(start))
        await low.load()
        #expect(low.ladder.current?.cents == 99)
        let top = SupportStore(setup: try setup("top"), clock: TestClock(start))
        await top.load()
        #expect(top.ladder.current?.cents == 999_999)
        let unavailable = SupportStore(setup: try setup("unavailable"), clock: TestClock(start))
        await unavailable.load()
        #expect(unavailable.phase == .unavailable)
        let reminder = SupportStore(setup: try setup("reminder"), clock: TestClock(start))
        await reminder.start()
        #expect(reminder.isReminderDue(at: start))
        // Ohne -debugSupport mit Mock-Zeiten: Mock-Preise, nichts fällig – sobald die Unterstützung angeboten wird
        // (Phase 26: in 1.0 nicht, siehe `SupportAvailabilityTests`).
        let plain = SupportStore(
            setup: try #require(LaunchOptions(arguments: ["-debugFixtureTimes"]).supportSetup(now: start, offered: true)),
            clock: TestClock(start)
        )
        await plain.start()
        #expect(!plain.isReminderDue(at: start))
        // Ohne beides: der App Store.
        #expect(LaunchOptions(arguments: []).supportSetup(now: start, offered: true)?.backend == .storeKit)
    }

    @Test("-debugSupport sub-gold schaltet das goldene Icon an; ein unbekannter Zustand wird gemeldet")
    func debugGoldAndProblems() {
        let gold = LaunchOptions(arguments: ["-debugFixtureTimes", "-debugSupport", "sub-gold"])
        #expect(gold.style?.supporterIcon == true)
        #expect(gold.problems.isEmpty)
        let wrong = LaunchOptions(arguments: ["-debugSupport", "gold"])
        #expect(wrong.support == nil)
        #expect(wrong.problems.count == 1)
    }

    // MARK: - Goldenes Icon

    @Test("das goldene Icon geht erst aus, wenn feststeht, dass kein Abo läuft")
    func endsSupporterIcon() {
        #expect(AppIconPlanning.endsSupporterIcon(knowsSubscription: true, isSupporter: false))
        #expect(!AppIconPlanning.endsSupporterIcon(knowsSubscription: false, isSupporter: false))
        #expect(!AppIconPlanning.endsSupporterIcon(knowsSubscription: true, isSupporter: true))
        // Phase 26 (Spec § 15.6): Ohne Unterstützung geht es immer aus.
        #expect(AppIconPlanning.endsSupporterIcon(offersSupport: false, knowsSubscription: false, isSupporter: false))
    }

    @Test("Modell: goldenes Icon an, „Standard wiederherstellen“ lässt es stehen, das Ende des Abos schaltet es aus")
    func supporterIconModel() async {
        let settings = SettingsStore(storage: .ephemeral(SettingsStore.Snapshot()), accentStore: AccentStore())
        let icons = FixedAlternateIcons()
        let model = SettingsModel(
            settings: settings, today: TodayModel(
                clock: TestClock(start), timesSource: FixtureTimesSource(),
                locationSource: FixedLocationSource(place: .berlin, status: .authorized),
                connectivity: FixedConnectivity(isOnline: true), settings: settings, toast: ToastCenter(),
                locale: german
            ),
            navigation: AppNavigation(), timesSource: FixtureTimesSource(),
            notificationAuthorizer: FixedNotificationAuthorizer(), sourceCodeURL: nil, version: "1.0 (1)",
            locale: german, appIcons: AppIconSwitcher(target: icons)
        )
        model.setAccent(.ocean)
        model.setSupporterIcon(true)
        await model.applyAppIcon()
        #expect(icons.requests == ["AppIcon-supporter"])
        model.resetStyle()
        #expect(settings.style.supporterIcon && settings.style.accent == .teal)
        #expect(model.endSupporterIcon())
        #expect(!model.endSupporterIcon())
        await model.applyAppIcon()
        #expect(icons.requests == ["AppIcon-supporter", nil])
    }
}

#endif
