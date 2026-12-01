import Foundation
import PrayerCore

/// Was die Seiten der Apple Watch zu einem Zeitpunkt zeigen (Spec § 14, seit Phase 21).
///
/// Die Uhr rechnet selbst, mit PrayerCore und genau den Einstellungen, die das iPhone schickt (`WidgetState`): der
/// Zeitstrahl von gestern bis morgen am Ort, die Tagesphase, die sechs Zeilen mit den Verbotszeiten nach der
/// Rechtsschule und das Datum im Hidschra-Kalender. Gerechnet wird wie auf der Zeiten-Seite des iPhones
/// (`TodayModel.refresh()`): So stehen auf beiden Geräten dieselben Zeiten.
public struct WatchDay: Sendable {

    /// Was die Uhr ohne Zeiten zeigt.
    public enum Unavailable: Error, Hashable, Sendable {
        /// Kein Stand vom iPhone, oder er kennt noch keinen Ort: „Öffne Vaqt einmal auf dem iPhone.“
        case noState
        /// Für den Ort lassen sich heute keine Zeiten berechnen, weil die Sonne nicht auf- oder untergeht (`noTimes`).
        case noTimes(city: String)
    }

    /// Der Ort, an dem gerechnet wird – der des iPhones.
    public let place: Place
    /// Name des Ortes wie auf dem iPhone, z. B. „Berlin“.
    public let cityName: String
    /// Ob der Ort der aktuelle Standort des iPhones ist; dann steht der Pfeil vor dem Namen.
    public let isCurrentLocation: Bool
    /// Der Schalter „Kerahat-Zeiten zeigen“ des iPhones.
    public let showKerahat: Bool
    /// Die Methode, mit der gerechnet wird – die gewählte, sonst die automatische des Ortes.
    public let method: CalculationMethod
    /// Gestern, heute und morgen am Ort.
    public let timeline: PrayerTimeline
    /// Die Tagesphase zum Zeitpunkt.
    public let phase: DayPhase
    /// Die sechs Zeilen der Seite „Heute“, mit den Verbotszeiten unter Sonnenaufgang, Dhuhr und Asr.
    public let rows: [PrayerRowModel]

    /// Die Seiten zum Stand `state` um `now` (Uhr der App).
    ///
    /// - Returns: `.failure`, wenn es keinen Stand oder Ort gibt oder sich am Ort keine Zeiten berechnen lassen.
    public static func make(
        state: WidgetState?, at now: Date, source: any PrayerTimesSource
    ) -> Result<WatchDay, Unavailable> {
        guard let state, let place = state.place else { return .failure(.noState) }
        guard let timeline = source.timeline(at: now, place: place, settings: state.calculation),
              let phase = timeline.phase(at: now)
        else { return .failure(.noTimes(city: state.cityName)) }
        return .success(WatchDay(state: state, place: place, timeline: timeline, phase: phase, source: source))
    }

    private init(state: WidgetState, place: Place, timeline: PrayerTimeline, phase: DayPhase, source: any PrayerTimesSource) {
        self.place = place
        cityName = state.cityName
        isCurrentLocation = state.isCurrentLocation
        showKerahat = state.showKerahat
        method = state.calculation.method ?? source.automaticMethod(for: place)
        self.timeline = timeline
        self.phase = phase
        // Die Marken für hohe Breiten zeigt nur die Zeiten-Seite des iPhones mit ihrem Hinweis.
        rows = PrayerRowModel.rows(for: phase, showKerahat: state.showKerahat)
    }

    // MARK: - Seite „Jetzt“

    /// Das nächste Ereignis: das Gebet oder der Sonnenaufgang, auf den der Countdown zählt.
    public var next: DayPhase.Event {
        phase.next
    }

    /// „Maghrib · 16:27“ – Name und Uhrzeit des nächsten Ereignisses am Ort (`.w-arc-name`).
    public var nextLine: String {
        "\(next.prayer.localizedName) · \(L10n.time(ClockTime(next.date, in: place.timeZone)))"
    }

    /// Die Verbotszeit, die gerade läuft; `nil`, wenn keine läuft oder das iPhone sie nicht zeigt.
    public var activeKerahat: KerahatWindow? {
        showKerahat ? phase.activeKerahat : nil
    }

    /// „Verbotszeit bis 16:27“ (`kerahatNow`); `nil` ohne laufende Verbotszeit.
    public var kerahatLine: String? {
        activeKerahat.map { L10n.kerahatNow(b: L10n.time(ClockTime($0.end, in: place.timeZone))) }
    }

    /// Das Datum im Hidschra-Kalender, z. B. „30. Dschumada I 1448“ (`hijriDate()`).
    public func hijriDateText(locale: Locale = L10n.locale) -> String {
        HijriDate(timeline.today.day).formatted(locale: locale)
    }

    /// Für VoiceOver: „Verbotszeit bis 16:27, Maghrib in 2 Std. 2 Min.“ (`cwLabel()`).
    public func accessibilityLabel(remaining: TimeInterval) -> String {
        let name = next.prayer.localizedName
        let label = phase.isNextTomorrow ? L10n.nextInTomorrow(p: name) : L10n.nextIn(p: name)
        let countdown = label + " " + CountdownFormat.spoken(remaining)
        return kerahatLine.map { $0 + ", " + countdown } ?? countdown
    }

    // MARK: - Seite „Heute“

    /// „Diyanet · Einstellungen kommen vom iPhone“ (`.w-foot`).
    public var footnote: String {
        "\(method.shortName) · \(L10n.watchFromIphone)"
    }

    // MARK: - Seite „Qibla“

    /// Richtung und Entfernung zur Kaaba vom Ort aus.
    public var qibla: Qibla {
        Qibla(from: place.coordinates)
    }

    // MARK: - Takt

    /// Der nächste Zeitpunkt nach `now`, an dem sich die Seiten über den Countdown hinaus ändern: ein neues Ereignis,
    /// Beginn oder Ende einer Verbotszeit, Mitternacht am Ort (neuer Zeitstrahl). Zwischen diesen Zeitpunkten wandert nur
    /// der Knopf auf dem Bogen; den Countdown zählt das System selbst.
    public func nextChange(after now: Date) -> Date {
        var dates = [phase.next.date]
        if showKerahat {
            for window in Kerahat.windows(for: timeline.today) + Kerahat.windows(for: timeline.tomorrow) {
                dates += [window.start, window.end]
            }
        }
        dates.append(timeline.tomorrow.day.date(at: .midnight, in: place.timeZone))
        return dates.filter { $0 > now }.min() ?? now.addingTimeInterval(60)
    }
}
