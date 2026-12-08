#if DEBUG

import DesignSystem
import Foundation
import PrayerCore

/// Debug-Startargumente, mit denen sich jeder Referenz-Screenshot nachstellen lässt (CLAUDE.md).
///
/// ```
/// -debugSkipOnboarding
/// -debugFixtureTimes            Mock-Zeiten aus dem Prototyp statt echter Berechnung
/// -debugDate 2026-11-10
/// -debugTime 14:25              Uhr läuft ab hier weiter
/// -debugCity berlin|istanbul|madrid|mecca|jakarta
/// -debugHighLatitude            Berlin, 21. Juni
/// -debugLocationDenied  -debugOffline
/// -debugTab today|qibla|guide|verses|qada|settings
///           method|asr|hl|adjust|perPrayer|reminder|live|alarm|sound|appearance|language|privacy|imprint|licenses|support|adhan|city
/// -debugOnboarding 1|2|3|4      Onboarding ab diesem Schritt, auch wenn es schon durchlaufen ist
/// -debugDayOffset 1             Zeiten-Seite zeigt einen anderen Tag, −365 bis 365 (Spec § 9.4)
/// -debugWalk dhuhr              „Gebet Schritt für Schritt“ für dieses Gebet offen, über der Anleitung (Spec § 9.6)
/// -debugWalkStep 9              Seite des Durchlaufs wie `S.walk.i`: 0 = Start, die letzte = „Gebet beendet“
/// -debugQiblaHeading 137
/// -debugQiblaAccuracy 40        Genauigkeit des Kompasses in Grad; über 25 erscheint die Kalibrierungskarte
/// -debugNotifications           echte Mitteilungen auch mit Mock-Zeiten; fragt beim Start nach der Erlaubnis
/// -debugLiveActivity            Live-Aktivität zum nächsten Gebet sofort, auch außerhalb des Vorlaufs und mit Mock-Zeiten
/// -debugAlarm before|fixed|denied   Wecker zu Fadschr an (vor Sonnenaufgang / feste Uhrzeit mit kurzem Adhan) oder abgelehnt; nur mit -debugFixtureTimes
/// -debugAlarmIn 2               ein echter Wecker in so vielen Minuten (AlarmKit), zum Test von Ton, Stummmodus und Fokus
/// -debugCatalog arc|rows|glass|cards|compass|guide|steps|verses|qada|settings|onboarding|adhan|widgets|live|carplay|all   Katalog der Bausteine statt der App, für den Abgleich
/// -debugSupport ready|amounts|low|top|buying|thanks|pending|failed|unavailable|disabled|loading|sub|sub-gold|sub-thanks|sub-ending|reminder
///                               Unterstützen mit Mock-Preisen in diesem Zustand (Spec § 15); sub = Abo läuft, sub-gold dazu das goldene Icon
/// ```
///
/// Es gibt diesen Typ nur in DEBUG-Builds. Alles, was nicht mit `-debug` beginnt, wird übergangen.
public struct LaunchOptions: Equatable, Sendable {

    /// Ziel von `-debugTab`: ein Tab, eine Seite des Tabs „Gebete“, die Einstellungen oder eine ihrer
    /// Seiten (die Kennungen aus `PAGES` im Prototyp), das Adhan-Sheet über den Einstellungen oder das
    /// Stadt-Sheet über der Zeiten-Seite.
    public enum Page: String, CaseIterable, Sendable {
        case today, qibla, guide, verses, qada, settings
        // `imprint`: Einstellungen › Impressum (`iphone/89-settings-imprint`, Spec § 16).
        case method, asr, madhab, hl, adjust, perPrayer, reminder, live, alarm, sound, appearance, style, language, privacy, imprint, licenses, support
        case adhan
        /// Das Stadt-Sheet über der Zeiten-Seite (`iphone/85`, `duo/closed-85`, `duo/open-85`).
        case city
        /// Das Blatt „Was sind Verbotszeiten?“ über der Zeiten-Seite (`iphone/27`, Spec § 10.2, § 11.6).
        case kerahat

