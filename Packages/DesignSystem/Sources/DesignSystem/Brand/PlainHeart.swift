import SwiftUI

// Phase 26, Teil D (Spec § 15.6): das schlichte Herz oben auf der Zeiten-Seite, solange Vaqt keine Käufe anbietet –
// Wunsch des Nutzers vom 12.12.2026: „keine Umkreisung, Umrandung oder sonst irgendwas, einfach nur dieses Herz, was eben
// leicht pocht. In der weißen Ansicht weiß, in der dunklen Ansicht schwarz. Sehr dezent also.“

/// Das schlichte Herz als Knopf (`.heart-btn.free`): ohne Glass-Kreis, mit einem Tippziel so groß wie der Einstellungskreis
/// (44 pt, mit der Schrift wachsend). Tippen öffnet „Unterstützen“.
public struct PlainHeartButton: View {
    private let label: String
    private let action: () -> Void

    @ScaledMetric(relativeTo: .body) private var typeScale: CGFloat = 1
    @Environment(\.accessibilityReduceMotion) private var reduceMotion

    /// - Parameter label: Text für VoiceOver und den Large Content Viewer, „Vaqt unterstützen“ (`supportRow`).
    public init(label: String, action: @escaping () -> Void) {
        self.label = label
        self.action = action
    }

    public var body: some View {
        let side = GlassMetrics.barHeight(typeScale: typeScale)
        Button(action: action) {
            PlainHeart(beats: !reduceMotion)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .contentShape(.rect)
        }
        .buttonStyle(.plain)
        .frame(width: side, height: side)
        .accessibilityLabel(label)
        .accessibilityShowsLargeContentViewer {
            Label(label, systemImage: "heart.fill")
        }
    }
}

/// Das schlichte Herz: gefüllt, hell weiß und dunkel schwarz, mit leichtem Schatten bzw. Schein, damit es auf dem Grund der
/// Seite auffindbar bleibt; es schlägt wie das goldene Herz, nur langsamer (2,4 s), und steht mit „Bewegung reduzieren“
/// still. Auch in der senkrechten Leiste des iPhone Duo.
public struct PlainHeart: View {
    let beats: Bool

    @Environment(\.colorScheme) private var colorScheme

    public init(beats: Bool) {
        self.beats = beats
    }

    public var body: some View {
        let dark = colorScheme == .dark
        Image(systemName: "heart.fill")
            .font(.system(size: SupporterMetrics.heartSize))
            .foregroundStyle(dark ? Color.black : Color.white)
            .shadow(
                color: dark ? Color.white.opacity(PlainHeartMetrics.glowOpacity) : Color.black.opacity(PlainHeartMetrics.shadowOpacity),
                radius: PlainHeartMetrics.blur / 2, x: 0, y: dark ? 0 : PlainHeartMetrics.shadowY
            )
            .modifier(HeartBeat(beats: beats, duration: PlainHeartMetrics.beatDuration))
            .accessibilityHidden(true)
    }
}

/// `.heart-btn.free`: Schatten hell `drop-shadow(0 1px 2.5px rgba(0,0,0,.28))`, Schein dunkel
/// `drop-shadow(0 0 2.5px rgba(255,255,255,.45))`, `animation-duration: 2.4s`.
enum PlainHeartMetrics {
    static let shadowOpacity = 0.28
    static let glowOpacity = 0.45
    static let blur: CGFloat = 2.5
    static let shadowY: CGFloat = 1
    static let beatDuration: TimeInterval = 2.4
}

/// Der Herzschlag von `@keyframes supBeat` (Spec § 15.3) über `duration`; die Abschnitte im selben Verhältnis wie beim
/// goldenen Herzen.
struct HeartBeat: ViewModifier {
    let beats: Bool
    let duration: TimeInterval

    func body(content: Content) -> some View {
        let beat = SupporterMetrics.beat.map { ($0.scale, $0.duration / SupporterMetrics.beatDuration * duration) }
        return content.keyframeAnimator(initialValue: 1.0, repeating: beats) { view, scale in
            view.scaleEffect(scale)
        } keyframes: { _ in
            KeyframeTrack {
                LinearKeyframe(beat[0].0, duration: beat[0].1, timingCurve: .easeInOut)
                LinearKeyframe(beat[1].0, duration: beat[1].1, timingCurve: .easeInOut)
                LinearKeyframe(beat[2].0, duration: beat[2].1, timingCurve: .easeInOut)
                LinearKeyframe(beat[3].0, duration: beat[3].1, timingCurve: .easeInOut)
                LinearKeyframe(beat[4].0, duration: beat[4].1, timingCurve: .easeInOut)
            }
        }
    }
}

/// Der Glyph von Instagram für die Zeile „Instagram“ (Spec § 17): Rahmen mit runden Ecken, Kreis und Punkt in der Farbe der
/// Schrift (hell schwarz, dunkel weiß – die erlaubten Farben der Markenrichtlinien). Vorläufig nachgezeichnet wie im Prototyp
/// (`IG_GLYPH`); sobald der Nutzer den Download erlaubt, kommt die Datei aus Metas Markenressourcen an ihre Stelle.
public struct InstagramGlyph: View {
    private let side: CGFloat

    public init(side: CGFloat = 24) {
        self.side = side
    }

    public var body: some View {
        let unit = side / 24
        ZStack {
            RoundedRectangle(cornerRadius: 5.4 * unit, style: .continuous)
                .stroke(lineWidth: 2 * unit)
                .frame(width: 18.8 * unit, height: 18.8 * unit)
            Circle()
                .stroke(lineWidth: 2 * unit)
                .frame(width: 8.8 * unit, height: 8.8 * unit)
            Circle()
                .frame(width: 2.6 * unit, height: 2.6 * unit)
                .offset(x: 5.4 * unit, y: -5.4 * unit)
        }
        .frame(width: side, height: side)
        .foregroundStyle(Palette.label)
        .accessibilityHidden(true)
    }
}
