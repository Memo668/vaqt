import Foundation

/// Das Impressum nach § 5 DDG – die Seite Einstellungen › Über › Impressum (Spec § 16, Phase 25).
///
/// Die Angaben stehen in jeder Sprache auf Deutsch und werden nicht übersetzt, wie die Lizenztexte auf Englisch; nur
/// der Titel `L10n.imprint` gibt es in 16 Sprachen. Name und E-Mail wie in `docs/DATENSCHUTZ.md`, Anschrift und
/// Telefon vom Inhaber (01.12.2026); eine USt-IdNr. oder W-IdNr. gibt es nicht. Dieselben Angaben stehen im Prototyp
/// (`IMPRINT`, gleiche Namen) und in `docs/IMPRESSUM.md`, der Support-URL im App Store: Ändert sich eine, ändern sich
/// alle drei Stellen.
public enum Imprint {
    /// Sprache der Seite: VoiceOver liest sie mit deutscher Stimme (`german(_:)`).
    public static let language = "de"

    /// Kopf der ersten Gruppe.
    public static let basis = "Angaben gemäß § 5 DDG"
    public static let name = "Mehmet Zahit Yilmaz"
    public static let street = "Hauptstraße 4"
    public static let city = "77855 Achern"
    public static let country = "Deutschland"

    /// Kopf der zweiten Gruppe.
    public static let contact = "Kontakt"
    public static let emailLabel = "E-Mail"
    public static let email = "vaqt@m-yilmaz.com"
    public static let phoneLabel = "Telefon"
    /// Die Nummer, wie sie auf der Seite steht; gewählt wird sie ohne Leerzeichen (`phoneURL`).
    public static let phone = "+49 170 5913978"

    /// Name und Anschrift, je eine Zeile, in der Reihenfolge der Seite.
    public static var addressLines: [String] { [name, street, city, country] }

    /// Öffnet Mail mit der Adresse.
    public static var emailURL: URL {
        URL(string: "mailto:\(email)")!
    }

    /// Bietet an, die Nummer anzurufen; iOS fragt vorher.
    public static var phoneURL: URL {
        URL(string: "tel:\(phone.filter { !$0.isWhitespace })")!
    }

    /// Ein Text der Seite als Deutsch markiert, damit VoiceOver ihn in jeder Sprache der App mit deutscher Stimme liest.
    public static func german(_ text: String) -> AttributedString {
        var attributed = AttributedString(text)
        attributed.languageIdentifier = language
        return attributed
    }
}
