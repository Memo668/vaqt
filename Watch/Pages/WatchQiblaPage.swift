import DesignSystem
import PrayerCore
import SwiftUI

/// Seite „Qibla“ (Spec § 14.4, `wQiblaHTML()`): der Kompass der Uhr mit dem Bereich ±40°, darunter der Status, die
/// Richtung und der Hinweis „Uhr waagerecht halten“. Die Seite gibt es nur auf Uhren mit Kompass. Zeigt die Uhr zur
/// Qibla, gibt es eine Haptik.
struct WatchQiblaPage: View {
    let store: WatchStore

    @State private var heading: Heading?

    var body: some View {
        Group {
            switch store.day(at: store.clock.now) {
            case .success(let day):
                content(qibla: day.qibla)
            case .failure(let reason):
                WatchUnavailableContent(reason: reason)
            }
        }
        // Der Kurs läuft nur, solange die Seite zu sehen ist.
        .task {
            for await heading in await store.headingSource.updates() {
                self.heading = heading
            }
        }
    }

    private func content(qibla: Qibla) -> some View {
        let bearing = qibla.isInMecca ? nil : qibla.bearing
        let alignment = heading.flatMap { heading in bearing.map { QiblaAlignment(bearing: $0, heading: heading.degrees) } }
        let isAligned = alignment?.isAligned == true
        return VStack(spacing: 0) {
            WatchCompass(
                heading: heading?.degrees, bearing: bearing, isAligned: isAligned,
                isWithinToleranceRange: alignment?.isWithinToleranceRange == true
            )
            .padding(.top, WatchMetrics.compassTop)
            status(alignment)
                .padding(.top, WatchMetrics.statusTop)
            VStack(spacing: 0) {
                Text(info(qibla))
                if !qibla.isInMecca {
                    Text(L10n.watchHoldFlat)
                }
            }
            .font(.system(size: WatchMetrics.infoFontSize, weight: .medium))
            .monospacedDigit()
            .foregroundStyle(Palette.textSecondary)
            .multilineTextAlignment(.center)
            .lineHeight(1.3, fontSize: WatchMetrics.infoFontSize)
            .padding(.top, WatchMetrics.infoTop)
            Spacer(minLength: 0)
        }
        .padding(.horizontal, WatchMetrics.pageInset)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .ignoresSafeArea(edges: .bottom)
        // Haptik beim Ausrichten – nur beim Übergang zu „ausgerichtet“.
        .sensoryFeedback(.success, trigger: isAligned) { _, aligned in aligned }
    }

    /// „Du blickst Richtung Qibla“ und „Im Toleranzbereich“ mit Haken in Akzent, sonst „Nach rechts drehen 39°“.
    @ViewBuilder
    private func status(_ alignment: QiblaAlignment?) -> some View {
        HStack(spacing: WatchMetrics.statusGap) {
            if let alignment {
                if alignment.isWithinToleranceRange {
                    Image(systemName: "checkmark")
                        .font(.system(size: WatchMetrics.statusSymbolSize * 0.75, weight: .bold))
                        .accessibilityHidden(true)
                    Text(alignment.isAligned ? L10n.facing : L10n.inTol)
                } else if let turn = alignment.turn {
                    Text(L10n.digits("\(turn == .left ? L10n.turnLeft : L10n.turnRight) \(alignment.degrees)°"))
                }
            }
        }
        .font(.system(size: WatchMetrics.statusFontSize, weight: .semibold))
        .foregroundStyle(alignment?.isWithinToleranceRange == true ? Palette.accent : Color.white)
        .lineLimit(1)
        .minimumScaleFactor(0.8)
        .lineHeight(1.25, fontSize: WatchMetrics.statusFontSize)
        .accessibilityElement(children: .combine)
    }

    /// „Qibla 137° SO“, in Mekka `inMecca`.
    private func info(_ qibla: Qibla) -> String {
        guard !qibla.isInMecca else { return L10n.inMecca }
        return L10n.qiblaAt(deg: String(qibla.wholeDegrees), dir: qibla.compassPoint.localizedAbbreviation)
    }
}
