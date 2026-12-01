import Foundation

/// Wie der Stand vom iPhone zur Uhr kommt (Spec § 14.1, seit Phase 21).
///
/// Das iPhone schickt bei jeder Änderung denselben Stand, den es für die Widgets in die App Group schreibt
/// (`WidgetState`): Ort, Stadt, Berechnung mit Rechtsschule, Verbotszeiten an oder aus, Sprache und Stil. Der Weg ist
/// der Anwendungskontext von WatchConnectivity (`updateApplicationContext`): Er hält nur den neuesten Stand, und die
/// Uhr bekommt ihn auch, wenn die App dort gerade nicht läuft. Der Kontext darf nur Property-List-Werte enthalten;
/// der Stand steht deshalb als JSON darin. Die Übertragung selbst verschlüsselt das System.
public enum WatchContext {

    /// Schlüssel des Stands im Kontext.
    public static let stateKey = "widgets.state"
    /// Schlüssel der Fassung des Formats. Eine Uhr, die eine neuere Fassung bekommt, liest den Stand trotzdem, solange
    /// er sich dekodieren lässt; die Fassung hilft beim Lesen von Protokollen.
    public static let versionKey = "version"
    /// Die Fassung, die dieses iPhone schreibt.
    public static let version = 1

    /// Der Stand als Daten für den Kontext.
    public static func data(for state: WidgetState) throws -> Data {
        let encoder = JSONEncoder()
        // Immer dieselben Bytes für denselben Stand – sonst sähe jeder Vergleich eine Änderung.
        encoder.outputFormatting = [.sortedKeys]
        return try encoder.encode(state)
    }

    /// Der Kontext zu den Daten eines Stands.
    public static func context(for data: Data) -> [String: Any] {
        [stateKey: data, versionKey: version]
    }

    /// Der Kontext zu einem Stand.
    public static func context(for state: WidgetState) throws -> [String: Any] {
        context(for: try data(for: state))
    }

    /// Die Daten des Stands aus einem Kontext; `nil`, wenn keine darin stehen.
    public static func data(in context: [String: Any]) -> Data? {
        context[stateKey] as? Data
    }

    /// Der Stand aus Daten; `nil`, wenn sie sich nicht lesen lassen.
    public static func state(from data: Data) -> WidgetState? {
        try? JSONDecoder().decode(WidgetState.self, from: data)
    }

    /// Der Stand aus einem Kontext; `nil` für einen leeren oder fremden Kontext.
    public static func state(from context: [String: Any]) -> WidgetState? {
        data(in: context).flatMap(state(from:))
    }
}
