import SwiftUI
import Testing
import UIKit
@testable import DesignSystem

/// Das Impressum nach § 5 DDG (Spec § 16): die Angaben wie `IMPRINT` im Prototyp, die Links, die Reihenfolge von rechts
/// nach links und die Zeile mit dem Wert in Akzent.
@MainActor
@Suite("Impressum")
struct ImprintTests {

    @Test("Name und Anschrift in vier Zeilen, wie im Prototyp und in docs/IMPRESSUM.md")
    func addressLines() {
        #expect(Imprint.addressLines == ["Mehmet Zahit Yilmaz", "Hauptstraße 4", "77855 Achern", "Deutschland"])
        #expect(Imprint.basis == "Angaben gemäß § 5 DDG")
        #expect(Imprint.contact == "Kontakt")
    }

    @Test("E-Mail öffnet Mail, Telefon wählt die Nummer ohne Leerzeichen")
    func links() {
        #expect(Imprint.emailURL.absoluteString == "mailto:vaqt@m-yilmaz.com")
        #expect(Imprint.phoneURL.absoluteString == "tel:+491705913978")
        #expect(Imprint.phone == "+49 170 5913978")
    }

    @Test("kein Platzhalter und keine Mehrwertnummer im Impressum")
    func noPlaceholder() {
        let fields = Imprint.addressLines + [Imprint.email, Imprint.phone]
        for field in fields {
            #expect(!field.isEmpty)
            for mark in ["‹", "›", "TODO", "folgt", "XXX", "…", "0000"] {
                #expect(!field.contains(mark), "\(field) enthält \(mark)")
            }
        }
        // Mehrwertnummern beginnen mit 0900 bzw. +49 900; die Nummer ist eine Mobilnummer (+49 15…, 16…, 17…).
        #expect(Imprint.phone.hasPrefix("+49 1"))
    }

    @Test("Texte der Seite sind als Deutsch markiert, damit VoiceOver sie mit deutscher Stimme liest")
    func language() {
        #expect(Imprint.language == "de")
        #expect(Imprint.german("Kontakt").languageIdentifier == "de")
    }

    @Test("von rechts nach links behalten die Zeilen ihre Reihenfolge: zwischen LRI und PDI")
    func isolated() {
        let isolated = "77855 Achern".isolatedLeftToRight
        #expect(isolated == "\u{2066}77855 Achern\u{2069}")
        #expect(isolated.unicodeScalars.first?.value == 0x2066)
        #expect(isolated.unicodeScalars.last?.value == 0x2069)
    }

    @Test("E-Mail und Telefon bleiben bei normaler Schrift in einer Zeile, so hoch wie eine Wertzeile")
    func linkValueRowHeight() {
        func height(_ view: some View) -> CGFloat {
            UIHostingController(rootView: view).sizeThatFits(in: CGSize(width: 326, height: CGFloat.infinity)).height
        }
        let valueRow = height(ValueRowLabel("Datenschutz", value: "MWL"))
        let email = height(LinkValueRow(Imprint.emailLabel, value: Imprint.email, destination: Imprint.emailURL))
        let phone = height(LinkValueRow(Imprint.phoneLabel, value: Imprint.phone, destination: Imprint.phoneURL))
        #expect(abs(email - valueRow) < 1)
        #expect(abs(phone - valueRow) < 1)
    }

    @Test("ab den AX-Größen stehen Titel und Wert untereinander; die Adresse bleibt in einer Zeile", arguments: [
        DynamicTypeSize.accessibility1, .accessibility3, .accessibility5,
    ])
    func linkValueRowAccessibility(size: DynamicTypeSize) {
        func height(_ view: some View) -> CGFloat {
            UIHostingController(rootView: view.environment(\.dynamicTypeSize, size))
                .sizeThatFits(in: CGSize(width: 326, height: CGFloat.infinity)).height
        }
        let line = height(RowTitle(Imprint.emailLabel))
        let row = height(LinkValueRow(Imprint.emailLabel, value: Imprint.email, destination: Imprint.emailURL))
        // Zwei Zeilen untereinander (Titel, Wert), nicht drei: Die Adresse bricht nicht um. Bei AX5 ist die Adresse
        // verkleinert und ihre Zeile deshalb niedriger als die des Titels.
        #expect(row > 1.5 * line)
        #expect(row < 2.4 * line)
    }
}
