import DesignSystem
import Foundation
import WatchConnectivity

/// Die Verbindung der Uhr zum iPhone (WatchConnectivity, Spec § 14.1).
///
/// Das iPhone legt seinen Stand in den Anwendungskontext (`updateApplicationContext`). Die Uhr bekommt ihn beim
/// Aktivieren (`receivedApplicationContext` – auch wenn er kam, während die App nicht lief) und danach bei jeder
/// Änderung. Weiter geht nur die Daten des Stands; lesen und speichern tut `WatchStore`.
final class WatchConnection: NSObject, WCSessionDelegate, Sendable {
    private let onState: @Sendable (Data) -> Void

    init(onState: @escaping @Sendable (Data) -> Void) {
        self.onState = onState
    }

    /// Öffnet die Verbindung; ohne iPhone (etwa im Simulator ohne Kopplung) passiert nichts.
    func activate() {
        guard WCSession.isSupported() else { return }
        let session = WCSession.default
        session.delegate = self
        session.activate()
    }

    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: (any Error)?) {
        if let error {
            WatchStore.log.error("Verbindung zum iPhone: \(error.localizedDescription, privacy: .public)")
        }
        guard activationState == .activated, let data = WatchContext.data(in: session.receivedApplicationContext) else { return }
        onState(data)
    }

    func session(_ session: WCSession, didReceiveApplicationContext applicationContext: [String: Any]) {
        guard let data = WatchContext.data(in: applicationContext) else { return }
        onState(data)
    }
}
