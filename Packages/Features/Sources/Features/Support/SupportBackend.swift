import DesignSystem
import Foundation
import OSLog
import PrayerCore
import StoreKit
import SwiftUI

/// Ein Kauf der Unterstützung, wie die Seite ihn zeigt (Spec § 15.2).
public struct SupportProduct: Equatable, Sendable {
    public let id: String
    /// Der Preis im Land des App Store, zum Sortieren.
    public let price: Decimal
    /// Der Preis zum Anzeigen, mit Währung (`Product.displayPrice`).
    public let displayPrice: String

    public init(id: String, price: Decimal, displayPrice: String) {
        self.id = id
        self.price = price
        self.displayPrice = displayPrice
    }
}

/// Wie ein Kauf ausging und wann bezahlt wurde.
public struct SupportPurchaseResult: Equatable, Sendable {
    public var outcome: SupportPurchaseOutcome
    /// Der Zeitpunkt der Zahlung, wenn sie durch ist.
    public var paidAt: Date?

    public init(outcome: SupportPurchaseOutcome, paidAt: Date? = nil) {
        self.outcome = outcome
        self.paidAt = paidAt
    }
}

/// Der Stand des Abos und die letzte Zahlung dafür (für die Ruhe der Erinnerung nach einer Zahlung, Spec § 15.4).
public struct SupportSubscriptionStatus: Equatable, Sendable {
    public var subscription: SupportSubscription
    public var lastPayment: Date?

    public init(subscription: SupportSubscription, lastPayment: Date? = nil) {
        self.subscription = subscription
        self.lastPayment = lastPayment
    }
}

/// Was der App Store meldet, während die App läuft (`Transaction.updates`).
public enum SupportUpdate: Equatable, Sendable {
    /// Eine Zahlung ist durch: ein Kauf, der auf eine Freigabe gewartet hat, eine Verlängerung des Abos oder ein Kauf auf
    /// einem anderen Gerät.
    case paid(SupportKind, at: Date)
    /// Ein Kauf wurde erstattet oder widerrufen; der Stand des Abos wird neu gelesen.
    case revoked
}

/// Der Weg zum App Store: StoreKit 2 in der App, Mock-Preise für Debug-Argumente und Tests. Ein eigener Server gehört
/// nicht dazu; geprüft wird auf dem Gerät (Spec § 15.2).
@MainActor
public protocol SupportBackend: AnyObject {
    /// Ob das Gerät Käufe erlaubt (`AppStore.canMakePayments`); sonst „Käufe sind gesperrt“.
    var canMakePayments: Bool { get }
    /// Lädt die 50 Produkte; leer oder ein Fehler, wenn der App Store keine liefert.
    func loadProducts() async throws -> [SupportProduct]
    /// Kauft ein Produkt über das Kauf-Fenster von iOS, prüft die Transaktion und schließt sie ab.
    func purchase(_ productID: String, using action: PurchaseAction?) async -> SupportPurchaseResult
    /// Der Stand des Abos – auch ohne Netz aus dem, was das Gerät weiß.
    func subscriptionStatus() async -> SupportSubscriptionStatus
    /// „Käufe wiederherstellen“ (`AppStore.sync()`).
    func restore() async throws
    /// Hört ab dem Start der App auf den App Store und schließt offene Käufe ab.
    func listen(_ handler: @escaping @MainActor @Sendable (SupportUpdate) async -> Void) -> Task<Void, Never>
}

// MARK: - StoreKit 2

/// Die Käufe über StoreKit 2 (Spec § 15.2).
@MainActor
public final class StoreKitSupportBackend: SupportBackend {
    /// Die geladenen Produkte nach ID; zum Kaufen braucht es das `Product` selbst.
    private var products: [String: Product] = [:]

    static let log = Logger(subsystem: AppInfo.bundleIdentifier, category: "support")

    public init() {}

    public var canMakePayments: Bool {
        AppStore.canMakePayments
    }

    public func loadProducts() async throws -> [SupportProduct] {
        let loaded = try await Product.products(for: SupportProducts.allIDs)
        products = Dictionary(loaded.map { ($0.id, $0) }, uniquingKeysWith: { first, _ in first })
        Self.log.info("Produkte geladen: \(loaded.count, privacy: .public) von \(SupportProducts.allIDs.count, privacy: .public)")
        return loaded.map { SupportProduct(id: $0.id, price: $0.price, displayPrice: $0.displayPrice) }
    }

