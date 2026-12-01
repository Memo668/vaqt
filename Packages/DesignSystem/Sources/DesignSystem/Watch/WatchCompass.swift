import PrayerCore
import SwiftUI

/// Die Maße des Kompasses auf der Seite „Qibla“ der Apple Watch – `wDialSVG()` und `.wscr .compass` im Prototyp
/// (Spec § 14.4, seit Phase 21).
///
/// Die Skala ist eine Zeichnung mit 200 Einheiten Kantenlänge (`viewBox="-100 -100 200 200"`), dargestellt auf 124 pt.
/// Was aus der Zeichnung stammt, steht hier in ihren Einheiten; `scale` rechnet sie in pt um. Peilmarke und Mittelpunkt
/// liegen als eigene Elemente darüber und stehen in pt.
public enum WatchCompassMetrics {

    /// Kantenlänge des Kompasses in pt (`.wscr .compass`: 124 × 124).
    public static let diameter: CGFloat = 124
    /// Kantenlänge der Zeichnung in ihren Einheiten.
    public static let viewBox: CGFloat = 200
    /// Eine Einheit der Zeichnung in pt.
    public static let scale = diameter / viewBox

    // MARK: - Skala (Einheiten der Zeichnung)

    /// Alle 10° ein Strich, alle 30° ein langer.
    public static let tickStep = 10
    public static let majorTickStep = 30
    /// Die Striche enden außen bei Radius 98 und beginnen bei 88, die langen bei 82.
    public static let tickOuterRadius: CGFloat = 98
    public static let tickInnerRadius: CGFloat = 88
    public static let majorTickInnerRadius: CGFloat = 82
    /// Strichstärken und Deckkraft (`.wscr .tick`, `.wscr .tick.major`): rgba(235, 235, 245, 0,32 bzw. 0,75).
    public static let tickWidth: CGFloat = 1.8
    public static let majorTickWidth: CGFloat = 2.8
    public static let tickOpacity = 0.32
    public static let majorTickOpacity = 0.75

    // MARK: - Himmelsrichtungen (Einheiten der Zeichnung)

    /// Nur die vier Himmelsrichtungen, auf Radius 64, 23 Einheiten groß und halbfett (`.wq-lbl`); das N in Rot.
    public static let cardinalRadius: CGFloat = 64
    public static let cardinalFontSize: CGFloat = 23

    // MARK: - Toleranzbereich (Spec § 9.5)

    /// Der Keil reicht 40° zu jeder Seite der Qibla, von der Mitte bis Radius 98 (`.q-tol`), ohne gestrichelte Kanten.
    public static let toleranceDegrees = QiblaAlignment.toleranceRange
    public static let toleranceRadius: CGFloat = 98

    // MARK: - Nadel und Kaaba-Marke (Einheiten der Zeichnung)

    /// Die Nadel läuft von Radius 10 bis 40, 4,5 breit mit runden Enden (`.wscr .q-needle`).
    public static let needleStartRadius: CGFloat = 10
    public static let needleEndRadius: CGFloat = 40
    public static let needleWidth: CGFloat = 4.5
    /// Die Spitze ist ein Dreieck von Radius 38 bis 52, an der Basis 14 breit (`.q-head`).
    public static let needleHeadBaseRadius: CGFloat = 38
    public static let needleHeadTipRadius: CGFloat = 52
    public static let needleHeadHalfWidth: CGFloat = 7
    /// Die Kaaba-Marke sitzt außerhalb der Skala bei Radius 114: Quadrat 16 mit Eckenradius 2, darin ein Band in
    /// Akzent, 2 stark und 3 über der Mitte.
    public static let kaabaRadius: CGFloat = 114
    public static let kaabaSize: CGFloat = 16
    public static let kaabaCornerRadius: CGFloat = 2
    public static let kaabaBandWidth: CGFloat = 2
    public static let kaabaBandOffset: CGFloat = -3

    // MARK: - Peilmarke und Mittelpunkt (pt)

    /// Die feste Peilmarke: 2,5 × 12 pt, ihre Oberkante 6 pt über dem Kompass (`.wscr .lubber`).
    public static let lubberSize = CGSize(width: 2.5, height: 12)
    public static let lubberTop: CGFloat = -6
    public static let lubberCornerRadius: CGFloat = 2
    /// Der Punkt in der Mitte (`.wscr .c-center`).
    public static let centerDotDiameter: CGFloat = 6