        /// Die Seite der Einstellungen, die offen ist; `nil` für die Tabs, ihre Seiten und die Blätter über
        /// der Zeiten-Seite.
        public var settingsRoute: SettingsRoute? {
            switch self {
            case .today, .qibla, .guide, .verses, .qada, .city, .kerahat: nil
            case .adhan: .settings
            default: SettingsRoute(rawValue: rawValue)
            }
        }
    }

    public var skipOnboarding = false
    /// Schritt des Onboardings, mit dem die App startet (`-debugOnboarding`), 1 bis 5.
    public var onboardingStep: Int?
    /// `-debugMadhab`: die Rechtsschule für die Verbotszeiten (Spec § 11.6), nur mit `-debugFixtureTimes`.
    public var madhab: Madhab?
    /// `-debugSound`: der Klang der Mitteilungen (`iphone/80-settings-sound-system`), nur mit `-debugFixtureTimes`.
    public var sound: NotificationSound?
    /// `-debugAccent`: die Grundfarbe (Spec § 11.7), nur mit `-debugFixtureTimes`.
    public var accent: AccentColorID?
    /// `-debugLiveStyle`: der Stil der Live-Aktivität (`full`, `arc`, `mono`), nur mit `-debugFixtureTimes`.
    public var liveStyle: LiveActivityStyle?
    /// `-debugLiveInverted`: die Live-Aktivität invertiert, nur mit `-debugFixtureTimes`.
    public var liveInverted = false

    /// Der Stil aus `-debugAccent`, `-debugLiveStyle`, `-debugLiveInverted` und `-debugSupport sub-gold` (das goldene
    /// Icon); `nil` ohne diese Argumente.
    public var style: AppStyle? {
        let gold = support == .subGold
        guard accent != nil || liveStyle != nil || liveInverted || gold else { return nil }
        return AppStyle(
            accent: accent ?? .standard, liveActivity: liveStyle ?? .full, isInverted: liveInverted, supporterIcon: gold
        )
    }

    /// Zustand der Unterstützung für `-debugSupport` (Phase 24, Spec § 15) – die Sprungziele „Phase 24“ im Panel des
    /// Prototyps. Die Seite zeigt dann Mock-Preise in Euro; gekauft wird nichts.
    public enum SupportState: String, CaseIterable, Sendable {
        /// Die Seite von oben (`83-settings-support`).
        case ready
        /// Ganz unten: Beträge und monatlich (`-amounts`).
        case amounts
        /// Kleinster und größter Betrag (`-low`, `-top`).
        case low, top
        /// Ein Kauf läuft (`-buying`); das Kauf-Fenster von iOS fehlt dabei.
        case buying
        case thanks, pending, failed, unavailable, disabled, loading
        /// Das Abo läuft (`-sub`, `29-home-supporter`).
        case sub
        /// Das Abo läuft und das goldene Icon ist an (`72-settings-bottom-supporter`, `87-settings-style-supporter`).
        case subGold = "sub-gold"
        /// Dank nach dem Abo (`-sub-thanks`) und gekündigtes Abo (`-sub-ending`).
        case subThanks = "sub-thanks"
        case subEnding = "sub-ending"
        /// Die Erinnerung auf der Zeiten-Seite ist fällig (`28-home-support-reminder`).
        case reminder
    }

