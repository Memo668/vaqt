import Foundation

/// Mock-Preise der 50 Käufe in Euro – für die Debug-Argumente (`-debugSupport`), den Abgleich mit dem Prototyp und
/// die Tests. Der Prototyp formatiert wie hier: Euro in der Sprache der App (`Intl.NumberFormat`, `tipMoney()`).
public enum SupportFixture {
    /// Der Preis der monatlichen Unterstützung, 1,99 €.
    public static let monthlyPrice = Decimal(string: "1.99")!

    /// Der Preis einer ID in Euro; `nil` für unbekannte IDs.
    public static func price(of productID: String) -> Decimal? {
        if productID == SupportProducts.monthlyID { return monthlyPrice }
        return SupportProducts.cents(of: productID).map { Decimal($0) / 100 }
    }

    /// Ein Betrag in Euro, formatiert wie im Prototyp („2,99 €“ auf Deutsch, „€2.99“ auf Englisch).
    public static func displayPrice(_ price: Decimal, locale: Locale) -> String {
        price.formatted(.currency(code: "EUR").locale(locale))
    }

    /// Die Stufen der einmaligen Unterstützung – alle 49 oder nur bis `upToCents`, etwa 999,99 € ohne Antrag.
    public static func tiers(locale: Locale, upToCents: Int = .max) -> [SupportTier] {
        SupportProducts.onceCents.filter { $0 <= upToCents }.map { cents in
            let price = Decimal(cents) / 100
            return SupportTier(
                productID: SupportProducts.onceID(cents: cents), price: price,
                displayPrice: displayPrice(price, locale: locale)
            )
        }
    }
}