    /// Punkt der Zeichnung in pt: `radius` Einheiten vom Mittelpunkt in Richtung `degrees` (ab Nord im Uhrzeigersinn).
    public static func point(radius: CGFloat, degrees: Double) -> CGPoint {
        let angle = degrees * .pi / 180
        return CGPoint(
            x: diameter / 2 + radius * scale * CGFloat(sin(angle)),
            y: diameter / 2 - radius * scale * CGFloat(cos(angle))
        )
    }
}

/// Der Kompass der Seite „Qibla“ auf der Apple Watch (Spec § 14.4): Striche alle 10°, die vier Himmelsrichtungen mit dem
/// N in Rot, der Keil für den Toleranzbereich von ±40° in Akzent, die Nadel zur Kaaba und außen die Kaaba-Marke. Die Skala
/// dreht sich mit dem Kurs der Uhr; Buchstaben und Kaaba-Marke bleiben aufrecht. Oben steht fest die Peilmarke – zeigt
/// die Uhr zur Qibla, wird sie Akzent.
///
/// Wie auf dem iPhone wird der Kompass nie gespiegelt und ist für VoiceOver ausgeblendet; was er zeigt, sagen die Zeilen
/// darunter. `wDialSVG()` im Prototyp.
public struct WatchCompass: View {
    private let heading: Double?
    private let bearing: Double?
    private let isAligned: Bool
    private let isWithinToleranceRange: Bool

    /// - Parameters:
    ///   - heading: Kurs der Uhr in Grad ab Nord; ohne Kurs steht Norden oben, und die Peilmarke fehlt.
    ///   - bearing: Richtung zur Kaaba; ohne Richtung (in Mekka) fehlen Keil, Nadel und Kaaba-Marke.
    public init(heading: Double?, bearing: Double?, isAligned: Bool = false, isWithinToleranceRange: Bool = false) {
        self.heading = heading
        self.bearing = bearing
        self.isAligned = isAligned
        self.isWithinToleranceRange = isWithinToleranceRange
    }

    public var body: some View {
        let rotation = heading ?? 0
        let size = WatchCompassMetrics.diameter
        ZStack(alignment: .topLeading) {
            dial(rotation: rotation)
                .rotationEffect(.degrees(-rotation))

            if heading != nil {
                RoundedRectangle(cornerRadius: WatchCompassMetrics.lubberCornerRadius)
                    .fill(isAligned ? Palette.accent : Color.white)
                    .frame(width: WatchCompassMetrics.lubberSize.width, height: WatchCompassMetrics.lubberSize.height)
                    .position(x: size / 2, y: WatchCompassMetrics.lubberTop + WatchCompassMetrics.lubberSize.height / 2)
            }

            Circle()
                .fill(Color.white)
                .frame(width: WatchCompassMetrics.centerDotDiameter, height: WatchCompassMetrics.centerDotDiameter)
                .position(x: size / 2, y: size / 2)
        }
        .frame(width: size, height: size)
        .environment(\.layoutDirection, .leftToRight)
        .accessibilityHidden(true)
    }

    /// Die Skala mit Norden oben, samt Keil, Nadel und Kaaba-Marke; sie dreht sich als Ganzes um den Kurs.
    private func dial(rotation: Double) -> some View {
        let size = WatchCompassMetrics.diameter
        let scale = WatchCompassMetrics.scale
        return ZStack(alignment: .topLeading) {
            if let bearing {
                WatchToleranceWedge()
                    .fill(Palette.accent.opacity(
                        isWithinToleranceRange ? CompassMetrics.toleranceFillInside : CompassMetrics.toleranceFill
                    ))
                    .rotationEffect(.degrees(bearing))
            }

            WatchCompassTicks(isMajor: false)
                .stroke(Color(RGBA(hex: 0xEBEBF5, alpha: WatchCompassMetrics.tickOpacity)), lineWidth: WatchCompassMetrics.tickWidth * scale)
            WatchCompassTicks(isMajor: true)
                .stroke(Color(RGBA(hex: 0xEBEBF5, alpha: WatchCompassMetrics.majorTickOpacity)), lineWidth: WatchCompassMetrics.majorTickWidth * scale)

            ForEach(CompassPoint.cardinals, id: \.self) { point in
                Text(point.localizedAbbreviation)
                    .font(.system(size: WatchCompassMetrics.cardinalFontSize * scale, weight: .semibold))
                    .foregroundStyle(point == .north ? Palette.red : Color.white)
                    .fixedSize()
                    .rotationEffect(.degrees(rotation))
                    .position(WatchCompassMetrics.point(radius: WatchCompassMetrics.cardinalRadius, degrees: point.degrees))
            }

            if let bearing {
                ZStack(alignment: .topLeading) {
                    WatchNeedle()
                        .stroke(Palette.accent, style: StrokeStyle(lineWidth: WatchCompassMetrics.needleWidth * scale, lineCap: .round))
                    WatchNeedleHead()
                        .fill(Palette.accent)
                    WatchKaabaMark()
                        .rotationEffect(.degrees(rotation - bearing))
                        .position(WatchCompassMetrics.point(radius: WatchCompassMetrics.kaabaRadius, degrees: 0))
                }
                .frame(width: size, height: size)
                .rotationEffect(.degrees(bearing))
            }
        }
        .frame(width: size, height: size)
    }
}