    /// `-debugSupport`: die Unterstützung in diesem Zustand, mit Mock-Preisen.
    public var support: SupportState?
    /// Tage, die die Zeiten-Seite beim Start vor (+) oder zurück (−) zeigt (`-debugDayOffset`), −365 bis 365.
    public var dayOffset = 0
    /// Gebet, dessen Durchlauf „Schritt für Schritt“ beim Start offen ist (`-debugWalk`).
    public var walkPrayer: Prayer?
    /// Seite dieses Durchlaufs (`-debugWalkStep`), 0 = Start; zu große Werte zeigen die letzte.
    public var walkStep = 0
    public var fixtureTimes = false
    public var date: CalendarDay?
    public var time: ClockTime?
    public var city: FixtureTimes.City?
    public var highLatitude = false
    public var locationDenied = false
    public var offline = false
    public var page: Page?
    /// Kompasskurs in Grad, 0 bis unter 360.
    public var qiblaHeading: Double?
    /// Genauigkeit des festen Kompasskurses in Grad, wie `CLHeading.headingAccuracy`: die größte
    /// Abweichung, negativ für einen ungültigen Kurs. Die Referenzbilder zeigen die Karte „Kompass
    /// kalibrieren“ immer, die App nur bei schlechter Genauigkeit – damit lässt sie sich nachstellen.
    public var qiblaAccuracy: Double?
    /// `-debugNotifications`: Mitteilungen über das System auch mit Mock-Zeiten, und beim Start nach der
    /// Erlaubnis fragen, falls iOS noch nie gefragt hat – zum Nachstellen von `system/92`.
    public var notifications = false
    /// `-debugLiveActivity`: genau eine Live-Aktivität, die zum nächsten Gebet, ab dem Start der App – auch
    /// außerhalb des Vorlaufs und mit Mock-Zeiten. Zum Nachstellen von `system/93`–`96`.
    public var liveActivity = false
    /// Zustand des Weckers zu Fadschr für `-debugAlarm` (`iphone/24`, `iphone/84`).
    public enum AlarmState: String, CaseIterable, Sendable {
        /// An, 45 Minuten vor Sonnenaufgang, Systemton.
        case before
        /// An, feste Uhrzeit 05:30, kurzer Adhan.
        case fixed
        /// Erlaubnis abgelehnt: Schalter aus und gesperrt.
        case denied
    }
    /// `-debugAlarm`: der Wecker in diesem Zustand, ohne Dialog des Systems und ohne echte Wecker. Nur
    /// zusammen mit `-debugFixtureTimes`, deren Einstellungen nur im Speicher liegen.
    public var alarm: AlarmState?
    /// `-debugAlarmIn`: ein echter Wecker über AlarmKit, so viele Minuten nach dem Start – zum Test von Ton,
    /// Stummmodus und Fokus am Gerät, ohne bis vor Sonnenaufgang zu warten.
    public var alarmInMinutes: Int?
    /// Abschnitt des Katalogs, den die App statt der Tabs zeigt (`-debugCatalog`). Bogen und
    /// Gebetskarten stehen dort im Zustand der übrigen Argumente.
    public var catalog: ComponentCatalog.Section?
    /// Was an den Debug-Argumenten nicht verstanden wurde. Die App gibt es beim Start aus, damit
    /// ein Tippfehler nicht unbemerkt zu einem falschen Screenshot führt.
    public var problems: [String] = []

    public init() {}

