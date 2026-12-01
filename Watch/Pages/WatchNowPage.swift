import DesignSystem
import PrayerCore
import SwiftUI

/// Seite „Jetzt“ (Spec § 14.2, `wNowHTML()`): der Ort, der Bogen mit Sonnenaufgang und Verbotszeiten, darin das nächste
/// Gebet mit Uhrzeit und Countdown; darunter die laufende Verbotszeit und das Datum im Hidschra-Kalender.
struct WatchNowPage: View {
    let store: WatchStore

    var body: some View {
        TimelineView(AppMinuteSchedule(clock: store.clock)) { _ in
            let clock = store.clock
            switch store.day(at: clock.now) {
            case .success(let day):
                WatchNowContent(day: day, clock: clock)
            case .failure(let reason):
                WatchUnavailableContent(reason: reason)
            }
        }
    }
}

/// Der Inhalt der Seite „Jetzt“ zu einem Zeitpunkt.
struct WatchNowContent: View {
    let day: WatchDay
    let clock: any AppClock

    var body: some View {
        let now = clock.now
        VStack(spacing: 0) {
            city
            DayArc(phase: day.phase, style: .watch, showKerahat: day.showKerahat) {
                VStack(spacing: 0) {
                    Text(day.nextLine)
                        .font(.system(size: WatchMetrics.nextFontSize, weight: .semibold))
                        .monospacedDigit()
                        .foregroundStyle(Palette.textSecondary)
                        .lineLimit(1)
                        .minimumScaleFactor(0.8)
                        .lineHeight(1.2, fontSize: WatchMetrics.nextFontSize)
                    countdown(now: now)
                }
            }
            .accessibilityElement(children: .ignore)
            .accessibilityLabel(day.accessibilityLabel(remaining: day.phase.remaining))
            .accessibilityAddTraits(.updatesFrequently)
            .padding(.top, WatchMetrics.arcTop)
            kerahat
                .padding(.top, WatchMetrics.kerahatTop)
            Spacer(minLength: 0)
            Text(day.hijriDateText())
                .font(.system(size: WatchMetrics.dateFontSize, weight: .medium))
                .foregroundStyle(Palette.textSecondary)
                .lineLimit(1)
                .lineHeight(1.3, fontSize: WatchMetrics.dateFontSize)
        }
        .padding(.horizontal, WatchMetrics.pageInset)
        .padding(.bottom, WatchMetrics.pageBottom)
        .frame(maxWidth: .infinity, maxHeight: .infinity, alignment: .top)
        .ignoresSafeArea(edges: .bottom)
    }

    /// Pfeil vor dem Ort nur beim aktuellen Standort des iPhones.
    private var city: some View {
        HStack(spacing: WatchMetrics.cityGap) {
            if day.isCurrentLocation {
                Image(systemName: "location.fill")
                    .font(.system(size: WatchMetrics.citySymbolSize * 0.65, weight: .semibold))
                    .foregroundStyle(Palette.accent)
                    .frame(width: WatchMetrics.citySymbolSize)
                    .accessibilityHidden(true)
            }
            Text(day.cityName)
                .font(.system(size: WatchMetrics.cityFontSize, weight: .medium))
                .foregroundStyle(Palette.textSecondary)
                .lineLimit(1)
        }
        .lineHeight(1.2, fontSize: WatchMetrics.cityFontSize)
    }

    /// Der Countdown zum nächsten Ereignis; das System zählt ihn selbst, auch im Always On.
    private func countdown(now: Date) -> some View {
        let start = clock.deviceDate(for: now)
        let end = max(start, clock.deviceDate(for: day.next.date))
        return Text(timerInterval: start...end, countsDown: true)
            .font(.system(size: WatchMetrics.countdownFontSize, weight: .semibold, design: .rounded))
            .monospacedDigit()
            .tracking(WatchMetrics.countdownTracking)
            .foregroundStyle(Color.white)
            .multilineTextAlignment(.center)
            .lineHeight(1.05, fontSize: WatchMetrics.countdownFontSize)
    }

    /// Die laufende Verbotszeit; die Zeile hält ihre Höhe auch leer.
    private var kerahat: some View {
        HStack(spacing: WatchMetrics.kerahatGap) {
            if let text = day.kerahatLine {
                Circle()
                    .fill(Palette.kerahat)
                    .frame(width: WatchMetrics.kerahatDotSize, height: WatchMetrics.kerahatDotSize)
                    .accessibilityHidden(true)
                Text(text)
                    .font(.system(size: WatchMetrics.kerahatFontSize, weight: .semibold))
                    .foregroundStyle(Palette.kerahatText)
                    .lineLimit(1)
                    .minimumScaleFactor(0.8)
            }
        }
        .frame(minHeight: WatchMetrics.kerahatLineHeight)
    }
}

/// Ohne Zeiten für den Ort – dort geht die Sonne heute nicht auf oder nicht unter (`noTimes`).
struct WatchUnavailableContent: View {
    let reason: WatchDay.Unavailable

    var body: some View {
        switch reason {
        case .noState:
            WatchNoStatePage()
        case .noTimes(let city):
            VStack(spacing: WatchMetrics.emptyGap) {
                Text(city)
                    .font(.system(size: WatchMetrics.cityFontSize, weight: .medium))
                    .foregroundStyle(Palette.textSecondary)
                Text(L10n.noTimes)
                    .font(.system(size: WatchMetrics.footFontSize + 2))
                    .multilineTextAlignment(.center)
            }
            .padding(.horizontal, WatchMetrics.emptyInset)
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
    }
}