    public func purchase(_ productID: String, using action: PurchaseAction?) async -> SupportPurchaseResult {
        // Gekauft wird über `@Environment(\.purchase)`: So zeigt iOS das Kauf-Fenster über der richtigen Szene.
        guard let product = products[productID], let action else {
            return SupportPurchaseResult(outcome: .failed)
        }
        do {
            switch try await action(product) {
            case .success(let verification):
                guard case .verified(let transaction) = verification else {
                    Self.log.error("Kauf nicht bestätigt: \(productID, privacy: .public)")
                    return SupportPurchaseResult(outcome: .failed)
                }
                await transaction.finish()
                return SupportPurchaseResult(outcome: .success, paidAt: transaction.purchaseDate)
            case .pending:
                return SupportPurchaseResult(outcome: .pending)
            case .userCancelled:
                return SupportPurchaseResult(outcome: .cancelled)
            @unknown default:
                return SupportPurchaseResult(outcome: .failed)
            }
        } catch {
            Self.log.error("Kauf nicht abgeschlossen: \(error.localizedDescription, privacy: .public)")
            return SupportPurchaseResult(outcome: .failed)
        }
    }

    public func subscriptionStatus() async -> SupportSubscriptionStatus {
        var lastPayment: Date?
        if case .verified(let latest)? = await StoreKit.Transaction.latest(for: SupportProducts.monthlyID), latest.revocationDate == nil {
            lastPayment = latest.purchaseDate
        }
        // Mit dem App Store: ob es sich verlängert. Abonniert oder in der Kulanzfrist gilt als laufend (Spec § 15.3).
        if let product = products[SupportProducts.monthlyID],
           let statuses = try? await product.subscription?.status {
            for status in statuses where status.state == .subscribed || status.state == .inGracePeriod {
                guard case .verified(let transaction) = status.transaction,
                      transaction.productID == SupportProducts.monthlyID
                else { continue }
                let end = transaction.expirationDate ?? transaction.purchaseDate
                if case .verified(let renewal) = status.renewalInfo, !renewal.willAutoRenew {
                    return SupportSubscriptionStatus(subscription: .ending(on: end), lastPayment: lastPayment)
                }
                return SupportSubscriptionStatus(subscription: .renewing(on: end), lastPayment: lastPayment)
            }
            return SupportSubscriptionStatus(subscription: .none, lastPayment: lastPayment)
        }
        // Ohne Produkte (etwa ohne Netz): was das Gerät über das Abo weiß.
        for await result in StoreKit.Transaction.currentEntitlements {
            guard case .verified(let transaction) = result, transaction.productID == SupportProducts.monthlyID,
                  transaction.revocationDate == nil
            else { continue }
            let end = transaction.expirationDate ?? transaction.purchaseDate
            return SupportSubscriptionStatus(subscription: .renewing(on: end), lastPayment: lastPayment)
        }
        return SupportSubscriptionStatus(subscription: .none, lastPayment: lastPayment)
    }

    public func restore() async throws {
        try await AppStore.sync()
    }

    public func listen(_ handler: @escaping @MainActor @Sendable (SupportUpdate) async -> Void) -> Task<Void, Never> {
        Task { @MainActor in
            // Was vom letzten Lauf offen ist, etwa ein Kauf, bei dem die App beendet wurde.
            let unfinished = Task { @MainActor in
                for await result in StoreKit.Transaction.unfinished {
                    if let update = await Self.finish(result) {
                        await handler(update)
                    }
                }
            }
            for await result in StoreKit.Transaction.updates {
                if let update = await Self.finish(result) {
                    await handler(update)
                }
            }
            unfinished.cancel()
        }
    }

    /// Schließt eine geprüfte Transaktion ab; eine, die die Prüfung nicht besteht, bleibt offen.
    private static func finish(_ result: VerificationResult<StoreKit.Transaction>) async -> SupportUpdate? {
        guard case .verified(let transaction) = result else {
            log.error("Transaktion nicht bestätigt")
            return nil
        }
        await transaction.finish()
        guard SupportProducts.allIDs.contains(transaction.productID) else { return nil }
        if transaction.revocationDate != nil {
            return .revoked
        }
        let kind: SupportKind = transaction.productID == SupportProducts.monthlyID ? .monthly : .once
        return .paid(kind, at: transaction.purchaseDate)
    }
}