    public init(arguments: [String]) {
        var rest = arguments[...]
        while let argument = rest.popFirst() {
            guard argument.hasPrefix("-debug") else { continue }
            switch argument {
            case "-debugSkipOnboarding":
                skipOnboarding = true
            case "-debugFixtureTimes":
                fixtureTimes = true
            case "-debugHighLatitude":
                highLatitude = true
            case "-debugLocationDenied":
                locationDenied = true
            case "-debugOffline":
                offline = true
            case "-debugNotifications":
                notifications = true
            case "-debugLiveActivity":
                liveActivity = true
            case "-debugAlarm":
                let states = AlarmState.allCases.map(\.rawValue).joined(separator: ", ")
                alarm = value(of: argument, from: &rest, expected: "einer der Zustände \(states)") { AlarmState(rawValue: $0) }
            case "-debugAlarmIn":
                alarmInMinutes = value(of: argument, from: &rest, expected: "Minuten von 1 bis 120") {
                    Int($0).flatMap { (1...120).contains($0) ? $0 : nil }
                }
            case "-debugDate":
                date = value(of: argument, from: &rest, expected: "ein Datum wie 2026-11-10") { CalendarDay($0) }
            case "-debugTime":
                time = value(of: argument, from: &rest, expected: "eine Uhrzeit wie 14:25") { ClockTime($0) }
            case "-debugCity":
                let cities = FixtureTimes.cities.map(\.id).joined(separator: ", ")
                city = value(of: argument, from: &rest, expected: "eine der Städte \(cities)") { FixtureTimes.city($0) }
            case "-debugTab":
                let pages = Page.allCases.map(\.rawValue).joined(separator: ", ")
                page = value(of: argument, from: &rest, expected: "eine der Seiten \(pages)") { Page(rawValue: $0) }
            case "-debugOnboarding":
                let steps = OnboardingStep.allCases.count
                onboardingStep = value(of: argument, from: &rest, expected: "ein Schritt von 1 bis \(steps)") {
                    Int($0).flatMap { (1...steps).contains($0) ? $0 : nil }
                }
            case "-debugMadhab":
                let schools = Madhab.allCases.map(\.rawValue).joined(separator: ", ")
                madhab = value(of: argument, from: &rest, expected: "eine der Rechtsschulen \(schools)") { Madhab(rawValue: $0) }
            case "-debugAccent":
                let colors = AccentColorID.allCases.map(\.rawValue).joined(separator: ", ")
                accent = value(of: argument, from: &rest, expected: "eine der Grundfarben \(colors)") { AccentColorID(rawValue: $0) }
            case "-debugLiveStyle":
                let styles = LiveActivityStyle.allCases.map(\.rawValue).joined(separator: ", ")
                liveStyle = value(of: argument, from: &rest, expected: "einer der Stile \(styles)") { LiveActivityStyle(rawValue: $0) }
            case "-debugLiveInverted":
                liveInverted = true
            case "-debugSound":
                let sounds = NotificationSound.allCases.map(\.rawValue).joined(separator: ", ")
                sound = value(of: argument, from: &rest, expected: "einer der Klänge \(sounds)") { NotificationSound(rawValue: $0) }
            case "-debugDayOffset":
                dayOffset = value(of: argument, from: &rest, expected: "eine Zahl von Tagen von −365 bis 365") {
                    Int($0).flatMap { (-365...365).contains($0) ? $0 : nil }
                } ?? 0
            case "-debugWalk":
                walkPrayer = value(of: argument, from: &rest, expected: "eines der Gebete fajr, dhuhr, asr, maghrib, isha") {
                    Prayer(rawValue: $0).flatMap { $0 == .sunrise ? nil : $0 }
                }
            case "-debugWalkStep":
                walkStep = value(of: argument, from: &rest, expected: "eine Seite ab 0") {
                    Int($0).flatMap { $0 >= 0 ? $0 : nil }
                } ?? 0
            case "-debugQiblaHeading":
                qiblaHeading = value(of: argument, from: &rest, expected: "ein Kurs von 0 bis unter 360 Grad") {
                    Double($0).flatMap { (0..<360).contains($0) ? $0 : nil }
                }
            case "-debugQiblaAccuracy":
                qiblaAccuracy = value(of: argument, from: &rest, expected: "eine Abweichung in Grad, z. B. 40") {
                    Double($0).flatMap { $0.isFinite ? $0 : nil }
                }
            case "-debugSupport":
                let states = SupportState.allCases.map(\.rawValue).joined(separator: ", ")
                support = value(of: argument, from: &rest, expected: "einer der Zustände \(states)") { SupportState(rawValue: $0) }
            case "-debugCatalog":
                let sections = ComponentCatalog.Section.allCases.map(\.rawValue).joined(separator: ", ")
                catalog = value(of: argument, from: &rest, expected: "einer der Abschnitte \(sections)") {
                    ComponentCatalog.Section(rawValue: $0)
                }
            default:
                problems.append("\(argument) ist kein bekanntes Debug-Argument.")
            }
        }
        if highLatitude, city != nil || date != nil {
            problems.append("-debugHighLatitude legt Berlin und den 21. Juni fest; -debugCity und -debugDate werden übergangen.")
        }
        if qiblaAccuracy != nil, effectiveQiblaHeading == nil {
            problems.append("-debugQiblaAccuracy wirkt nur mit festem Kurs: zusammen mit -debugQiblaHeading oder -debugFixtureTimes.")
        }
        if walkStep != 0, walkPrayer == nil {
            problems.append("-debugWalkStep wirkt nur zusammen mit -debugWalk.")
        }
        if alarm != nil, !fixtureTimes {
            problems.append("-debugAlarm wirkt nur zusammen mit -debugFixtureTimes.")
        }
        if madhab != nil, !fixtureTimes {
            problems.append("-debugMadhab wirkt nur zusammen mit -debugFixtureTimes.")
        }
        if sound != nil, !fixtureTimes {
            problems.append("-debugSound wirkt nur zusammen mit -debugFixtureTimes.")
        }
        if style != nil, !fixtureTimes {
            problems.append("-debugAccent, -debugLiveStyle, -debugLiveInverted und -debugSupport sub-gold wirken nur zusammen mit -debugFixtureTimes.")
        }
        if onboardingStep != nil, skipOnboarding {
            problems.append("-debugOnboarding zeigt das Onboarding; -debugSkipOnboarding wird übergangen.")
        }
    }

