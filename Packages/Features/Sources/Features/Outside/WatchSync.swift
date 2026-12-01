import DesignSystem
import Foundation
import os
import Synchronization
import WatchConnectivity

/// Der Weg zur Uhr: der Anwendungskontext von WatchConnectivity. Eigener Typ, damit sich `WatchSync` ohne gekoppelte Uhr
/// prüfen lässt.
public protocol WatchTransport: AnyObject, Sendable {
    /// Öffnet die Verbindung. `onReady` läuft, sobald sich etwas ändert, das das Schicken möglich macht: Die Verbindung
    /// ist aktiv, eine Uhr kam dazu, die App wurde auf ihr installiert.
    func activate(onReady: @escaping @Sendable () -> Void)
    /// Ob der Stand ankommen kann: Verbindung aktiv, eine Uhr gekoppelt und die App darauf installiert.
    var canSend: Bool { get }
    /// Die Daten des Stands im Kontext, der zuletzt geschickt wurde; `nil`, solange keiner geschickt wurde.
    var sentData: Data? { get }
    /// Schickt die Daten eines Stands als neuen Kontext.
    func send(_ data: Data) throws
}

/// Hält den Stand auf der Apple Watch aktuell (Spec § 14.1, seit Phase 21) – neben `WidgetSync`, mit demselben Stand.
///
/// Die Uhr rechnet selbst; was gilt, schickt das iPhone: Ort, Stadt, Berechnung mit Rechtsschule, Verbotszeiten an oder
/// aus, Sprache und Stil (`WidgetState`). Der Weg ist `updateApplicationContext`: WatchConnectivity hält nur den neuesten
/// Stand und liefert ihn, sobald die App auf der Uhr läuft. Geschickt wird nur, was sich geändert hat.
///
/// Mehrere Uhren: Wechselt man auf dem iPhone die Uhr, wird die Verbindung zur alten erst inaktiv, dann beendet; danach
/// aktiviert `WatchSync` sie für die neue und schickt den Stand dorthin (`sessionDidDeactivate`,
/// `sessionWatchStateDidChange`).
public final class WatchSync: WidgetPublishing, Sendable {

    static let log = Logger(subsystem: AppInfo.bundleIdentifier, category: "watch")

    /// Die Verbindung der App, über WatchConnectivity.
    public static let shared = WatchSync(transport: SessionWatchTransport.shared)

    private let transport: (any WatchTransport)?
    /// Der Stand, der zuletzt veröffentlicht wurde – er geht hinaus, sobald die Uhr ihn annehmen kann.
    private let pending = Mutex<Data?>(nil)

    /// - Parameter transport: ohne Weg (Gerät ohne WatchConnectivity) schickt `WatchSync` nichts.
    public init(transport: (any WatchTransport)?) {
        self.transport = transport
    }

    /// Öffnet die Verbindung zur Uhr – beim Start der App, vor dem ersten Stand.
    public func activate() {
        transport?.activate { [weak self] in self?.sendPending() }
    }

    /// Merkt sich den Stand und schickt ihn, wenn er sich geändert hat und die Uhr ihn annehmen kann.
    @MainActor
    public func publish(_ state: WidgetState) {
        do {
            let data = try WatchContext.data(for: state)
            pending.withLock { $0 = data }
            sendPending()
        } catch {
            Self.log.error("Stand für die Uhr nicht kodierbar: \(error.localizedDescription, privacy: .public)")
        }
    }

    /// Schickt den gemerkten Stand, falls er neu ist und die Uhr ihn annehmen kann.
    func sendPending() {
        guard let transport, transport.canSend, let data = pending.withLock({ $0 }) else { return }
        guard data != transport.sentData else { return }
        do {
            try transport.send(data)
            Self.log.notice("Stand an die Uhr geschickt (\(data.count) Bytes)")
        } catch {
            Self.log.error("Stand nicht an die Uhr geschickt: \(error.localizedDescription, privacy: .public)")
        }
    }
}

/// Schickt an mehrere Ziele – die Widgets in der App Group und die Uhr.
public struct CombinedWidgetPublisher: WidgetPublishing {
    public let publishers: [any WidgetPublishing]

    public init(_ publishers: [any WidgetPublishing]) {
        self.publishers = publishers
    }

    @MainActor
    public func publish(_ state: WidgetState) {
        for publisher in publishers {
            publisher.publish(state)
        }
    }
}

/// Der Weg über `WCSession.default`.
final class SessionWatchTransport: NSObject, WatchTransport, WCSessionDelegate {

    static let shared = SessionWatchTransport()

    /// Läuft, wenn sich etwas ändert, das das Schicken möglich macht.
    private let onReady = Mutex<(@Sendable () -> Void)?>(nil)

    private var session: WCSession? {
        WCSession.isSupported() ? .default : nil
    }

    func activate(onReady: @escaping @Sendable () -> Void) {
        self.onReady.withLock { $0 = onReady }
        guard let session else { return }
        session.delegate = self
        session.activate()
    }

    var canSend: Bool {
        guard let session else { return false }
        return session.activationState == .activated && session.isPaired && session.isWatchAppInstalled
    }

    var sentData: Data? {
        session.flatMap { WatchContext.data(in: $0.applicationContext) }
    }

    func send(_ data: Data) throws {
        try session?.updateApplicationContext(WatchContext.context(for: data))
    }

    private func ready() {
        onReady.withLock { $0 }?()
    }

    // MARK: - WCSessionDelegate

    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: (any Error)?) {
        if let error {
            WatchSync.log.error("Verbindung zur Uhr: \(error.localizedDescription, privacy: .public)")
        }
        ready()
    }

    func sessionWatchStateDidChange(_ session: WCSession) {
        ready()
    }

    /// Die Uhr wird gewechselt: Die alte Verbindung nimmt nichts mehr an.
    func sessionDidBecomeInactive(_ session: WCSession) {}

    /// Die alte Verbindung ist beendet; aktivieren gilt jetzt der neuen Uhr.
    func sessionDidDeactivate(_ session: WCSession) {
        session.activate()
    }
}
