import CoreGraphics
import Foundation
import PrayerCore
import Testing
@testable import DesignSystem

/// Die Apple Watch (Phase 21, Spec § 14): der Stand, den das iPhone schickt, die Seiten, die die Uhr daraus rechnet, und
/// die Maße aus dem Prototyp (`ARCS.wapp`, `wDialSVG()`).
///
/// Gerechnet wird mit echten Zeiten für Berlin, Istanbul und Mekka am 10.11.2026 und mit den Mock-Zeiten des Prototyps
/// (Berlin: Asr 14:00, Verbotszeit vor Maghrib 15:42–16:27, Maghrib 16:27).
@Suite("Apple Watch")
struct WatchTests {

    // MARK: - Hilfen

    static let berlin = Place(
        name: "Berlin", countryCode: "DE", coordinates: Coordinates(latitude: 52.52, longitude: 13.405),
        timeZoneIdentifier: "Europe/Berlin"
    )
    static let istanbul = Place(
        name: "İstanbul", countryCode: "TR", coordinates: Coordinates(latitude: 41.0082, longitude: 28.9784),
        timeZoneIdentifier: "Europe/Istanbul"
    )
    static let mecca = Place(
        name: "Mekka", countryCode: "SA", coordinates: Coordinates(latitude: 21.4225, longitude: 39.8262),
        timeZoneIdentifier: "Asia/Riyadh"
    )

    /// Ein Zeitpunkt am 10.11.2026, „14:25“ oder mit Sekunden „14:25:01“.
    static func instant(_ time: String, in zone: String = "Europe/Berlin", day: String = "2026-11-10") -> Date {
        let parts = time.split(separator: ":")
        let minutes = ClockTime(parts.prefix(2).joined(separator: ":"))!
        let seconds = parts.count > 2 ? TimeInterval(parts[2])! : 0
        return CalendarDay(day)!.date(at: minutes, in: TimeZone(identifier: zone)!).addingTimeInterval(seconds)
    }

    static func state(
        place: Place? = berlin, madhab: Madhab = .hanafi, method: CalculationMethod? = nil, showKerahat: Bool = true,
        language: AppLanguage = .de, accent: AccentColorID = .teal, debug: WidgetState.Debug? = nil
    ) -> WidgetState {
        var calculation = CalculationSettings(method: method)
        calculation.madhab = madhab
        calculation.adjustments = MinuteAdjustments()
        return WidgetState(
            place: place, cityName: place?.name ?? "", isCurrentLocation: true, calculation: calculation,
            showKerahat: showKerahat, language: language, style: AppStyle(accent: accent), debug: debug
        )
    }

    static func day(_ state: WidgetState?, at now: Date, source: any PrayerTimesSource = AdhanTimesSource()) throws -> WatchDay {
        switch WatchDay.make(state: state, at: now, source: source) {
        case .success(let day): return day
        case .failure(let reason): throw Unavailable(reason: reason)
        }
    }

    struct Unavailable: Error {
        let reason: WatchDay.Unavailable
    }

    // MARK: - Stand vom iPhone (§ 14.1)

    @Test("Der Stand wird kodiert und von der Uhr unverändert wieder gelesen")
    func roundTrip() throws {
        let state = Self.state(
            place: Self.istanbul, madhab: .shafii, method: .diyanet, showKerahat: false, language: .ar, accent: .orange,
            debug: WidgetState.Debug(fixtureTimes: true, highLatitude: false, clockOffset: -1234.5)
        )
        let context = try WatchContext.context(for: state)
        #expect(context[WatchContext.versionKey] as? Int == WatchContext.version)
        #expect(WatchContext.state(from: context) == state)
    }

    @Test("Derselbe Stand ergibt dieselben Bytes – sonst sähe das iPhone jedes Mal eine Änderung")
    func stableBytes() throws {
        let state = Self.state()
        #expect(try WatchContext.data(for: state) == WatchContext.data(for: state))
        #expect(try WatchContext.data(for: state) != WatchContext.data(for: Self.state(madhab: .maliki)))
    }

