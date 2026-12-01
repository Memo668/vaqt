import PrayerCore
import SwiftUI
import Testing
@testable import DesignSystem

/// Die Bausteine von „Unterstützen mit Zahlung“ (Phase 24, Spec § 15): Gold, Preis-Knopf, Zeile „Einmalig“,
/// Hinweiskarte, Abzeichen, Herz und Erinnerung – Maße wie `.tip-btn`, `.tip-once`, `.tip-card`, `.sup-badge`,
/// `.heart-btn` und `.banner.sup-rem` im Prototyp.
@Suite("Unterstützen mit Zahlung – Bausteine")
struct SupportComponentTests {

    // MARK: - Rechnen

    private func luminance(_ color: RGBA) -> Double {
        func linear(_ channel: Double) -> Double {
            channel <= 0.04045 ? channel / 12.92 : pow((channel + 0.055) / 1.055, 2.4)
        }
        return 0.2126 * linear(color.red) + 0.7152 * linear(color.green) + 0.0722 * linear(color.blue)
    }

    private func ratio(_ foreground: RGBA, on background: RGBA) -> Double {
        let lighter = max(luminance(foreground), luminance(background))
        let darker = min(luminance(foreground), luminance(background))
        return (lighter + 0.05) / (darker + 0.05)
    }

    private typealias V = Palette.Values

    // MARK: - Gold

    @Test("Gold wie Spec § 15.3: #B8860B / #F2C14E, Schrift #8A6000, Grund 16 % bzw. 18 %")
    func goldValues() {
        #expect(V.goldLight.hexString == "#B8860B")
        #expect(V.goldDark.hexString == "#F2C14E")
        #expect(V.goldTextLight.hexString == "#8A6000")
        #expect(V.goldTintLight.hexString == "#C9961A")
        #expect(V.goldTintOpacityLight == 0.16)
        #expect(V.goldTintOpacityDark == 0.18)
    }

    @Test("die Schrift des Abzeichens erreicht 4,5 : 1 – auf Karte und Seite, hell und dunkel; hell 8 % dunkler als im Prototyp")
    func badgeContrast() {
        let backgrounds: [(light: Bool, color: RGBA)] = [
            (true, V.backgroundCellLight), (true, V.backgroundGroupedLight),
            (false, V.backgroundCellDark), (false, V.backgroundGroupedDark),
        ]
        for (light, background) in backgrounds {
            let tint = light
                ? V.goldTintLight.mixed(V.goldTintOpacityLight, with: background)
                : V.goldDark.mixed(V.goldTintOpacityDark, with: background)
            let text = light ? V.goldTextLight.mixed(V.currentRowTextShare, with: .black) : V.goldDark
            #expect(ratio(text, on: tint) >= 4.5, "\(light ? "hell" : "dunkel") auf \(background.hexString)")
        }
        // Mit dem Wert des Prototyps reichte es auf dem Seitengrund nicht (4,4 : 1).
        let prototypeTint = V.goldTintLight.mixed(V.goldTintOpacityLight, with: V.backgroundGroupedLight)
        #expect(ratio(V.goldTextLight, on: prototypeTint) < 4.5)
        #expect(V.goldTextLight.mixed(V.currentRowTextShare, with: .black).hexString == "#7F5800")
    }

    @Test("das goldene Herz erreicht als Symbol 3 : 1 auf Weiß und dunkel; auf dem Seitengrund knapp darunter")
    func heartContrast() {
        // Das Herz steht im Glass-Kreis, der heller ist als die Seite; im Abzeichen steht es neben dem Text.
        #expect(ratio(V.goldLight, on: V.backgroundCellLight) >= 3)
        #expect(ratio(V.goldDark, on: V.backgroundCellDark) >= 3)
        #expect(ratio(V.goldDark, on: V.backgroundGroupedDark) >= 3)
        // Auf #F2F2F7 2,9 : 1 – vermerkt in docs/OPEN-QUESTIONS.md (Annahmen in Phase 24); das Gold bleibt wie abgenommen.
        #expect(ratio(V.goldLight, on: V.backgroundGroupedLight) > 2.9)
    }

