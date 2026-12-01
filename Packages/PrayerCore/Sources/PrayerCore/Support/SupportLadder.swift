import Foundation

/// Eine Stufe der einmaligen Unterstützung, wie der App Store sie liefert (Spec § 15.1).
public struct SupportTier: Hashable, Sendable {
    public let productID: String
    /// Der Preis im Land des App Store, zum Sortieren.
    public let price: Decimal
    /// Der Preis zum Anzeigen, in der Währung des Landes (`Product.displayPrice`).
    public let displayPrice: String

    public init(productID: String, price: Decimal, displayPrice: String) {
        self.productID = productID
        self.price = price
        self.displayPrice = displayPrice
    }

    /// Der Betrag in Cent laut ID.
    public var cents: Int? {
        SupportProducts.cents(of: productID)
    }
}

/// Die Stufen, durch die Minus und Plus blättern – `TIP_LADDER` und `S.tipStep` im Prototyp (Spec § 15.1).
///
/// Die Seite zeigt nur die Stufen, die der App Store liefert, nach Preis sortiert. Fehlen etwa die 13 hohen Stufen,
/// solange Apple die hohen Preise nicht freigegeben hat, endet Plus bei 999,99 €. Sie startet bei 2,99 €, fehlt
/// diese Stufe, bei der nächstkleineren.
public struct SupportLadder: Hashable, Sendable {
    /// Die bekannten Stufen, nach Preis sortiert; bei gleichem Preis nach dem Betrag der ID.
    public let tiers: [SupportTier]
    /// Die gewählte Stufe.
    public private(set) var index: Int

    public init(tiers: [SupportTier], startCents: Int = SupportProducts.startCents) {
        let known = tiers.filter { SupportProducts.isOnce($0.productID) }
        let unique = Dictionary(known.map { ($0.productID, $0) }, uniquingKeysWith: { first, _ in first }).values
        self.tiers = unique.sorted { a, b in
            a.price == b.price ? (a.cents ?? 0) < (b.cents ?? 0) : a.price < b.price
        }
        let start = self.tiers.lastIndex { ($0.cents ?? .max) <= startCents }
        self.index = start ?? 0
    }

    /// Ob es überhaupt eine Stufe gibt; sonst zeigt die Seite „Gerade nicht verfügbar“.
    public var isEmpty: Bool {
        tiers.isEmpty
    }

    /// Die gewählte Stufe.
    public var current: SupportTier? {
        tiers.indices.contains(index) ? tiers[index] : nil
    }

    /// Die günstigste Stufe – „Ab {min}“.
    public var cheapest: SupportTier? {
        tiers.first
    }

    /// Ob Minus noch eine Stufe tiefer kann.
    public var canDecrease: Bool {
        index > 0
    }

    /// Ob Plus noch eine Stufe höher kann.
    public var canIncrease: Bool {
        index < tiers.count - 1
    }

    /// Eine Stufe weiter (+1) oder zurück (−1). Am Ende der Stufen bleibt sie stehen und meldet `false`.
    @discardableResult
    public mutating func step(by delta: Int) -> Bool {
        guard !tiers.isEmpty else { return false }
        let next = min(max(index + delta, 0), tiers.count - 1)
        guard next != index else { return false }
        index = next
        return true
    }

    /// Wählt die Stufe mit dieser ID; unbekannte IDs ändern nichts.
    public mutating func select(productID: String) {
        if let found = tiers.firstIndex(where: { $0.productID == productID }) {
            index = found
        }
    }
}