    @Test("Ein leerer oder fremder Kontext ist kein Stand")
    func foreignContext() {
        #expect(WatchContext.state(from: [:]) == nil)
        #expect(WatchContext.state(from: [WatchContext.stateKey: "Text"]) == nil)
        #expect(WatchContext.state(from: [WatchContext.stateKey: Data("{}".utf8)]) == nil)
    }

    @Test("Ein Stand vor der Rechtsschule (Phase 18) wird mit Hanafi gelesen")
    func olderState() throws {
        let data = try WatchContext.data(for: Self.state(madhab: .shafii))
        var json = try #require(try JSONSerialization.jsonObject(with: data) as? [String: Any])
        var calculation = try #require(json["calculation"] as? [String: Any])
        calculation["madhab"] = nil
        json["calculation"] = calculation
        let older = try JSONSerialization.data(withJSONObject: json)
        #expect(WatchContext.state(from: older)?.calculation.madhab == .hanafi)
    }

    // MARK: - Dieselben Zeiten wie auf dem iPhone

    @Test("Ohne Stand oder ohne Ort gibt es keine Seiten")
    func withoutState() {
        guard case .failure(.noState) = WatchDay.make(state: nil, at: Self.instant("14:25"), source: AdhanTimesSource()) else {
            Issue.record("ohne Stand")
            return
        }
        guard case .failure(.noState) = WatchDay.make(state: Self.state(place: nil), at: Self.instant("14:25"), source: AdhanTimesSource()) else {
            Issue.record("ohne Ort")
            return
        }
    }

    @Test(
        "Zeiten, Phase und Verbotszeiten wie auf der Zeiten-Seite des iPhones",
        arguments: [(berlin, "Europe/Berlin"), (istanbul, "Europe/Istanbul"), (mecca, "Asia/Riyadh")], Madhab.allCases
    )
    func sameAsPhone(place: (Place, String), madhab: Madhab) throws {
        let state = Self.state(place: place.0, madhab: madhab)
        for time in ["04:30", "07:30", "11:50", "14:25", "16:05", "23:30"] {
            let now = Self.instant(time, in: place.1)
            let day = try Self.day(state, at: now)
            // So rechnet `TodayModel.refresh()` auf dem iPhone.
            let timeline = try #require(AdhanTimesSource().timeline(at: now, place: place.0, settings: state.calculation))
            let phase = try #require(timeline.phase(at: now))
            #expect(day.timeline == timeline)
            #expect(day.phase == phase)
            #expect(day.rows == PrayerRowModel.rows(for: phase, showKerahat: true))
            #expect(day.activeKerahat == phase.activeKerahat)
        }
    }

    @Test("Die Uhr rechnet in der Zeitzone des Ortes, nicht in der der Uhr")
    func placeTimeZone() throws {
        // 23:30 in Berlin ist schon 01:30 am 11.11. in Istanbul.
        let now = Self.instant("23:30")
        let day = try Self.day(Self.state(place: Self.istanbul), at: now)
        #expect(day.timeline.today.day == CalendarDay("2026-11-11"))
    }

    @Test("Verbotszeiten aus: keine Zeilen, keine laufende Verbotszeit")
    func kerahatOff() throws {
        let day = try Self.day(Self.state(showKerahat: false), at: Self.instant("16:05"), source: FixtureTimesSource())
        #expect(day.rows.allSatisfy { $0.kerahat == nil })
        #expect(day.activeKerahat == nil)
        #expect(day.kerahatLine == nil)
    }