    // MARK: - Herz

    @Test("das Herz schlägt in 1,6 s: 1,16 – 1,03 – 1,12 – 1, danach Ruhe bis 100 %")
    func heartBeat() {
        let beat = SupporterMetrics.beat
        #expect(beat.map(\.scale) == [1.16, 1.03, 1.12, 1.0, 1.0])
        #expect(abs(beat.map(\.duration).reduce(0, +) - 1.6) < 0.0001)
        // Die Zeitpunkte der Keyframes: 12 %, 22 %, 32 %, 45 %, 100 %.
        var elapsed = 0.0
        let marks = beat.map { step -> Double in
            elapsed += step.duration
            return (elapsed / SupporterMetrics.beatDuration * 100).rounded()
        }
        #expect(marks == [12, 22, 32, 45, 100])
    }

    @Test("Abzeichen 24 pt hoch, innen 8 und 10 pt, Abstand 4 pt (.sup-badge)")
    func badgeMetrics() {
        #expect(SupporterMetrics.badgeHeight == 24)
        #expect(SupporterMetrics.badgeLeading == 8)
        #expect(SupporterMetrics.badgeTrailing == 10)
        #expect(SupporterMetrics.badgeGap == 4)
    }

    // MARK: - Preis-Knopf und „Einmalig“

    @Test("Preis-Knopf: 34 pt hoch, mindestens 86 pt, innen 14 pt; bei „Einmalig“ 7,4 em = 111 pt")
    func priceButtonMetrics() {
        #expect(SupportMetrics.priceHeight == 34)
        #expect(SupportMetrics.priceMinWidth == 86)
        #expect(SupportMetrics.pricePaddingX == 14)
        #expect(SupportMetrics.onceMinWidth == 111)
        #expect(SupportMetrics.pressedOpacity == 0.24)
        #expect(SupportMetrics.disabledOpacity == 0.4)
        #expect(SupportMetrics.onceControlsGap == 10)
    }

    @Test("Stepper vor dem Preis: 32 pt hoch, Tasten 40 pt (.tip-once .stepper)")
    func narrowStepper() {
        #expect(StepperPill.Size.narrow.height == 32)
        #expect(StepperPill.Size.narrow.keyWidth == 40)
        #expect(StepperPill.Size.regular.keyWidth == 47)
        #expect(StepperPill.Size.compact.height == 30)
    }

    @Test("Kopf der Seite: 22 pt unten (seit Phase 24), Abzeichen 2 pt unter dem Titel und 10 pt über dem Text")
    func heroMetrics() {
        #expect(SupportMetrics.heroPadding.bottom == 22)
        #expect(SupportMetrics.heroBadgeTop == 2)
        #expect(SupportMetrics.heroBadgeBottom == 10)
    }

    // MARK: - Hinweiskarte und Erinnerung

    @Test("Hinweiskarte: Kreis 44 pt, Abstand 14 pt, innen 16 pt (.tip-card)")
    func noteCardMetrics() {
        #expect(SupportMetrics.noteCircle == 44)
        #expect(SupportMetrics.noteGap == 14)
        #expect(SupportMetrics.notePadding == 16)
        #expect(SupportMetrics.noteBottom == 20)
        #expect(SupportNoteCard.Symbol.thanks.systemImage == "heart")
        #expect(SupportNoteCard.Symbol.wifiSlash.systemImage == "wifi.slash")
    }

    @Test("Erinnerung wie das Banner, hinten 4 pt; X mit 44-pt-Tippziel")
    func reminderMetrics() {
        #expect(ReminderBannerMetrics.trailing == 4)
        #expect(BannerMetrics.leading == 14)
        #expect(Layout.minTapTarget == 44)
    }
}
