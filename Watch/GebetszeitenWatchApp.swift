import DesignSystem
import PrayerCore
import SwiftUI

/// Die App auf der Apple Watch (Spec § 14, seit Phase 21): drei Seiten, senkrecht, die Krone blättert. Sie rechnet
/// selbst; Ort und Einstellungen kommen vom iPhone. Nur zusammen mit der App auf dem iPhone installierbar.
@main
struct GebetszeitenWatchApp: App {
    /// Stand, Uhr und Kompass. In DEBUG-Builds gelten die Debug-Startargumente (CLAUDE.md).
    @State private var store = WatchStore.launch()

    var body: some Scene {
        WindowGroup {
            WatchRootView(store: store)
        }
    }
}

/// Die Wurzel der Uhr: die Seiten, solange es einen Stand mit Ort gibt, sonst der Hinweis, Vaqt einmal auf dem iPhone zu
/// öffnen. Sprache und Grundfarbe kommen aus dem Stand des iPhones.
struct WatchRootView: View {
    let store: WatchStore
    @State private var page: WatchPage

    init(store: WatchStore) {
        self.store = store
        _page = State(initialValue: store.initialPage)
    }

    var body: some View {
        // Texte in der Sprache des iPhones und die Grundfarbe aus „Stil“, bevor die Seiten sie lesen (Spec § 14.1).
        L10n.chosenLanguage = store.state?.language
        AccentStore.shared.apply(store.state?.effectiveStyle ?? .standard)
        return content
            .id(store.state?.language)
            .environment(\.locale, L10n.locale)
            .environment(\.layoutDirection, L10n.layoutDirection)
            .tint(Palette.accent)
            .task { await store.start() }
    }

    @ViewBuilder
    private var content: some View {
        if store.state?.place == nil {
            NavigationStack {
                WatchNoStatePage()
                    .watchTitle(L10n.appName)
            }
        } else {
            NavigationStack {
                TabView(selection: $page) {
                    WatchNowPage(store: store)
                        .watchTitle(L10n.appName)
                        .tag(WatchPage.now)
                    WatchTodayPage(store: store)
                        .watchTitle(L10n.today)
                        .tag(WatchPage.today)
                    if store.hasCompass {
                        WatchQiblaPage(store: store)
                            .watchTitle(L10n.qibla)
                            .tag(WatchPage.qibla)
                    }
                }
                .tabViewStyle(.verticalPage)
            }
        }
    }
}

extension View {

    /// Der Titel einer Seite oben links, neben der Uhrzeit, in der Grundfarbe aus „Stil“ (Spec § 14).
    ///
    /// Als Eintrag der Werkzeugleiste: `navigationTitle` nähme auf der Uhr immer die Farbe des Assets `AccentColor` – auch
    /// bei einer anderen Grundfarbe – und stünde rechts unter der Uhrzeit.
    func watchTitle(_ title: String) -> some View {
        toolbar {
            ToolbarItem(placement: .topBarLeading) {
                Text(title)
                    .font(.system(size: WatchMetrics.titleFontSize, weight: .semibold))
                    .foregroundStyle(Palette.accent)
                    .lineLimit(1)
                    .accessibilityAddTraits(.isHeader)
            }
        }
    }
}

/// Takt der Seiten: jede volle Minute der App-Uhr. Gebetszeiten und Verbotszeiten liegen auf vollen Minuten; so wechseln
/// Seite und Bogen pünktlich. Den Countdown zählt das System selbst (`Text(timerInterval:)`).
struct AppMinuteSchedule: TimelineSchedule {
    /// App-Zeit minus Gerätezeit.
    let offset: TimeInterval

    init(clock: any AppClock) {
        let now = clock.now
        offset = now.timeIntervalSince(clock.deviceDate(for: now))
    }

    func entries(from startDate: Date, mode: TimelineScheduleMode) -> AnyIterator<Date> {
        // Die nächste volle Minute der App-Uhr, in Gerätezeit.
        let appStart = startDate.addingTimeInterval(offset).timeIntervalSinceReferenceDate
        var next = Date(timeIntervalSinceReferenceDate: (appStart / 60).rounded(.down) * 60 + 60).addingTimeInterval(-offset)
        var first: Date? = startDate
        return AnyIterator {
            if let date = first {
                first = nil
                return date
            }
            defer { next = next.addingTimeInterval(60) }
            return next
        }
    }
}
