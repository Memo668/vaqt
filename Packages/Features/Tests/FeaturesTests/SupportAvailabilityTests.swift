import DesignSystem
import Foundation
import PrayerCore
import Testing
@testable import Features

/// Phase 26 (Spec § 15.6): Vaqt 1.0 erscheint ohne Unterstützung. Ein Schalter, `SupportAvailability.isOffered`,
/// entscheidet, ob ein `SupportStore` entsteht; ohne ihn gibt es weder Zeile noch Erinnerung, Herz, Abzeichen oder Gold,
/// und die App fragt StoreKit nicht. Die Tests prüfen, dass App und Debug-Start dem Schalter folgen – in beiden
/// Stellungen, damit später eine Zeile genügt.
@MainActor
@Suite("Unterstützen: Schalter")
struct SupportAvailabilityTests {

    private let start = instant("2026-11-10", "14:25")

    @Test("die ausgelieferte App folgt dem Schalter: ohne Unterstützung kein Store, mit ihr der App Store")
    func live() {
        let support = AppEnvironment.live.support
        if SupportAvailability.isOffered {
            #expect(support?.backend == .storeKit)
        } else {
            #expect(support == nil)
        }
        // Previews und Tests ohne eigene Angabe ebenso – mit Mock-Preisen, wenn sie angeboten wird.
        let preview = AppEnvironment(clock: SystemClock(), locationSource: AppEnvironment.pendingLocationSource)
        #expect((preview.support == nil) == !SupportAvailability.isOffered)
    }

    #if DEBUG

    @Test("Debug ohne -debugSupport: wie die App – mit Mock-Zeiten Mock-Preise, sonst der App Store, aus ist aus")
    func debugFollowsSwitch() {
        let fixture = LaunchOptions(arguments: ["-debugFixtureTimes"])
        #expect(fixture.supportSetup(now: start, offered: false) == nil)
        #expect(fixture.supportSetup(now: start, offered: true)?.backend == .fixture(FixtureSupportBackend.Scenario()))
        let plain = LaunchOptions(arguments: [])
        #expect(plain.supportSetup(now: start, offered: false) == nil)
        #expect(plain.supportSetup(now: start, offered: true)?.backend == .storeKit)
        // Der Start der App nimmt den Schalter, so wie er steht: Aufnahmen mit Mock-Zeiten sehen aus wie Vaqt 1.0.
        let environment = AppEnvironment(options: fixture)
        #expect((environment.support == nil) == !SupportAvailability.isOffered)
    }

    @Test("-debugSupport und -debugTab support schalten die Unterstützung auch bei „aus“ ein")
    func debugTurnsOn() {
        // -debugSupport: Mock-Preise, mit und ohne Mock-Zeiten – für 28, 29, 72-supporter, 83, 87-supporter.
        for arguments in [["-debugFixtureTimes", "-debugSupport", "ready"], ["-debugSupport", "reminder"]] {
            let setup = LaunchOptions(arguments: arguments).supportSetup(now: start, offered: false)
            #expect(setup != nil, "\(arguments)")
            #expect(setup?.backend != .storeKit, "\(arguments)")
        }
        // -debugTab support: mit Mock-Zeiten Mock-Preise (`compare-settings`), ohne der App Store wie vor Phase 26.
        let page = LaunchOptions(arguments: ["-debugFixtureTimes", "-debugTab", "support"])
        #expect(page.supportSetup(now: start, offered: false)?.backend == .fixture(FixtureSupportBackend.Scenario()))
        #expect(LaunchOptions(arguments: ["-debugTab", "support"]).supportSetup(now: start, offered: false)?.backend == .storeKit)
        // Über die Umgebung: der Store entsteht.
        let environment = AppEnvironment(options: LaunchOptions(arguments: ["-debugFixtureTimes", "-debugSupport", "sub"]))
        #expect(environment.support != nil)
    }

    #endif

    @Test("Herz in der Leiste (Spec § 15.3, § 15.6): ohne Käufe immer das schlichte, mit Käufen das goldene nur mit Abo")
    func heart() {
        #expect(TopBarHeart.style(offersSupport: false, isSupporter: false) == .plain)
        #expect(TopBarHeart.style(offersSupport: true, isSupporter: true) == .golden)
        #expect(TopBarHeart.style(offersSupport: true, isSupporter: false) == nil)
        #expect(TopBarHeart(style: .plain, action: {}).label == L10n.supportRow(app: L10n.appName))
        #expect(TopBarHeart(style: .golden, action: {}).label == L10n.tipSubActive(app: L10n.appName))
    }

    @Test("Schritt 5 des Onboardings: ohne Unterstützung der Text ohne Verweis auf Einstellungen › Unterstützen")
    func onboardingText() {
        #expect(OnboardingView.freeMessage(offersSupport: true) == L10n.ob4Body(app: L10n.appName))
        #expect(OnboardingView.freeMessage(offersSupport: false) == L10n.ob4BodyNoSupport(app: L10n.appName))
        #expect(OnboardingView.freeMessage(offersSupport: false) != OnboardingView.freeMessage(offersSupport: true))
    }
}
