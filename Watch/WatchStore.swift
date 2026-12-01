import DesignSystem
import Foundation
import Observation
import os
import PrayerCore

/// Die Seiten der App auf der Uhr, von oben nach unten (Spec § 14).
enum WatchPage: String, CaseIterable, Hashable, Sendable {
    /// Bogen, nächstes Gebet, Countdown, Verbotszeit, Datum im Hidschra-Kalender.
    case now
    /// Die sechs Zeiten mit den Verbotszeiten.
    case today
    /// Der Kompass – nur auf Uhren mit Kompass.
    case qibla
}

/// Der Stand der Uhr (Spec § 14.1).
///
/// Die Uhr rechnet selbst; was gilt, schickt das iPhone: Ort, Stadt, Berechnung mit Rechtsschule, Verbotszeiten an oder
/// aus, Sprache und Stil (`WidgetState`). `WatchStore` nimmt diesen Stand an, legt ihn in die App Group der Uhr – dort
/// lesen ihn später auch die Komplikationen (Phase 22) – und rechnet daraus mit PrayerCore die Zeiten von heute und
/// morgen (`WatchDay`). Ohne Stand zeigt die Uhr nur den Hinweis, Vaqt einmal auf dem iPhone zu öffnen.
///
/// Uhrzeit und Kurs laufen wie in der App über eine `AppClock` und eine `HeadingSource`; mit den Debug-Startargumenten
/// stehen sie fest.
@MainActor
@Observable
final class WatchStore {

    nonisolated static let log = Logger(subsystem: Bundle.main.bundleIdentifier ?? "Gebetszeiten", category: "watch")

    /// Der Stand vom iPhone; `nil`, solange noch keiner kam.
    private(set) var state: WidgetState?
    /// Ob die Uhr einen Kompass hat. Erst dann gibt es die Seite „Qibla“.
    private(set) var hasCompass = false
    /// Die Seite beim Start.
    let initialPage: WatchPage
    /// Woher der Kurs der Uhr kommt.
    @ObservationIgnored let headingSource: any HeadingSource

    /// Die Uhr aus den Startargumenten (`-debugTime`); `nil` heißt: die des Geräts – oder die eines iPhones mit
    /// Debug-Uhr, dessen Stand die Verschiebung mitbringt.
    @ObservationIgnored private let launchClock: (any AppClock)?
    /// Wo der Stand auf der Uhr liegt: in der App Group, mit Mock-Zeiten nirgends.
    @ObservationIgnored private let defaults: UserDefaults?
    /// Mit `-debugFixtureTimes` gilt der Stand aus den Startargumenten; was vom iPhone kommt, bleibt dann liegen.
    @ObservationIgnored private let isStateFixed: Bool
    /// Ob die Uhr wirklich mit dem iPhone spricht – in Tests nicht.
    @ObservationIgnored private let connects: Bool
    @ObservationIgnored private var connection: WatchConnection?

    init(
        state: WidgetState?, defaults: UserDefaults?, clock: (any AppClock)? = nil,
        headingSource: any HeadingSource, initialPage: WatchPage = .now, isStateFixed: Bool = false, connects: Bool = false
    ) {
        self.state = state ?? defaults.flatMap(WidgetState.load(from:))
        self.defaults = defaults
        launchClock = clock
        self.headingSource = headingSource
        self.initialPage = initialPage
        self.isStateFixed = isStateFixed
        self.connects = connects
    }

    // MARK: - Uhr und Zeiten

    /// Die Uhr der App. Ein iPhone mit `-debugTime` schickt seine Verschiebung mit; dann zeigt die Uhr dieselbe Zeit.
    var clock: any AppClock {
        if let launchClock { return launchClock }
        #if DEBUG
        if let offset = state?.clockOffset, offset != 0 {
            let now = Date()
            return DebugClock(startingAt: now.addingTimeInterval(offset), systemNow: now)
        }
        #endif
        return SystemClock()
    }

    /// Woher die Zeiten kommen: die echte Rechnung, in DEBUG mit Mock-Zeiten, wenn der Stand sie verlangt – wie in der
    /// Widget-Erweiterung des iPhones.
    var timesSource: any PrayerTimesSource {
        #if DEBUG
        if let debug = state?.debug, debug.fixtureTimes {
            return FixtureTimesSource(highLatitude: debug.highLatitude)
        }
        #endif
        return AdhanTimesSource()
    }

    /// Was die Seiten zu `now` (Uhr der App) zeigen.
    func day(at now: Date) -> Result<WatchDay, WatchDay.Unavailable> {
        WatchDay.make(state: state, at: now, source: timesSource)
    }

    // MARK: - Stand vom iPhone

    /// Nimmt einen Stand vom iPhone an und legt ihn in die App Group der Uhr. Gleiche Stände übergeht sie.
    func receive(_ data: Data) {
        guard !isStateFixed else { return }
        guard let state = WatchContext.state(from: data) else {
            Self.log.error("Stand vom iPhone nicht lesbar (\(data.count) Bytes)")
            return
        }
        guard state != self.state else { return }
        self.state = state
        if let defaults {
            state.save(to: defaults)
        }
        Self.log.notice("Neuer Stand vom iPhone: \(state.language.rawValue, privacy: .public), \(state.effectiveStyle.accent.rawValue, privacy: .public)")
    }

    // MARK: - Ablauf

    /// Beim Start: Verbindung zum iPhone öffnen und nachsehen, ob die Uhr einen Kompass hat.
    func start() async {
        if connects, connection == nil {
            let connection = WatchConnection { [weak self] data in
                Task { @MainActor in self?.receive(data) }
            }
            connection.activate()
            self.connection = connection
        }
        hasCompass = await headingSource.isAvailable()
    }
}

extension WatchStore {

    /// Der Stand der Uhr beim Start. In DEBUG-Builds gelten die Debug-Startargumente (CLAUDE.md).
    static func launch(arguments: [String] = ProcessInfo.processInfo.arguments) -> WatchStore {
        #if DEBUG
        let options = WatchLaunchOptions(arguments: arguments)
        for problem in options.problems {
            FileHandle.standardError.write(Data("Debug-Startargumente: \(problem)\n".utf8))
        }
        return options.makeStore()
        #else
        return WatchStore(
            state: nil, defaults: WidgetState.sharedDefaults, headingSource: WatchHeadingSource(), connects: true
        )
        #endif
    }
}
