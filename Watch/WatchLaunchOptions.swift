#if DEBUG

import DesignSystem
import Foundation
import PrayerCore

/// Debug-Startargumente der Uhr, mit denen sich jedes Referenzbild unter `design/screenshots/watch/` nachstellen lässt –
/// dieselben wie in der App (CLAUDE.md), soweit sie für die Uhr etwas bedeuten (Spec § 14.6).
///
/// ```
/// -debugFixtureTimes            Mock-Zeiten und Einstellungen des Prototyps statt des Stands vom iPhone
/// -debugDate 2026-11-10
/// -debugTime 14:25              Uhr läuft ab hier weiter
/// -debugCity berlin|istanbul|madrid|mecca|jakarta
/// -debugHighLatitude            Berlin, 21. Juni
/// -debugMadhab hanafi|maliki|shafii|hanbali   nur mit -debugFixtureTimes
/// -debugAccent teal|green|…|sand              nur mit -debugFixtureTimes
/// -debugTab now|today|qibla     Seite beim Start
/// -debugQiblaHeading 137        fester Kurs – auch im Simulator, der keinen Kompass hat
/// -debugNoCompass               eine Uhr ohne Kompass: ohne Seite „Qibla“
/// -debugNoState                 die Seite ohne Stand vom iPhone (watch/w-40)
/// ```
///
/// Es gibt diesen Typ nur in DEBUG-Builds. Alles, was nicht mit `-debug` beginnt, wird übergangen; Argumente, die nur
/// das iPhone kennt (`-debugSkipOnboarding` …), auch.
struct WatchLaunchOptions: Equatable, Sendable {

    var fixtureTimes = false
    var date: CalendarDay?
    var time: ClockTime?
    var city: FixtureTimes.City?
    var highLatitude = false
    var madhab: Madhab?
    var accent: AccentColorID?
    var page: WatchPage?
    var qiblaHeading: Double?
    var noCompass = false
    var noState = false
    /// Was an den Debug-Argumenten nicht verstanden wurde; die Uhr gibt es beim Start aus.
    var problems: [String] = []

    /// Argumente des iPhones, die auf der Uhr nichts bedeuten – sie gelten nicht als Fehler, damit sich dieselben
    /// Argumente für beide Geräte nehmen lassen.
    static let phoneOnly: Set<String> = [
        "-debugSkipOnboarding", "-debugLocationDenied", "-debugOffline", "-debugNotifications", "-debugLiveActivity",
        "-debugLiveInverted",
    ]
    /// Argumente des iPhones mit Wert, die auf der Uhr nichts bedeuten.
    static let phoneOnlyWithValue: Set<String> = [
        "-debugOnboarding", "-debugDayOffset", "-debugWalk", "-debugWalkStep", "-debugQiblaAccuracy", "-debugAlarm",
        "-debugAlarmIn", "-debugCatalog", "-debugSound", "-debugLiveStyle",
    ]

    init() {}

    init(arguments: [String]) {
        var rest = arguments[...]
        while let argument = rest.popFirst() {
            guard argument.hasPrefix("-debug") else { continue }
            switch argument {
            case "-debugFixtureTimes":
                fixtureTimes = true
            case "-debugHighLatitude":
                highLatitude = true
            case "-debugNoCompass":
                noCompass = true
            case "-debugNoState":
                noState = true
            case "-debugDate":
                date = value(of: argument, from: &rest, expected: "ein Datum wie 2026-11-10") { CalendarDay($0) }
            case "-debugTime":
                time = value(of: argument, from: &rest, expected: "eine Uhrzeit wie 14:25") { ClockTime($0) }
            case "-debugCity":
                let cities = FixtureTimes.cities.map(\.id).joined(separator: ", ")
                city = value(of: argument, from: &rest, expected: "eine der Städte \(cities)") { FixtureTimes.city($0) }
            case "-debugMadhab":
                let schools = Madhab.allCases.map(\.rawValue).joined(separator: ", ")
                madhab = value(of: argument, from: &rest, expected: "eine der Rechtsschulen \(schools)") { Madhab(rawValue: $0) }
            case "-debugAccent":
                let colors = AccentColorID.allCases.map(\.rawValue).joined(separator: ", ")
                accent = value(of: argument, from: &rest, expected: "eine der Grundfarben \(colors)") { AccentColorID(rawValue: $0) }
            case "-debugTab":
                let pages = WatchPage.allCases.map(\.rawValue).joined(separator: ", ")
                page = value(of: argument, from: &rest, expected: "eine der Seiten \(pages)") { WatchPage(rawValue: $0) }
            case "-debugQiblaHeading":
                qiblaHeading = value(of: argument, from: &rest, expected: "ein Kurs von 0 bis unter 360 Grad") {
                    Double($0).flatMap { (0..<360).contains($0) ? $0 : nil }
                }
            case _ where Self.phoneOnly.contains(argument):
                continue
            case _ where Self.phoneOnlyWithValue.contains(argument):
                if let next = rest.first, !next.hasPrefix("-debug") {
                    rest.removeFirst()
                }
            default:
                problems.append("\(argument) ist kein bekanntes Debug-Argument.")
            }
        }
        if highLatitude, city != nil || date != nil {
            problems.append("-debugHighLatitude legt Berlin und den 21. Juni fest; -debugCity und -debugDate werden übergangen.")
        }
        if madhab != nil, !fixtureTimes {
            problems.append("-debugMadhab wirkt nur zusammen mit -debugFixtureTimes.")
        }
        if accent != nil, !fixtureTimes {
            problems.append("-debugAccent wirkt nur zusammen mit -debugFixtureTimes.")
        }
        if noState, fixtureTimes {
            problems.append("-debugNoState zeigt die Seite ohne Stand; -debugFixtureTimes wird übergangen.")
        }
    }

