import DesignSystem
import PrayerCore
import SwiftUI

/// Seite „Heute“ (Spec § 14.3, `wListHTML()`): die sechs Zeiten wie auf dem iPhone, die Verbotszeiten nach der
/// Rechtsschule unter Sonnenaufgang, Dhuhr und Asr; darunter Methode und „Einstellungen kommen vom iPhone“. Die Krone
/// rollt die Liste und blättert an ihrem Ende zur nächsten Seite.
struct WatchTodayPage: View {
    let store: WatchStore

    var body: some View {
        TimelineView(AppMinuteSchedule(clock: store.clock)) { _ in
            switch store.day(at: store.clock.now) {
            case .success(let day):
                WatchTodayContent(day: day)
            case .failure(let reason):
                WatchUnavailableContent(reason: reason)
            }
        }
    }
}

/// Die Liste zu einem Zeitpunkt.
struct WatchTodayContent: View {
    let day: WatchDay

    var body: some View {
        ScrollView {
            VStack(spacing: WatchMetrics.rowGap) {
                ForEach(day.rows) { row in
                    WatchPrayerRow(row: row)
                }
                Text(day.footnote)
                    .font(.system(size: WatchMetrics.footFontSize))
                    .foregroundStyle(Palette.textSecondary)
                    .multilineTextAlignment(.center)
                    .lineHeight(1.35, fontSize: WatchMetrics.footFontSize)
                    .padding(.horizontal, WatchMetrics.footInset)
                    .padding(.top, WatchMetrics.footTop - WatchMetrics.rowGap)
            }
            .padding(.horizontal, WatchMetrics.listInset)
            .padding(.top, WatchMetrics.listTop)
            .padding(.bottom, WatchMetrics.listBottom)
        }
    }
}

/// Eine Zeile der Liste (`.w-row`): Symbol, Name, Uhrzeit, darunter die Verbotszeit. Die laufende Zeile ist mit Akzent
/// getönt, vergangene stehen in Sekundärfarbe.
struct WatchPrayerRow: View {
    let row: PrayerRowModel

    var body: some View {
        VStack(alignment: .leading, spacing: WatchMetrics.rowKerahatTop) {
            HStack(spacing: WatchMetrics.rowColumnGap) {
                Image(systemName: row.prayer.symbolName)
                    .font(.system(size: WatchMetrics.rowSymbolSize * 0.66, weight: .semibold))
                    .foregroundStyle(row.status == .current ? Color.white : Palette.accent)
                    .opacity(row.status == .passed ? WatchMetrics.passedSymbolOpacity : 1)
                    .frame(width: WatchMetrics.rowSymbolBox)
                    .accessibilityHidden(true)
                Text(row.prayer.localizedName)
                    .font(.system(size: WatchMetrics.rowFontSize, weight: .medium))
                    .tracking(WatchMetrics.rowTracking)
                    .lineLimit(1)
                    .minimumScaleFactor(0.85)
                    .frame(maxWidth: .infinity, alignment: .leading)
                Text(L10n.time(row.time))
                    .font(.system(size: WatchMetrics.rowFontSize, weight: .semibold))
                    .tracking(WatchMetrics.rowTracking)
                    .monospacedDigit()
            }
            .foregroundStyle(row.status == .passed ? Palette.textSecondary : Color.white)
            .lineHeight(1.2, fontSize: WatchMetrics.rowFontSize)
            if let kerahat = row.kerahat {
                HStack(spacing: WatchMetrics.rowColumnGap) {
                    Circle()
                        .fill(Palette.kerahat)
                        .frame(width: WatchMetrics.kerahatDotSize, height: WatchMetrics.kerahatDotSize)
                        .frame(width: WatchMetrics.rowSymbolBox)
                        .accessibilityHidden(true)
                    Text(kerahat.text)
                        .font(.system(size: WatchMetrics.rowKerahatFontSize, weight: kerahat.isActive ? .bold : .medium))
                        .monospacedDigit()
                        .foregroundStyle(Palette.kerahatText)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                }
                .lineHeight(1.25, fontSize: WatchMetrics.rowKerahatFontSize)
            }
        }
        .padding(.vertical, WatchMetrics.rowVerticalPadding)
        .padding(.horizontal, WatchMetrics.rowHorizontalPadding)
        .frame(maxWidth: .infinity, minHeight: WatchMetrics.rowMinHeight, alignment: .leading)
        .background(
            row.status == .current ? WatchMetrics.currentRowFill : WatchMetrics.rowFill,
            in: .rect(cornerRadius: WatchMetrics.rowCornerRadius, style: .continuous)
        )
        .accessibilityElement(children: .combine)
        .accessibilityAddTraits(row.status == .current ? .isSelected : [])
    }
}
