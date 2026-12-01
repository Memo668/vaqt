import CoreLocation
import Foundation
import PrayerCore

/// Der Kompasskurs der Uhr über Core Location (Spec § 14.4).
///
/// Nur Uhren mit Kompass liefern einen Kurs (`CLLocationManager.headingAvailable()`); auf den übrigen – und im
/// Simulator – fehlt die Seite „Qibla“. Die Uhr bestimmt keinen eigenen Standort, den Ort schickt das iPhone (Bauplan,
/// entschieden am 25.11.2026). Ohne Standort kennt Core Location nur magnetisch Nord; der Kurs trägt das als
/// `reference` und weicht um die örtliche Missweisung ab (`docs/OPEN-QUESTIONS.md`, Annahmen in Phase 21).
@MainActor
final class WatchHeadingSource: NSObject, HeadingSource {
    private var manager: CLLocationManager?
    /// Wer gerade zuhört. Mit dem letzten Zuhörer hört der Kompass auf.
    private var listeners: [UUID: AsyncStream<Heading>.Continuation] = [:]

    nonisolated override init() {
        super.init()
    }

    func isAvailable() async -> Bool {
        CLLocationManager.headingAvailable()
    }

    func updates() async -> AsyncStream<Heading> {
        guard CLLocationManager.headingAvailable() else {
            return AsyncStream { $0.finish() }
        }
        // Es zählt nur der neueste Kurs.
        let (stream, continuation) = AsyncStream.makeStream(of: Heading.self, bufferingPolicy: .bufferingNewest(1))
        let id = UUID()
        listeners[id] = continuation
        continuation.onTermination = { [weak self] _ in
            Task { @MainActor in
                self?.remove(id)
            }
        }
        locationManager.startUpdatingHeading()
        return stream
    }

    /// Der Kurs zu einer Meldung: geografisch Nord, wenn Core Location ihn kennt, sonst magnetisch Nord.
    nonisolated static func heading(trueHeading: Double, magneticHeading: Double, accuracy: Double) -> Heading {
        if trueHeading >= 0 {
            return Heading(degrees: trueHeading, accuracy: accuracy, reference: .trueNorth)
        }
        return Heading(degrees: magneticHeading, accuracy: accuracy, reference: .magneticNorth)
    }

    private var locationManager: CLLocationManager {
        if let manager { return manager }
        let manager = CLLocationManager()
        // Ein Grad Auflösung, wie auf dem iPhone.
        manager.headingFilter = 1
        manager.delegate = self
        self.manager = manager
        return manager
    }

    private func remove(_ id: UUID) {
        listeners[id] = nil
        guard listeners.isEmpty, let manager else { return }
        manager.stopUpdatingHeading()
    }
}

// Core Location ruft auf dem Hauptthread zurück, auf dem der Manager angelegt wurde.
extension WatchHeadingSource: @preconcurrency CLLocationManagerDelegate {

    func locationManager(_ manager: CLLocationManager, didUpdateHeading newHeading: CLHeading) {
        let heading = Self.heading(
            trueHeading: newHeading.trueHeading, magneticHeading: newHeading.magneticHeading,
            accuracy: newHeading.headingAccuracy
        )
        for listener in listeners.values {
            listener.yield(heading)
        }
    }

    /// Die Uhr hat keine eigene Karte zum Kalibrieren; die Anzeige des Systems darf erscheinen.
    func locationManagerShouldDisplayHeadingCalibration(_ manager: CLLocationManager) -> Bool {
        true
    }

    func locationManager(_ manager: CLLocationManager, didFailWithError error: any Error) {}
}
