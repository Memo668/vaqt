import DesignSystem
import Foundation
import PrayerCore
import Testing
@testable import GebetszeitenWatch

/// Die Debug-Startargumente der Uhr (Spec § 14.6): dieselben wie in der App, soweit sie für die Uhr etwas bedeuten.
@MainActor
@Suite("Debug-Startargumente der Uhr")
struct WatchLaunchOptionsTests {

    @Test("Ohne Argumente gilt nichts Festes")
    func empty() {
        let options = WatchLaunchOptions(arguments: ["Gebetszeiten"])
        #expect(options == WatchLaunchOptions())
        #expect(options.makeClock() == nil)
        #expect(options.effectiveQiblaHeading == nil)
    }

    @Test("Die Argumente des Referenzbilds watch/w-10")
    func reference() throws {
        let options = WatchLaunchOptions(arguments: [
            "-debugFixtureTimes", "-debugDate", "2026-11-10", "-debugTime", "14:25", "-debugCity", "berlin", "-debugTab", "today",
        ])
        #expect(options.problems.isEmpty)
        #expect(options.page == .today)
        #expect(options.effectiveCity?.id == "berlin")
        // Mit Mock-Zeiten ohne Kurs der Startwert des Prototyps, damit die Seite „Qibla“ auch im Simulator erscheint.
        #expect(options.effectiveQiblaHeading == WatchLaunchOptions.prototypeQiblaHeading)
        let clock = try #require(options.makeClock())
        let berlin = TimeZone(identifier: "Europe/Berlin")!
        #expect(CalendarDay(clock.now, in: berlin) == CalendarDay(year: 2026, month: 11, day: 10))
        #expect(ClockTime(clock.now, in: berlin).minutesSinceMidnight == 14 * 60 + 25)
    }

    @Test("Mock-Zeiten ergeben den Stand eines iPhones mit denselben Argumenten")
    func fixtureState() throws {
        let options = WatchLaunchOptions(arguments: ["-debugFixtureTimes", "-debugMadhab", "maliki", "-debugAccent", "orange"])
        let state = try #require(options.fixtureState(language: .de))
        #expect(state.place?.coordinates == FixtureTimes.city("berlin")?.coordinates)
        #expect(state.calculation.madhab == .maliki)
        #expect(state.effectiveStyle.accent == .orange)
        #expect(state.isCurrentLocation)
        #expect(state.debug?.fixtureTimes == true)
    }

    @Test("Ohne Stand und ohne Kompass")
    func noStateNoCompass() {
        let options = WatchLaunchOptions(arguments: ["-debugNoState", "-debugNoCompass", "-debugQiblaHeading", "137"])
        #expect(options.noState)
        #expect(options.effectiveQiblaHeading == nil)
        #expect(options.fixtureState(language: .de) == nil)
        let store = options.makeStore()
        #expect(store.state == nil)
    }

    @Test("Argumente nur für das iPhone gelten nicht als Fehler, unbekannte schon")
    func phoneOnly() {
        let options = WatchLaunchOptions(arguments: [
            "-debugSkipOnboarding", "-debugCatalog", "carplay", "-debugWalk", "dhuhr", "-debugGibtsNicht",
        ])
        #expect(options.problems == ["-debugGibtsNicht ist kein bekanntes Debug-Argument."])
    }

    @Test("Fehlende und falsche Werte werden gemeldet")
    func problems() {
        let options = WatchLaunchOptions(arguments: ["-debugTab", "settings", "-debugMadhab", "hanafi", "-debugTime"])
        #expect(options.page == nil)
        #expect(options.problems.count == 3)
    }
}