    /// Der Startwert des Kompasskurses im Prototyp (`S.qibla.heading`), wie auf dem iPhone.
    static let prototypeQiblaHeading = 99.0

    /// Der feste Kurs, der gilt; `nil` heißt, die Uhr fragt ihren Kompass. Mit Mock-Zeiten ohne Angabe der Startwert des
    /// Prototyps – so zeigt der Simulator, der keinen Kompass hat, die Seite „Qibla“. `-debugNoCompass` gewinnt.
    var effectiveQiblaHeading: Double? {
        guard !noCompass else { return nil }
        return qiblaHeading ?? (fixtureTimes ? Self.prototypeQiblaHeading : nil)
    }

    /// Die Stadt, die gilt: mit `-debugHighLatitude` immer Berlin, mit Mock-Zeiten ohne `-debugCity` ebenfalls.
    var effectiveCity: FixtureTimes.City? {
        if highLatitude { return FixtureTimes.city("berlin") }
        return city ?? (fixtureTimes ? FixtureTimes.city("berlin") : nil)
    }

    /// Der Tag, der gilt; `-debugHighLatitude` bedeutet immer den Tag aus `BERLIN_SUMMER`.
    var effectiveDate: CalendarDay? {
        highLatitude ? FixtureTimes.berlinSummer.day : date
    }

    /// Die Uhr zu den Argumenten; `nil` ohne Datum und Uhrzeit. Sie gelten in der Zeitzone der Stadt.
    func makeClock(system: any AppClock = SystemClock(), deviceTimeZone: TimeZone = .current) -> (any AppClock)? {
        guard effectiveDate != nil || time != nil else { return nil }
        let timeZone = effectiveCity.flatMap { TimeZone(identifier: $0.timeZoneIdentifier) } ?? deviceTimeZone
        return DebugClock.clock(day: effectiveDate, time: time, timeZone: timeZone, system: system)
    }

    /// Der Stand mit Mock-Zeiten, wie ihn ein iPhone mit `-debugFixtureTimes` schickte: die Stadt der Fixture als
    /// aktueller Standort, die Einstellungen des Prototyps, Rechtsschule und Grundfarbe aus den Argumenten, die Sprache
    /// der Uhr (`-AppleLanguages`).
    func fixtureState(language: AppLanguage) -> WidgetState? {
        guard fixtureTimes, !noState, let city = effectiveCity else { return nil }
        var calculation = CalculationSettings()
        if let madhab {
            calculation.madhab = madhab
        }
        return WidgetState(
            place: city.place(named: city.localizedName), cityName: city.localizedName, isCurrentLocation: true,
            calculation: calculation, showKerahat: true, language: language,
            style: AppStyle(accent: accent ?? .standard),
            debug: WidgetState.Debug(fixtureTimes: true, highLatitude: highLatitude, clockOffset: 0)
        )
    }

    /// Der Stand der Uhr zu den Argumenten.
    @MainActor
    func makeStore() -> WatchStore {
        let heading = effectiveQiblaHeading.map { Heading(degrees: $0) }
        let headingSource: any HeadingSource
        if noCompass || heading != nil {
            headingSource = FixedHeadingSource(heading: heading)
        } else {
            headingSource = WatchHeadingSource()
        }
        if noState {
            // Ohne Stand: nichts aus der App Group, nichts vom iPhone.
            return WatchStore(
                state: nil, defaults: nil, clock: makeClock(), headingSource: headingSource,
                initialPage: page ?? .now, isStateFixed: true
            )
        }
        if let state = fixtureState(language: L10n.systemLanguage) {
            return WatchStore(
                state: state, defaults: nil, clock: makeClock(), headingSource: headingSource,
                initialPage: page ?? .now, isStateFixed: true
            )
        }
        return WatchStore(
            state: nil, defaults: WidgetState.sharedDefaults, clock: makeClock(), headingSource: headingSource,
            initialPage: page ?? .now, connects: true
        )
    }

    /// Liest den Wert hinter einem Argument. Fehlt er oder passt er nicht, wird das als Problem notiert.
    private mutating func value<Value>(
        of argument: String, from rest: inout ArraySlice<String>, expected: String, parse: (String) -> Value?
    ) -> Value? {
        guard let text = rest.first, !text.hasPrefix("-debug") else {
            problems.append("\(argument) braucht einen Wert: \(expected).")
            return nil
        }
        rest.removeFirst()
        guard let value = parse(text) else {
            problems.append("\(argument) \(text) wird nicht verstanden. Erwartet wird \(expected).")
            return nil
        }
        return value
    }
}

extension FixtureTimes.City {

    /// Anzeigename aus dem String Catalog (`c_berlin` …), wie in der App.
    var localizedName: String {
        switch id {
        case "berlin": L10n.c_berlin
        case "istanbul": L10n.c_istanbul
        case "madrid": L10n.c_madrid
        case "mecca": L10n.c_mecca
        case "jakarta": L10n.c_jakarta
        default: id
        }
    }
}

#endif
