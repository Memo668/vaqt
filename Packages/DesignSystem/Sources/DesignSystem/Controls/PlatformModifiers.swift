import SwiftUI

/// Modifikatoren, die es nur auf dem iPhone gibt. Seit Phase 21 baut `DesignSystem` auch für die Apple Watch
/// (Spec § 14); dort sind sie wirkungslos. Die Seiten des iPhones nutzt die Uhr nicht.
extension View {

    /// Richtet die Linie unter einer Zeile am Anfang dieses Textes aus; auf der Uhr gibt es die Linie nicht.
    func separatorAlignedToLeading() -> some View {
        #if os(iOS)
        alignmentGuide(.listRowSeparatorLeading) { $0[.leading] }
        #else
        self
        #endif
    }

    /// Esc auf einer Tastatur löst die Taste aus (`.cancelAction`); die Uhr hat keine Tastatur.
    func cancelShortcut() -> some View {
        #if os(iOS)
        keyboardShortcut(.cancelAction)
        #else
        self
        #endif
    }

    /// Segmente des Systems für eine Auswahl; auf der Uhr die Auswahl, die watchOS vorgibt.
    func segmentedPickerStyle() -> some View {
        #if os(iOS)
        pickerStyle(.segmented)
        #else
        self
        #endif
    }
}