extension CompassPoint {

    /// Norden, Osten, Süden, Westen – die Beschriftung der Skala auf der Uhr.
    static let cardinals: [CompassPoint] = [0, 90, 180, 270].map { CompassPoint(degrees: $0) }
}

// MARK: - Teile

/// Der Keil des Toleranzbereichs mit der Qibla oben: von der Mitte bis Radius 98, 40° zu jeder Seite.
struct WatchToleranceWedge: Shape {
    func path(in rect: CGRect) -> Path {
        let center = CGPoint(x: WatchCompassMetrics.diameter / 2, y: WatchCompassMetrics.diameter / 2)
        let radius = WatchCompassMetrics.toleranceRadius * WatchCompassMetrics.scale
        let spread = WatchCompassMetrics.toleranceDegrees
        var path = Path()
        path.move(to: center)
        path.addLine(to: WatchCompassMetrics.point(radius: WatchCompassMetrics.toleranceRadius, degrees: -spread))
        // Im Koordinatensystem der Ansicht zeigt 0 nach rechts; Norden liegt bei −90°.
        path.addArc(
            center: center, radius: radius,
            startAngle: .degrees(-90 - spread), endAngle: .degrees(-90 + spread), clockwise: false
        )
        path.closeSubpath()
        return path
    }
}

/// Die Striche der Skala: alle 10° einer, alle 30° ein langer.
struct WatchCompassTicks: Shape {
    let isMajor: Bool

    func path(in rect: CGRect) -> Path {
        var path = Path()
        for degrees in stride(from: 0, to: 360, by: WatchCompassMetrics.tickStep) {
            let major = degrees.isMultiple(of: WatchCompassMetrics.majorTickStep)
            guard major == isMajor else { continue }
            let inner = major ? WatchCompassMetrics.majorTickInnerRadius : WatchCompassMetrics.tickInnerRadius
            path.move(to: WatchCompassMetrics.point(radius: inner, degrees: Double(degrees)))
            path.addLine(to: WatchCompassMetrics.point(radius: WatchCompassMetrics.tickOuterRadius, degrees: Double(degrees)))
        }
        return path
    }
}

/// Die Nadel mit Norden oben; die Ansicht dreht sie in die Richtung der Kaaba.
struct WatchNeedle: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        path.move(to: WatchCompassMetrics.point(radius: WatchCompassMetrics.needleStartRadius, degrees: 0))
        path.addLine(to: WatchCompassMetrics.point(radius: WatchCompassMetrics.needleEndRadius, degrees: 0))
        return path
    }
}

/// Die Spitze der Nadel: ein Dreieck.
struct WatchNeedleHead: Shape {
    func path(in rect: CGRect) -> Path {
        let scale = WatchCompassMetrics.scale
        let tip = WatchCompassMetrics.point(radius: WatchCompassMetrics.needleHeadTipRadius, degrees: 0)
        let base = WatchCompassMetrics.point(radius: WatchCompassMetrics.needleHeadBaseRadius, degrees: 0)
        let half = WatchCompassMetrics.needleHeadHalfWidth * scale
        var path = Path()
        path.move(to: tip)
        path.addLine(to: CGPoint(x: base.x - half, y: base.y))
        path.addLine(to: CGPoint(x: base.x + half, y: base.y))
        path.closeSubpath()
        return path
    }
}

/// Die Kaaba-Marke: ein weißes Quadrat mit einem Band in Akzent.
struct WatchKaabaMark: View {
    var body: some View {
        let scale = WatchCompassMetrics.scale
        let size = WatchCompassMetrics.kaabaSize * scale
        RoundedRectangle(cornerRadius: WatchCompassMetrics.kaabaCornerRadius * scale)
            .fill(Color.white)
            .frame(width: size, height: size)
            .overlay {
                Rectangle()
                    .fill(Palette.accent)
                    .frame(height: WatchCompassMetrics.kaabaBandWidth * scale)
                    .offset(y: WatchCompassMetrics.kaabaBandOffset * scale)
            }
    }
}