    @Test("Mit Mock-Zeiten: Maghrib als nächstes, um 16:05 „Verbotszeit bis 16:27“ (watch/w-10, w-11)")
    func fixtureTexts() throws {
        L10n.chosenLanguage = .de
        defer { L10n.chosenLanguage = nil }
        let afternoon = try Self.day(Self.state(), at: Self.instant("14:25:01"), source: FixtureTimesSource())
        #expect(afternoon.nextLine == "Maghrib · 16:27")
        #expect(afternoon.kerahatLine == nil)
        #expect(afternoon.rows.first { $0.prayer == .asr }?.status == .current)
        let prohibited = try Self.day(Self.state(), at: Self.instant("16:05"), source: FixtureTimesSource())
        #expect(prohibited.kerahatLine == "Verbotszeit bis 16:27")
        #expect(prohibited.rows.first { $0.prayer == .asr }?.kerahat?.isActive == true)
        #expect(prohibited.hijriDateText(locale: Locale(identifier: "de_DE")) == "30. Dschumada I 1448")
    }

    @Test("Die Methode im Fuß: die gewählte, sonst die automatische des Ortes")
    func footnote() throws {
        L10n.chosenLanguage = .de
        defer { L10n.chosenLanguage = nil }
        let automatic = try Self.day(Self.state(place: Self.istanbul), at: Self.instant("14:25"))
        #expect(automatic.footnote == "Diyanet · Einstellungen kommen vom iPhone")
        let chosen = try Self.day(Self.state(method: .mwl), at: Self.instant("14:25"))
        #expect(chosen.footnote == "MWL · Einstellungen kommen vom iPhone")
    }

    @Test("Der Takt: nächstes Ereignis oder Grenze einer Verbotszeit")
    func nextChange() throws {
        let day = try Self.day(Self.state(), at: Self.instant("14:25"), source: FixtureTimesSource())
        // Mock-Zeiten Berlin: Verbotszeit vor Maghrib ab 15:42.
        #expect(day.nextChange(after: Self.instant("14:25")) == Self.instant("15:42"))
        #expect(day.nextChange(after: Self.instant("15:50")) == Self.instant("16:27"))
    }

    // MARK: - Maße (`ARCS.wapp`, `wDialSVG()`)

    @Test("Der Bogen der Uhr hat die Maße von ARCS.wapp")
    func arcMetrics() {
        let metrics = DayArcStyle.watch.metrics
        #expect(metrics == .watch)
        #expect(metrics.size == CGSize(width: 196, height: 124))
        #expect(metrics.center == CGPoint(x: 98, y: 112))
        #expect(metrics.radius == 90)
        #expect(metrics.endAngle == 0.42)
        #expect(metrics.markerRadius == 9 && metrics.currentMarkerRadius == 10.5)
        #expect(metrics.trackWidth == 7 && metrics.kerahatWidth == 7)
        #expect(!metrics.showsTimes)
        // Die Enden des Bogens liegen wie im Prototyp: arcPoint(0, ARCS.wapp) = (98 − 90 cos 0,42 | 112 − 90 sin 0,42).
        let fajr = metrics.point(at: 0)
        #expect(abs(fajr.x - 15.822) < 0.001 && abs(fajr.y - 75.302) < 0.001)
        let isha = metrics.point(at: 1)
        #expect(abs(isha.x - 180.178) < 0.001 && abs(isha.y - 75.302) < 0.001)
    }

    @Test("Der Kompass der Uhr: 124 pt für 200 Einheiten, Striche bis Radius 98")
    func compassMetrics() {
        #expect(WatchCompassMetrics.scale == 0.62)
        let north = WatchCompassMetrics.point(radius: 98, degrees: 0)
        #expect(abs(north.x - 62) < 0.001 && abs(north.y - (62 - 60.76)) < 0.001)
        let east = WatchCompassMetrics.point(radius: 64, degrees: 90)
        #expect(abs(east.x - (62 + 39.68)) < 0.001 && abs(east.y - 62) < 0.001)
        #expect(CompassPoint.cardinals == [.north, .east, .south, .west])
    }
}
