import DesignSystem
import Foundation
import PrayerCore
import Testing
@testable import GebetszeitenWatch

/// Der Stand der Uhr (Spec § 14.1): annehmen, speichern, wieder lesen – und mit ihm dieselben Zeiten wie das iPhone.
@MainActor
@Suite("Stand der Uhr")
struct WatchStoreTests {

    static let berlin = FixtureTimes.city("berlin")!.place(named: "Berlin")
    static let istanbul = FixtureTimes.city("istanbul")!.place(named: "Istanbul")

    /// 10.11.2026, 14:25 in Berlin.
    static let afternoon = CalendarDay(year: 2026, month: 11, day: 10)!
        .date(at: ClockTime(minutesSinceMidnight: 14 * 60 + 25), in: TimeZone(identifier: "Europe/Berlin")!)

    static func state(
        place: Place? = berlin, madhab: Madhab = .hanafi, showKerahat: Bool = true, accent: AccentColorID = .teal,
        debug: WidgetState.Debug? = nil
    ) -> WidgetState {
        var calculation = CalculationSettings()
        calculation.madhab = madhab
        return WidgetState(
            place: place, cityName: place?.name ?? "", isCurrentLocation: true, calculation: calculation,
            showKerahat: showKerahat, language: .de, style: AppStyle(accent: accent), debug: debug
        )
    }

    static func defaults() -> UserDefaults {
        let name = "watch-tests-\(UUID().uuidString)"
        let defaults = UserDefaults(suiteName: name)!
        defaults.removePersistentDomain(forName: name)
        return defaults
    }

    static func store(state: WidgetState? = nil, defaults: UserDefaults? = nil, fixed: Bool = false) -> WatchStore {
        WatchStore(
            state: state, defaults: defaults, headingSource: FixedHeadingSource(heading: nil), isStateFixed: fixed
        )
    }

    @Test("Ohne Stand zeigt die Uhr nur den Hinweis")
    func withoutState() {
        let store = Self.store()
        #expect(store.state == nil)
        guard case .failure(.noState) = store.day(at: Self.afternoon) else {
            Issue.record("Ohne Stand darf es keine Seiten geben")
            return
        }
    }

    @Test("Ein Stand ohne Ort gilt wie keiner")
    func stateWithoutPlace() {
        let store = Self.store(state: Self.state(place: nil))
        guard case .failure(.noState) = store.day(at: Self.afternoon) else {
            Issue.record("Ohne Ort darf es keine Seiten geben")
            return
        }
    }

    @Test("Der Stand vom iPhone wird übernommen, in der App Group der Uhr gespeichert und beim nächsten Start gelesen")
    func receiveAndReload() throws {
        let defaults = Self.defaults()
        let store = Self.store(defaults: defaults)
        let state = Self.state(madhab: .maliki, accent: .ocean)
        store.receive(try WatchContext.data(for: state))
        #expect(store.state == state)
        #expect(WidgetState.load(from: defaults) == state)
        #expect(Self.store(defaults: defaults).state == state)
    }

    @Test("Unlesbare Daten ändern nichts")
    func unreadable() {
        let state = Self.state()
        let store = Self.store(state: state)
        store.receive(Data("kein Stand".utf8))
        #expect(store.state == state)
    }

    @Test("Mit Mock-Zeiten aus den Startargumenten bleibt der Stand fest")
    func fixedState() throws {
        let state = Self.state()
        let store = Self.store(state: state, fixed: true)
        store.receive(try WatchContext.data(for: Self.state(place: Self.istanbul)))
        #expect(store.state == state)
    }

    @Test("Die Uhr rechnet dieselben Zeiten und Verbotszeiten wie das iPhone", arguments: Madhab.allCases)
    func sameTimesAsPhone(madhab: Madhab) throws {
        let state = Self.state(madhab: madhab)
        let store = Self.store(state: state)
        guard case .success(let day) = store.day(at: Self.afternoon) else {
            Issue.record("Keine Zeiten")
            return
        }
        // So rechnet die Zeiten-Seite des iPhones (`TodayModel.refresh()`).
        let timeline = try #require(AdhanTimesSource().timeline(at: Self.afternoon, place: Self.berlin, settings: state.calculation))
        let phase = try #require(timeline.phase(at: Self.afternoon))
        #expect(day.timeline == timeline)
        #expect(day.phase == phase)
        #expect(day.rows == PrayerRowModel.rows(for: phase, showKerahat: true))
        #expect(day.rows.compactMap(\.kerahat).count == (madhab == .maliki ? 2 : 3))
    }

    @Test("Die Debug-Uhr eines iPhones gilt auch auf der Uhr")
    func clockOffset() {
        let store = Self.store(state: Self.state(debug: WidgetState.Debug(fixtureTimes: true, highLatitude: false, clockOffset: 3600)))
        #expect(abs(store.clock.now.timeIntervalSinceNow - 3600) < 5)
        #expect(store.timesSource is FixtureTimesSource)
        #expect(Self.store(state: Self.state()).timesSource is AdhanTimesSource)
    }
}