    /// Die Unterstützung zu den Argumenten (Phase 24): mit `-debugSupport` oder `-debugFixtureTimes` Mock-Preise, ohne
    /// Zahlung und mit flüchtiger Erinnerung; sonst der App Store.
    ///
    /// Seit Phase 26 (Spec § 15.6) gilt der Schalter `SupportAvailability.isOffered` auch in DEBUG: Ist er aus, gibt es
    /// keine Unterstützung (`nil`) – so sehen Aufnahmen aus wie Vaqt 1.0. `-debugSupport` und `-debugTab support` schalten
    /// sie trotzdem ein, für die Referenzbilder von § 15.
    ///
    /// - Parameters:
    ///   - now: die Uhr der App beim Start; ein laufendes Abo verlängert sich einen Monat später, die fällige
    ///     Erinnerung zählt vom ersten Start 10 Tage zurück.
    ///   - offered: der Schalter; die Tests prüfen beide Stellungen.
    public func supportSetup(now: Date, offered: Bool = SupportAvailability.isOffered) -> SupportStore.Setup? {
        guard offered || support != nil || page == .support else { return nil }
        // Ohne Mock-Zeiten und ohne `-debugSupport` der App Store – auch mit `-debugTab support` (wie vor Phase 26).
        guard support != nil || fixtureTimes else { return .live }
        var scenario = FixtureSupportBackend.Scenario()
        var setup = SupportStore.Setup.fixture
        let renewal = FixtureSupportBackend.nextMonth(after: now)
        switch support {
        case nil, .ready: break
        case .amounts: setup.initialScroll = .bottom
        case .low: (setup.initialStep, setup.initialScroll) = (.lowest, .once)
        case .top: (setup.initialStep, setup.initialScroll) = (.highest, .once)
        case .buying: (setup.initialPhase, setup.initialScroll) = (.buying(.once), .once)
        case .thanks: (setup.initialPhase, setup.initialScroll) = (.thanks(.once), .note)
        case .pending: (setup.initialPhase, setup.initialScroll) = (.pending, .note)
        case .failed: (setup.initialPhase, setup.initialScroll) = (.failed, .note)
        case .unavailable: (scenario.hasProducts, setup.initialScroll) = (false, .note)
        case .disabled: (scenario.canMakePayments, setup.initialScroll) = (false, .note)
        case .loading: (scenario.loadsForever, setup.initialScroll) = (true, .once)
        case .sub, .subGold: scenario.subscription = .renewing(on: renewal)
        case .subThanks:
            scenario.subscription = .renewing(on: renewal)
            (setup.initialPhase, setup.initialScroll) = (.thanks(.monthly), .note)
        case .subEnding: (scenario.subscription, setup.initialScroll) = (.ending(on: renewal), .bottom)
        case .reminder: setup.reminder = .ephemeral(SupportReminderRecord(firstLaunch: now.addingTimeInterval(-SupportReminder.interval)))
        }
        setup.backend = .fixture(scenario)
        return setup
    }

