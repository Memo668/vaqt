import DesignSystem
import Foundation
import PrayerCore
import Synchronization
import Testing
@testable import Features

/// Der Abgleich mit der Apple Watch (Phase 21, Spec § 14.1): Das iPhone schickt denselben Stand wie an die Widgets, nur
/// wenn er sich geändert hat und die Uhr ihn annehmen kann – auch nachträglich, wenn eine Uhr dazukommt.
@MainActor
@Suite("Abgleich mit der Apple Watch")
struct WatchSyncTests {

    /// Ein Weg zur Uhr, der mitschreibt, was geschickt wird.
    final class RecordingTransport: WatchTransport, Sendable {
        private let state = Mutex((canSend: true, sent: [Data](), onReady: (@Sendable () -> Void)?.none))

        var canSend: Bool {
            get { state.withLock { $0.canSend } }
            set { state.withLock { $0.canSend = newValue } }
        }

        var sent: [Data] { state.withLock { $0.sent } }

        var sentData: Data? { sent.last }

        func activate(onReady: @escaping @Sendable () -> Void) {
            state.withLock { $0.onReady = onReady }
        }

        func send(_ data: Data) throws {
            state.withLock { $0.sent.append(data) }
        }

        /// Die Verbindung meldet sich: aktiv, Uhr gekoppelt, App installiert.
        func becomeReady() {
            canSend = true
            state.withLock { $0.onReady }?()
        }
    }

    /// Ein Ziel für Widgets, das sich die Stände merkt.
    final class RecordingPublisher: WidgetPublishing {
        private let states = Mutex([WidgetState]())
        var published: [WidgetState] { states.withLock { $0 } }

        @MainActor
        func publish(_ state: WidgetState) {
            states.withLock { $0.append(state) }
        }
    }

    static func state(madhab: Madhab = .hanafi, accent: AccentColorID = .teal) -> WidgetState {
        var calculation = CalculationSettings()
        calculation.madhab = madhab
        return WidgetState(
            place: .berlin, cityName: "Berlin", isCurrentLocation: false, calculation: calculation, showKerahat: true,
            language: .de, style: AppStyle(accent: accent)
        )
    }

    @Test("Ein neuer Stand geht einmal an die Uhr; derselbe Stand noch einmal nicht")
    func sendsOnlyChanges() throws {
        let transport = RecordingTransport()
        let sync = WatchSync(transport: transport)
        sync.publish(Self.state())
        sync.publish(Self.state())
        #expect(transport.sent.count == 1)
        #expect(WatchContext.state(from: try #require(transport.sent.first)) == Self.state())
        sync.publish(Self.state(madhab: .shafii))
        #expect(transport.sent.count == 2)
        #expect(transport.sentData.flatMap(WatchContext.state(from:))?.calculation.madhab == .shafii)
    }

    @Test("Ohne Uhr wartet der Stand und geht hinaus, sobald eine Uhr ihn annehmen kann")
    func waitsForWatch() {
        let transport = RecordingTransport()
        transport.canSend = false
        let sync = WatchSync(transport: transport)
        sync.activate()
        sync.publish(Self.state(accent: .ocean))
        #expect(transport.sent.isEmpty)
        transport.becomeReady()
        #expect(transport.sent.count == 1)
        #expect(transport.sentData.flatMap(WatchContext.state(from:))?.effectiveStyle.accent == .ocean)
        // Nur der neueste Stand zählt, und er geht nicht zweimal.
        transport.becomeReady()
        #expect(transport.sent.count == 1)
    }

    @Test("Ohne WatchConnectivity schickt WatchSync nichts und stürzt nicht ab")
    func withoutTransport() {
        let sync = WatchSync(transport: nil)
        sync.activate()
        sync.publish(Self.state())
    }

    @Test("Die App schickt denselben Stand an die Widgets und an die Uhr")
    func sameStateAsWidgets() throws {
        var snapshot = SettingsStore.Snapshot()
        snapshot.autoLocation = false
        snapshot.manualPlace = .berlin
        snapshot.calculation.madhab = .maliki
        snapshot.style = AppStyle(accent: .orange)
        let settings = SettingsStore(storage: .ephemeral(snapshot))
        let location = PlaceModel(settings: settings, locationSource: FixedLocationSource(place: nil, status: .notDetermined))
        let widgets = RecordingPublisher()
        let transport = RecordingTransport()
        let widgetSync = WidgetSync(
            settings: settings, location: location, clock: TestClock(instant("2026-11-10", "14:25")),
            publisher: CombinedWidgetPublisher([widgets, WatchSync(transport: transport)])
        )
        widgetSync.publish()
        let toWidgets = try #require(widgets.published.first)
        let toWatch = try #require(transport.sentData.flatMap(WatchContext.state(from:)))
        #expect(toWatch == toWidgets)
        #expect(toWatch.calculation.madhab == .maliki)
        #expect(toWatch.effectiveStyle.accent == .orange)
        #expect(toWatch.place == .berlin)
    }
}
