import SwiftUI

// Der Dank für das Abo (Spec § 15.3): das Abzeichen „Unterstützer“ und das golden pochende Herz oben auf der
// Zeiten-Seite. Beide nur, solange das Abo läuft; das Gold hängt nicht von der Grundfarbe ab.

/// Abzeichen „Unterstützer“ (`.sup-badge`): Kapsel 24 pt hoch, goldener Grund, goldene Schrift (halbfette Footnote) und
/// ein gefülltes Herz. Neben dem Titel der Zeile „Vaqt unterstützen“ und unter dem Titel der Seite „Unterstützen“.
public struct SupporterBadge: View {
    private let title: String

    public init(_ title: String) {
        self.title = title
    }

    public var body: some View {
        HStack(spacing: SupporterMetrics.badgeGap) {
            Image(systemName: "heart.fill")
                .font(.system(size: SupporterMetrics.badgeHeartSize))
                .foregroundStyle(Palette.gold)
                .accessibilityHidden(true)
            Text(title)
                .font(TypeScale.footnote.font(weight: .semibold))
                .foregroundStyle(Palette.goldText)
                .lineLimit(1)
        }
        .padding(.leading, SupporterMetrics.badgeLeading)
        .padding(.trailing, SupporterMetrics.badgeTrailing)
        .frame(minHeight: SupporterMetrics.badgeHeight)
        .background(Palette.goldTint, in: .capsule)
        .fixedSize()
    }
}

/// Das golden pochende Herz der Unterstützer (`.heart-btn`): ein Glass-Kreis wie der Einstellungskreis, auf der
/// Zeiten-Seite oben am Anfang der Leiste. Das Herz schlägt (1 → 1,16 → 1,03 → 1,12 → 1 in 1,6 s) und steht still,
/// wenn „Bewegung reduzieren“ an ist. Tippen öffnet „Unterstützen“.
public struct SupporterHeartButton: View {
    private let label: String
    private let action: () -> Void

    @ScaledMetric(relativeTo: .body) private var typeScale: CGFloat = 1
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// - Parameter label: Text für VoiceOver und den Large Content Viewer, z. B. „Du unterstützt Vaqt monatlich“
    ///   (`tipSubActive`).
    public init(label: String, action: @escaping () -> Void) {
        self.label = label
        self.action = action
    }

    public var body: some View {
        let diameter = GlassMetrics.barHeight(typeScale: typeScale)
        Button(action: action) {
            SupporterHeart(beats: !reduceMotion)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .buttonStyle(.glass)
        .buttonBorderShape(.circle)
        .frame(width: diameter, height: diameter)
        .accessibilityLabel(label)
        .accessibilityShowsLargeContentViewer {
            Label(label, systemImage: "heart.fill")
        }
    }
}

/// Das goldene Herz mit leichtem Schein (`filter: drop-shadow(0 1px 3px …)`), wahlweise schlagend (`supBeat`) – im
/// Glass-Kreis und in der senkrechten Leiste des iPhone Duo.
public struct SupporterHeart: View {
    let beats: Bool

    public init(beats: Bool) {
        self.beats = beats
    }

    public var body: some View {
        Image(systemName: "heart.fill")
            .font(.system(size: SupporterMetrics.heartSize))
            .foregroundStyle(Palette.gold)
            .shadow(
                color: Palette.gold.opacity(SupporterMetrics.glowOpacity),
                radius: SupporterMetrics.glowBlur / 2, x: 0, y: SupporterMetrics.glowY
            )
            .keyframeAnimator(initialValue: 1.0, repeating: beats) { content, scale in
                content.scaleEffect(scale)
            } keyframes: { _ in
                let beat = SupporterMetrics.beat
                KeyframeTrack {
                    LinearKeyframe(beat[0].scale, duration: beat[0].duration, timingCurve: .easeInOut)
                    LinearKeyframe(beat[1].scale, duration: beat[1].duration, timingCurve: .easeInOut)
                    LinearKeyframe(beat[2].scale, duration: beat[2].duration, timingCurve: .easeInOut)
                    LinearKeyframe(beat[3].scale, duration: beat[3].duration, timingCurve: .easeInOut)
                    LinearKeyframe(beat[4].scale, duration: beat[4].duration, timingCurve: .easeInOut)
                }
            }
            .accessibilityHidden(true)
    }
}

/// Maße und Bewegung des Danks (`.sup-badge`, `.heart-btn`, `@keyframes supBeat`).
enum SupporterMetrics {
    /// `.sup-badge`: `height: 24px; padding: 0 10px 0 8px; gap: 4px`, `ic('heart', 13)`.
    static let badgeHeight: CGFloat = 24
    static let badgeLeading: CGFloat = 8
    static let badgeTrailing: CGFloat = 10
    static let badgeGap: CGFloat = 4
    /// Die Herzen als Schriftgröße eines SF Symbols, so breit wie die Zeichnung des Prototyps (`heart` mit Strich
    /// 1,8): im Abzeichen 8,6 pt, im Glass-Kreis 15,8 pt (`ic('heart', 24)`).
    static let badgeHeartSize: CGFloat = 8.2
    static let heartSize: CGFloat = 15
    /// Schein: `drop-shadow(0 1px 3px color-mix(in srgb, var(--gold) 45%, transparent))`.
    static let glowOpacity = 0.45
    static let glowBlur: CGFloat = 3
    static let glowY: CGFloat = 1
    /// `@keyframes supBeat` über 1,6 s: 12 % → 1,16; 22 % → 1,03; 32 % → 1,12; 45 % → 1; bis 100 % Ruhe. Je Abschnitt
    /// `ease-in-out` (die Zeitfunktion gilt in CSS je Abschnitt).
    static let beatDuration: TimeInterval = 1.6
    static let beat: [(scale: Double, duration: TimeInterval)] = [
        (1.16, 0.12 * beatDuration),
        (1.03, 0.10 * beatDuration),
        (1.12, 0.10 * beatDuration),
        (1.00, 0.13 * beatDuration),
        (1.00, 0.55 * beatDuration),
    ]
}
