import Foundation

/// Was die Erinnerung an die Unterstützung sich merkt (Spec § 15.4). Jedes Gerät zählt für sich.
public struct SupportReminderRecord: Hashable, Codable, Sendable {
    /// Der erste Start einer Version mit der Erinnerung.
    public var firstLaunch: Date?
    /// Zuletzt weggeklickt oder angetippt.
    public var lastDismissed: Date?
    /// Die letzte Zahlung: eine einmalige Unterstützung oder eine Abbuchung des Abos.
    public var lastPayment: Date?

    public init(firstLaunch: Date? = nil, lastDismissed: Date? = nil, lastPayment: Date? = nil) {
        self.firstLaunch = firstLaunch
        self.lastDismissed = lastDismissed
        self.lastPayment = lastPayment
    }
}

/// Wann das Banner „Unterstütze Vaqt gerne …“ auf der Zeiten-Seite erscheint (Spec § 15.4, entschieden am
/// 01.12.2026):
///
/// - mit laufendem Abo nie,
/// - das erste Mal 10 Tage nach dem ersten Start,
/// - nach X oder Antippen 10 Tage später wieder,
/// - nach einer Zahlung 180 Tage Ruhe, danach wieder alle 10 Tage.
///
/// Fällig bleibt es, bis man es wegklickt oder antippt.
public enum SupportReminder {
    /// Abstand der Erinnerungen: 10 Tage.
    public static let interval: TimeInterval = 10 * 86_400
    /// Ruhe nach einer Zahlung: 180 Tage.
    public static let quietAfterPayment: TimeInterval = 180 * 86_400

    /// Ab wann das Banner fällig ist; `nil`, solange der erste Start nicht vermerkt ist.
    public static func dueDate(for record: SupportReminderRecord) -> Date? {
        guard let firstLaunch = record.firstLaunch else { return nil }
        var due = firstLaunch.addingTimeInterval(interval)
        if let dismissed = record.lastDismissed {
            due = max(due, dismissed.addingTimeInterval(interval))
        }
        if let payment = record.lastPayment {
            due = max(due, payment.addingTimeInterval(quietAfterPayment))
        }
        return due
    }

    /// Ob das Banner jetzt erscheint.
    public static func isDue(at now: Date, record: SupportReminderRecord, subscriptionActive: Bool) -> Bool {
        guard !subscriptionActive, let due = dueDate(for: record) else { return false }
        return now >= due
    }
}