// MARK: - Mock-Preise

/// Käufe ohne App Store: die Preise des Prototyps in Euro (`SupportFixture`) und ein fester Ausgang. Für die
/// Debug-Argumente (`-debugSupport`, `-debugFixtureTimes`) und die Tests.
@MainActor
public final class FixtureSupportBackend: SupportBackend {

    /// Wie sich der App Store verhält.
    public struct Scenario: Equatable, Sendable {
        /// Ob es Produkte gibt; sonst „Gerade nicht verfügbar“.
        public var hasProducts = true
        /// Ob das Abo zu haben ist; sonst fehlen die Gruppe „Monatlich“ und „Käufe wiederherstellen“.
        public var hasSubscription = true
        public var canMakePayments = true
        /// Die Preise laden nie fertig (`83-settings-support-loading`).
        public var loadsForever = false
        /// Die Stufen bis zu diesem Betrag, z. B. 999,99 € ohne Apples Freigabe der hohen Preise.
        public var upToCents = Int.max
        /// Wie ein Kauf ausgeht.
        public var outcome: SupportPurchaseOutcome = .success
        /// Der Stand des Abos.
        public var subscription: SupportSubscription = .none

        public init() {}
    }

    public var scenario: Scenario
    /// Jeder Kauf, in der Reihenfolge.
    public private(set) var purchases: [String] = []
    /// Wie oft „Käufe wiederherstellen“ gerufen wurde.
    public private(set) var restoreCount = 0
    private let now: @MainActor () -> Date
    private let locale: Locale
    private var handler: (@MainActor @Sendable (SupportUpdate) async -> Void)?

    /// - Parameters:
    ///   - now: die Uhr der App; ein Abo läuft ab dem Kauf einen Monat.
    ///   - locale: Sprache der Preise; ohne Angabe die der Texte, wie `tipMoney()` im Prototyp.
    public init(scenario: Scenario = Scenario(), locale: Locale = L10n.locale, now: @escaping @MainActor () -> Date = { Date() }) {
        self.scenario = scenario
        self.locale = locale
        self.now = now
    }

    public var canMakePayments: Bool {
        scenario.canMakePayments
    }

    public func loadProducts() async throws -> [SupportProduct] {
        if scenario.loadsForever {
            try await Task.sleep(for: .seconds(365 * 86_400))
        }
        guard scenario.hasProducts else { throw URLError(.notConnectedToInternet) }
        var products = SupportFixture.tiers(locale: locale, upToCents: scenario.upToCents).map {
            SupportProduct(id: $0.productID, price: $0.price, displayPrice: $0.displayPrice)
        }
        if scenario.hasSubscription {
            let price = SupportFixture.monthlyPrice
            products.append(SupportProduct(
                id: SupportProducts.monthlyID, price: price, displayPrice: SupportFixture.displayPrice(price, locale: locale)
            ))
        }
        return products
    }

    public func purchase(_ productID: String, using action: PurchaseAction?) async -> SupportPurchaseResult {
        purchases.append(productID)
        guard scenario.outcome == .success else { return SupportPurchaseResult(outcome: scenario.outcome) }
        let date = now()
        if productID == SupportProducts.monthlyID {
            scenario.subscription = .renewing(on: Self.nextMonth(after: date))
        }
        return SupportPurchaseResult(outcome: .success, paidAt: date)
    }

    public func subscriptionStatus() async -> SupportSubscriptionStatus {
        SupportSubscriptionStatus(subscription: scenario.subscription)
    }

    public func restore() async throws {
        restoreCount += 1
    }

    public func listen(_ handler: @escaping @MainActor @Sendable (SupportUpdate) async -> Void) -> Task<Void, Never> {
        self.handler = handler
        return Task {}
    }

    /// Eine Meldung des App Store, etwa ein später freigegebener Kauf – für Tests.
    public func send(_ update: SupportUpdate) async {
        await handler?(update)
    }

    /// Ein Monat nach `date`, wie die Verlängerung eines Monats-Abos.
    nonisolated static func nextMonth(after date: Date) -> Date {
        Calendar(identifier: .gregorian).date(byAdding: .month, value: 1, to: date) ?? date.addingTimeInterval(30 * 86_400)
    }
}
