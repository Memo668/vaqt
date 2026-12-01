import CoreGraphics
import SwiftUI

/// Maße der Seiten auf der Apple Watch – der CSS-Block „Phase 21“ des Prototyps (`.wscr`, `.w-*`), Spec § 14. Der
/// Bildschirm der Uhr mit 46 mm misst 208 × 248 pt; Titel, Uhrzeit und die Punkte der Seiten zeichnet watchOS. Die
/// Schrift der Uhr ist SF Compact (`.system` auf watchOS).
public enum WatchMetrics {

    // MARK: - Kopf

    /// Der Titel der Seite oben links, 15 pt halbfett in Akzent (`.w-title`); watchOS setzt ihn als Eintrag der
    /// Werkzeugleiste neben die Uhrzeit.
    public static let titleFontSize: CGFloat = 15

    // MARK: - Seite „Jetzt“ (`.w-page`)

    /// Ort: Pfeil 11 pt in Akzent, 4 pt Abstand, Name 13 pt medium in Sekundärfarbe (`.w-city`).
    public static let cityFontSize: CGFloat = 13
    public static let citySymbolSize: CGFloat = 11
    public static let cityGap: CGFloat = 4
    /// Der Bogen 2 pt unter dem Ort (`.w-arcbox`).
    public static let arcTop: CGFloat = 2
    /// Im Bogen „Maghrib · 16:27“ (14 pt halbfett, Sekundärfarbe) über dem Countdown (32 pt halbfett, rund, −0,4).
    public static let nextFontSize: CGFloat = 14
    public static let countdownFontSize: CGFloat = 32
    public static let countdownTracking: CGFloat = -0.4
    /// Darunter die laufende Verbotszeit: Punkt 7 pt, 5 pt Abstand, 13 pt halbfett in der Farbe der Verbotszeit; die
    /// Zeile hält ihre Höhe (1,3 × 13 pt) auch leer (`.w-k`).
    public static let kerahatTop: CGFloat = 6
    public static let kerahatFontSize: CGFloat = 13
    public static let kerahatDotSize: CGFloat = 7
    public static let kerahatGap: CGFloat = 5
    public static let kerahatLineHeight: CGFloat = 13 * 1.3
    /// Unten das Datum im Hidschra-Kalender, 12 pt medium, Sekundärfarbe, 8 pt über dem Rand (`.w-date`).
    public static let dateFontSize: CGFloat = 12
    public static let pageBottom: CGFloat = 8
    /// Seitlicher Rand der Seite (`.w-page`: `left: 6px; right: 6px`).
    public static let pageInset: CGFloat = 6

    // MARK: - Seite „Heute“ (`.w-scroll`, `.w-row`)

    /// Die Liste: 9 pt Rand, 2 pt oben, 24 pt unten, 4 pt zwischen den Zeilen.
    public static let listInset: CGFloat = 9
    public static let listTop: CGFloat = 2
    public static let listBottom: CGFloat = 24
    public static let rowGap: CGFloat = 4
    /// Eine Zeile: mindestens 36 pt hoch, Innenabstand 6 / 10, Ecken 16 pt, Grund `#1C1C1E`; die laufende mit Akzent zu
    /// 34 % gemischt. Schrift 14,5 pt medium, −0,2; die Uhrzeit halbfett mit Ziffern gleicher Breite.
    public static let rowMinHeight: CGFloat = 36
    public static let rowVerticalPadding: CGFloat = 6
    public static let rowHorizontalPadding: CGFloat = 10
    public static let rowCornerRadius: CGFloat = 16
    public static let rowFontSize: CGFloat = 14.5
    public static let rowTracking: CGFloat = -0.2
    public static let rowBackground = RGBA(hex: 0x1C1C1E)
    public static let currentRowShare = 0.34
    /// Symbol 17 pt in einer Spalte von 18 pt, 6 pt zur nächsten Spalte; vergangene Symbole zu 60 %.
    public static let rowSymbolBox: CGFloat = 18
    public static let rowSymbolSize: CGFloat = 17
    public static let rowColumnGap: CGFloat = 6
    public static let passedSymbolOpacity = 0.6
    /// Die Verbotszeit unter Sonnenaufgang, Dhuhr und Asr: 1 pt unter der Zeile, Punkt 7 pt mittig in der Spalte des
    /// Symbols, 11,5 pt medium in der Farbe der Verbotszeit, die laufende fett (`.w-row-k`).
    public static let rowKerahatTop: CGFloat = 1
    public static let rowKerahatFontSize: CGFloat = 11.5
    /// Darunter 10 pt Abstand, dann Methode und Herkunft der Einstellungen, 12 pt, Sekundärfarbe, mittig (`.w-foot`).
    public static let footTop: CGFloat = 10
    public static let footFontSize: CGFloat = 12
    public static let footInset: CGFloat = 6

    // MARK: - Seite „Qibla“

    /// Der Kompass 6 pt unter dem Titel; 12 pt darunter der Status (14 pt halbfett), dann Richtung und Hinweis (12 pt
    /// medium, Sekundärfarbe).
    public static let compassTop: CGFloat = 6
    public static let statusTop: CGFloat = 12
    public static let statusFontSize: CGFloat = 14
    public static let statusSymbolSize: CGFloat = 13
    public static let statusGap: CGFloat = 4
    public static let infoTop: CGFloat = 1
    public static let infoFontSize: CGFloat = 12

    // MARK: - Ohne Stand

    /// Symbol des iPhones 30 pt in Sekundärfarbe, 8 pt darunter der Hinweis, 16 pt halbfett, mittig (`.w-empty`).
    public static let emptySymbolSize: CGFloat = 30
    public static let emptyGap: CGFloat = 8
    public static let emptyFontSize: CGFloat = 16
    public static let emptyInset: CGFloat = 14

    // MARK: - Farben

    /// Grund einer Zeile der Liste.
    public static var rowFill: Color {
        Color(rowBackground)
    }

    /// Grund der laufenden Zeile: Akzent zu 34 % auf `#1C1C1E` (`.w-row.is-current`).
    public static var currentRowFill: Color {
        Color(AccentStore.shared.accent.dark.mixed(currentRowShare, with: rowBackground))
    }
}
