import Foundation

/// Die Käufe der Seite „Unterstützen“ (Phase 24, Spec § 15.2): 49 Stufen der einmaligen Unterstützung als
/// Verbrauchsartikel und die monatliche Unterstützung als Abo.
///
/// Die Stufen folgen `TIP_LADDER` im Prototyp: bis 9,99 € in 1-€-Schritten, bis 49,99 € in 5er-, bis 99,99 € in
/// 10er-, bis 499,99 € in 50er-, bis 999,99 € in 100er-, bis 4 999,99 € in 500er- und bis 9 999,99 € in
/// 1000er-Schritten. Die Beträge stehen nur in den IDs; was ein Kauf kostet und in welcher Währung, sagt der
/// App Store (`displayPrice`). Die IDs lassen sich nach dem Anlegen in App Store Connect nicht mehr ändern.
public enum SupportProducts {
    /// Gemeinsamer Anfang aller IDs: die Bundle-ID der App und „support“.
    public static let prefix = "de.mehmetyilmaz.gebetszeiten.support"

    /// Die Beträge der 49 Stufen in Cent, aufsteigend.
    public static let onceCents: [Int] = {
        var cents: [Int] = []
        func add(from: Int, to: Int, step: Int) {
            cents += Array(stride(from: from, through: to, by: step))
        }
        add(from: 99, to: 999, step: 100)
        add(from: 1_499, to: 4_999, step: 500)
        add(from: 5_999, to: 9_999, step: 1_000)
        add(from: 14_999, to: 49_999, step: 5_000)
        add(from: 59_999, to: 99_999, step: 10_000)
        add(from: 149_999, to: 499_999, step: 50_000)
        add(from: 599_999, to: 999_999, step: 100_000)
        return cents
    }()

    /// Die ID einer Stufe: der Betrag in Cent, mindestens vierstellig – `….once.0099` bis `….once.999999`.
    public static func onceID(cents: Int) -> String {
        "\(prefix).once.\(String(format: "%04d", cents))"
    }

    /// Die IDs der 49 Stufen, aufsteigend.
    public static let onceIDs: [String] = onceCents.map(onceID(cents:))

    /// Die monatliche Unterstützung: Abo mit automatischer Verlängerung, ein Monat, 1,99 €, Gruppe „Unterstützung“.
    public static let monthlyID = "\(prefix).monthly"

    /// Alle IDs, die die App beim App Store anfragt.
    public static var allIDs: [String] {
        onceIDs + [monthlyID]
    }

    /// Mit dieser Stufe beginnt die Seite: 2,99 € (entschieden am 01.12.2026).
    public static let startCents = 299

    /// Bis zu diesem Betrag gibt Apple die Preise ohne Antrag frei; die 13 Stufen darüber brauchen einen Antrag.
    public static let withoutApprovalUpToCents = 99_999

    /// Der Betrag in Cent, den eine ID der einmaligen Unterstützung nennt; `nil` für andere IDs.
    public static func cents(of productID: String) -> Int? {
        guard productID.hasPrefix("\(prefix).once."), let cents = Int(productID.dropFirst(prefix.count + 6)),
              onceCents.contains(cents)
        else { return nil }
        return cents
    }

    /// Ob die ID zu den Stufen der einmaligen Unterstützung gehört.
    public static func isOnce(_ productID: String) -> Bool {
        cents(of: productID) != nil
    }
}