    /// Der Startwert des Kompasskurses im Prototyp (`S.qibla.heading`).
    public static let prototypeQiblaHeading = 99.0

    /// Der feste Kompasskurs, der gilt; `nil` heißt, die App fragt den Kompass des Geräts.
    ///
    /// Mit `-debugFixtureTimes` gilt ohne `-debugQiblaHeading` der Startwert des Prototyps – wie bei den
    /// übrigen Startwerten von `S`. So zeigt die Qibla-Seite auch im Simulator, der keinen Kompass hat,
    /// den Zustand von `iphone/30`.
    public var effectiveQiblaHeading: Double? {
        qiblaHeading ?? (fixtureTimes ? Self.prototypeQiblaHeading : nil)
    }

    /// Die feste Kursquelle zu den Argumenten; `nil`, wenn der Kompass des Geräts gilt.
    public var fixedHeading: Heading? {
        effectiveQiblaHeading.map { Heading(degrees: $0, accuracy: qiblaAccuracy ?? 0) }
    }

    /// Die Stadt, die gilt.
    ///
    /// `-debugHighLatitude` bedeutet immer Berlin. Mit `-debugFixtureTimes` gilt ohne `-debugCity`
    /// ebenfalls Berlin – die Stadt, in der der Prototyp startet (`S.city`) und für die
    /// docs/PROMPTS.md die Argumente der Screenshots ohne `-debugCity` angibt.
    public var effectiveCity: FixtureTimes.City? {
        if highLatitude { return FixtureTimes.city("berlin") }
        return city ?? (fixtureTimes ? FixtureTimes.city("berlin") : nil)
    }

    /// Der Tag, der gilt. `-debugHighLatitude` bedeutet immer den Tag aus `BERLIN_SUMMER`.
    public var effectiveDate: CalendarDay? {
        highLatitude ? FixtureTimes.berlinSummer.day : date
    }

    /// Die Uhr zu den Argumenten.
    ///
    /// Ohne Datum und Uhrzeit ist es die Gerätezeit. Sonst beginnt die Uhr beim gewünschten Zeitpunkt
    /// und läuft weiter. Datum und Uhrzeit gelten in der Zeitzone der Stadt, ohne Stadt in der des Geräts.
    /// Fehlt das Datum, gilt heute; fehlt die Uhrzeit, gilt die aktuelle.
    public func makeClock(system: any AppClock = SystemClock(), deviceTimeZone: TimeZone = .current) -> any AppClock {
        let timeZone = effectiveCity.flatMap { TimeZone(identifier: $0.timeZoneIdentifier) } ?? deviceTimeZone
        return DebugClock.clock(day: effectiveDate, time: time, timeZone: timeZone, system: system)
    }

    /// Liest den Wert hinter einem Argument. Fehlt er oder passt er nicht, wird das als Problem notiert.
    private mutating func value<Value>(
        of argument: String,
        from rest: inout ArraySlice<String>,
        expected: String,
        parse: (String) -> Value?
    ) -> Value? {
        guard let text = rest.first, !text.hasPrefix("-debug") else {
            problems.append("\(argument) braucht einen Wert: \(expected).")
            return nil
        }
        rest.removeFirst()
        guard let value = parse(text) else {
            problems.append("\(argument) \(text) wird nicht verstanden. Erwartet wird \(expected).")
            return nil
        }
        return value
    }
}

#endif
