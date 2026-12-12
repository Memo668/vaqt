import DesignSystem
import PrayerCore
import SwiftUI
import UIKit

/// Eine Seite der Einstellungen im Stapel eines Tabs – `settingsPage()` im Prototyp: Leiste mit Titel
/// und Zurück-Knopf des Systems, darunter die Gruppen. Die Startseite hat den großen Titel.
struct SettingsDestination: View {
    let route: SettingsRoute
    /// Die Unterstützung (Phase 24); `nil` in Vaqt 1.0 (Phase 26, Spec § 15.6).
    @Environment(SupportStore.self) private var support: SupportStore?

    var body: some View {
        page
            // Innen auf dem iPhone Duo als mittige 600-pt-Spalte (Design Spec § 8).
            .centeredColumn()
            .navigationTitle(route.title)
            .navigationBarTitleDisplayMode(route == .settings ? .large : .inline)
    }

    @ViewBuilder
    private var page: some View {
        switch route {
        case .settings: SettingsPage()
        case .method: MethodPage()
        case .asr: AsrPage()
        case .madhab: MadhabPage()
        case .highLatitude: HighLatitudePage()
        case .adjustments: AdjustmentsPage()
        case .perPrayer: PerPrayerPage()
        case .reminder: LeadTimePage(kind: .reminder)
        case .liveActivity: LeadTimePage(kind: .liveActivity)
        case .alarm: AlarmPage()
        case .sound: SoundPage()
        case .appearance: AppearancePage()
        case .style: StylePage()
        case .language: LanguagePage()
        case .privacy: PrivacyPage()
        case .imprint: ImprintPage()
        case .licenses: LicensesPage()
        case .support:
            // Ohne Unterstützung führt kein Weg hierher; eine leere Seite statt eines Absturzes, falls doch.
            if support != nil {
                SupportPage()
            }
        }
    }
}

// MARK: - Startseite

/// Die Einstellungen: Standort, Darstellung, Berechnung, Mitteilungen, Unterstützen, Über (`PAGES.settings`).
/// Seit dem Nachtrag zu Phase 18 steht „Darstellung“ über „Berechnung“ (Spec § 11.4). „Unterstützen“ nur, wenn die App
/// die Unterstützung anbietet – in Vaqt 1.0 nicht (Phase 26, Spec § 15.6).
struct SettingsPage: View {
    @Environment(SettingsModel.self) private var model
    @Environment(FajrAlarmModel.self) private var alarm
    /// Die Unterstützung, für die Zeile „Vaqt unterstützen“ und ihr Abzeichen „Unterstützer“ (Spec § 15.3); ohne sie
    /// keine Zeile (Vaqt 1.0, Spec § 15.6).
    @Environment(SupportStore.self) private var support: SupportStore?
    @Environment(\.openURL) private var openURL
    @Environment(\.scenePhase) private var scenePhase

    var body: some View {
        List {
            locationSection
            appearanceSection
            calculationSection
            notificationSection
            if support != nil {
                supportSection
            }
            aboutSection
        }
        .groupedListMetrics()
        .contentMargins(.top, SettingsMetrics.largeTitleGap, for: .scrollContent)
        .task(id: scenePhase) {
            if scenePhase == .active {
                await model.refreshNotificationAuthorization()
                await alarm.refreshAuthorization()
            }
        }
    }

    private var locationSection: some View {
        Section {
            ListSwitchRow(L10n.useLocation, isOn: Binding(
                get: { model.usesCurrentLocation },
                set: { isOn in Task { await model.setUsesCurrentLocation(isOn) } }
            ))
            .disabled(model.isLocationDenied)
            .listRowMetrics()
            Button(action: model.openCitySheet) {
                ValueRowLabel(L10n.city, value: model.cityValue, showsChevron: true)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            .listRowMetrics()
            if model.isLocationDenied {
                ListLinkRow(L10n.openIosSettings, systemImage: "arrow.up.right") {
                    if let url = URL(string: UIApplication.openSettingsURLString) {
                        openURL(url)
                    }
                }
                .listRowMetrics()
            }
        } header: {
            ListSectionHeader(L10n.secLocation)
        } footer: {
            ListSectionFooter(model.locationFooter)
        }
    }

    private var calculationSection: some View {
        Section {
            NavigationLink(value: SettingsRoute.method) {
                ValueRowLabel(L10n.method, detail: model.methodDetail, value: model.methodValue)
            }
            .listRowMetrics()
            NavigationLink(value: SettingsRoute.asr) {
                ValueRowLabel(L10n.asr, value: model.asrValue)
            }
            .listRowMetrics()
            // Spec § 11.6: die Rechtsschule für die Verbotszeiten, unter Asr.
            NavigationLink(value: SettingsRoute.madhab) {
                ValueRowLabel(L10n.madhab, value: model.madhabValue)
            }
            .listRowMetrics()
            NavigationLink(value: SettingsRoute.highLatitude) {
                ValueRowLabel(L10n.highLat, value: model.highLatitudeValue)
            }
            .listRowMetrics()
            NavigationLink(value: SettingsRoute.adjustments) {
                ValueRowLabel(L10n.adjustments, value: model.adjustmentsValue)
            }
            .listRowMetrics()
        } header: {
            ListSectionHeader(L10n.secCalc)
        } footer: {
            ListSectionFooter(L10n.calcFooter)
        }
    }

    private var notificationSection: some View {
        Section {
            NavigationLink(value: SettingsRoute.perPrayer) {
                ValueRowLabel(L10n.perPrayer, value: model.perPrayerValue)
            }
            .listRowMetrics()
            NavigationLink(value: SettingsRoute.reminder) {
                ValueRowLabel(L10n.reminder, value: model.reminderValue)
            }
            .listRowMetrics()
            NavigationLink(value: SettingsRoute.liveActivity) {
                ValueRowLabel(L10n.liveAct, value: model.liveActivityValue)
            }
            .listRowMetrics()
            NavigationLink(value: SettingsRoute.alarm) {
                ValueRowLabel(L10n.alarmRow, value: alarm.rowValue)
            }
            .listRowMetrics()
            NavigationLink(value: SettingsRoute.sound) {
                ValueRowLabel(L10n.sound, value: model.soundValue)
            }
            .listRowMetrics()
            ListLinkRow(L10n.previewAdhan, systemImage: "waveform", action: model.openAdhan)
                .listRowMetrics()
        } header: {
            ListSectionHeader(L10n.secNotif)
        } footer: {
            if let footer = model.notificationsFooter {
                ListSectionFooter(footer)
            }
        }
    }

    private var appearanceSection: some View {
        Section {
            NavigationLink(value: SettingsRoute.appearance) {
                ValueRowLabel(L10n.appearance, value: model.appearanceValue)
            }
            .listRowMetrics()
            // Spec § 11.7: Grundfarbe und Aussehen der Live-Aktivität; der Wert ist der Name der Grundfarbe.
            NavigationLink(value: SettingsRoute.style) {
                ValueRowLabel(L10n.style, value: model.styleValue)
            }
            .listRowMetrics()
            NavigationLink(value: SettingsRoute.language) {
                ValueRowLabel(L10n.language, value: model.languageValue)
            }
            .listRowMetrics()
            ListSwitchRow(L10n.showKerahat, isOn: Binding(get: { model.showsKerahat }, set: model.setShowsKerahat))
                .listRowMetrics()
        } header: {
            ListSectionHeader(L10n.secAppearance)
        } footer: {
            ListSectionFooter(model.kerahatFooter)
        }
    }

    /// „Vaqt unterstützen“ mit rotem Herz, auch nach dem Onboarding (Spec § 9.9); solange das Abo läuft, mit dem
    /// Abzeichen „Unterstützer“ (Spec § 15.3).
    private var supportSection: some View {
        Section {
            NavigationLink(value: SettingsRoute.support) {
                IconRowLabel(
                    L10n.supportRow(app: L10n.appName), detail: L10n.supportRowSub,
                    systemImage: "heart", tint: Palette.red,
                    badge: support?.isSupporter == true ? L10n.supBadge : nil
                )
            }
            .listRowMetrics()
        }
    }

    private var aboutSection: some View {
        Section {
            // Spec § 17 (Phase 26): die Website, dann Instagram – nur Links, kein Hinweis auf Unterstützen oder Bezahlen
            // (App Review 3.1.1). Die Zeile „Quellcode“ ist seit dem 12.12.2026 entfallen.
            if let url = model.websiteURL {
                ExternalLinkRow(L10n.website, detail: SettingsModel.websiteDetail(for: url), destination: url)
                    .listRowMetrics()
            }
            if let url = model.instagramURL {
                ExternalLinkRow(L10n.instagram, detail: SettingsModel.instagramDetail(for: url), destination: url)
                    .listRowMetrics()
            }
            NavigationLink(value: SettingsRoute.privacy) {
                ValueRowLabel(L10n.privacy, value: L10n.privacyValue)
            }
            .listRowMetrics()
            // Spec § 16: das Impressum nach § 5 DDG – von jedem Tab zwei Schritte, der Einstellungskreis und diese Zeile.
            NavigationLink(value: SettingsRoute.imprint) {
                ValueRowLabel(L10n.imprint, value: nil)
            }
            .listRowMetrics()
            // Spec § 9.7: Lizenzen der Schriften Amiri und Amiri Quran (OFL) und von Adhan Swift (MIT).
            NavigationLink(value: SettingsRoute.licenses) {
                ValueRowLabel(L10n.licenses, value: nil)
            }
            .listRowMetrics()
            ValueRowLabel(L10n.version, value: model.version)
                .listRowMetrics()
        } header: {
            ListSectionHeader(L10n.secAbout)
        } footer: {
            VStack(spacing: 0) {
                ListSectionFooter(L10n.disclaimer)
                Tagline(L10n.tagline)
                    .padding(.top, TaglineMetrics.top)
                    .padding(.bottom, PageMetrics.contentBottom)
            }
            .listRowInsets(ListRowMetrics.footerInsets)
        }
    }
}

// MARK: - Berechnung

/// Einstellungen › Berechnungsmethode: durchsuchbar, oben die Automatik des Landes (`PAGES.method`).
struct MethodPage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        @Bindable var model = model
        List {
            if model.showsRecommended {
                Section {
                    CheckRow(
                        model.automaticTitle, detail: model.automaticDetail,
                        isSelected: model.settings.calculation.method == nil
                    ) {
                        model.selectMethod(nil)
                    }
                    .listRowMetrics()
                } header: {
                    ListSectionHeader(L10n.recommended)
                }
            }
            Section {
                ForEach(model.filteredMethods, id: \.self) { method in
                    CheckRow(
                        method.name, detail: model.methodSubtitle(method),
                        isSelected: model.settings.calculation.method == method
                    ) {
                        model.selectMethod(method)
                    }
                    .listRowMetrics()
                }
                if model.filteredMethods.isEmpty {
                    Text(L10n.noResults)
                        .textStyle(.body, lineHeight: ListRowMetrics.lineHeight)
                        .foregroundStyle(Palette.textSecondary)
                        .listRowMetrics()
                }
            } header: {
                ListSectionHeader(L10n.allMethods)
            }
        }
        .groupedListMetrics()
        .contentMargins(.top, SettingsMetrics.searchGap, for: .scrollContent)
        .searchable(text: $model.methodQuery, placement: .navigationBarDrawer(displayMode: .always), prompt: L10n.search)
        .autocorrectionDisabled()
        .onDisappear {
            model.methodQuery = ""
        }
    }
}

/// Einstellungen › Asr (`PAGES.asr`).
struct AsrPage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(AsrRule.allCases, id: \.self) { rule in
                    CheckRow(rule.localizedName, detail: rule.localizedDetail, isSelected: model.settings.calculation.asr == rule) {
                        model.setAsr(rule)
                    }
                    .listRowMetrics()
                }
            }
        }
    }
}

/// Einstellungen › Rechtsschule (`PAGES.madhab`, Spec § 11.6): die vier Schulen, je mit der Zeile, welche
/// Verbotszeiten gelten. Die Fußzeile sagt, dass die Asr-Zeit getrennt eingestellt wird.
struct MadhabPage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(Madhab.allCases, id: \.self) { madhab in
                    CheckRow(madhab.localizedName, detail: madhab.localizedDetail, isSelected: model.settings.calculation.madhab == madhab) {
                        model.setMadhab(madhab)
                    }
                    .listRowMetrics()
                }
            } footer: {
                ListSectionFooter(L10n.madhabFooter(asr: L10n.asr))
            }
        }
    }
}

/// Einstellungen › Hohe Breitengrade (`PAGES.hl`); bei Moonsighting mit dem Hinweis, dass die Regel nicht
/// wirkt. Mit „Manuelle Winkel“ darunter die Gruppe „Dämmerungswinkel“ mit je einem Stepper für Fadschr
/// und Ischa, 10 bis 20° (Spec § 9.12).
struct HighLatitudePage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(HighLatitudeRule.allCases, id: \.self) { rule in
                    CheckRow(
                        rule.localizedName, detail: rule.localizedDetail,
                        isSelected: model.settings.calculation.highLatitudeRule == rule
                    ) {
                        model.setHighLatitudeRule(rule)
                    }
                    .listRowMetrics()
                }
            } footer: {
                ListSectionFooter(model.highLatitudeFooter)
            }
            if model.settings.calculation.highLatitudeRule == .manual {
                Section {
                    ForEach([Prayer.fajr, .isha], id: \.self) { prayer in
                        StepperRow(
                            prayer.localizedName, value: model.manualAngleText(of: prayer),
                            canDecrement: model.canStepManualAngle(of: prayer, by: -1),
                            canIncrement: model.canStepManualAngle(of: prayer, by: 1),
                            onDecrement: { model.stepManualAngle(of: prayer, by: -1) },
                            onIncrement: { model.stepManualAngle(of: prayer, by: 1) }
                        )
                        .listRowMetrics()
                    }
                } header: {
                    ListSectionHeader(L10n.hlDegHeader)
                } footer: {
                    ListSectionFooter(L10n.hlManualFooter)
                }
            }
        }
    }
}

/// Einstellungen › Minutenkorrektur: je Ereignis ±30 Minuten, „Zurücksetzen“, sobald eine geändert ist
/// (`PAGES.adjust`).
struct AdjustmentsPage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(Prayer.allCases, id: \.self) { prayer in
                    let minutes = model.adjustment(of: prayer)
                    AdjustmentRow(
                        prayer.localizedName, time: model.todayTime(of: prayer), value: model.adjustmentText(of: prayer),
                        canDecrement: minutes > MinuteAdjustments.range.lowerBound,
                        canIncrement: minutes < MinuteAdjustments.range.upperBound,
                        decrementLabel: L10n.adjMinus(p: prayer.localizedName),
                        incrementLabel: L10n.adjPlus(p: prayer.localizedName),
                        onDecrement: { model.stepAdjustment(of: prayer, by: -1) },
                        onIncrement: { model.stepAdjustment(of: prayer, by: 1) }
                    )
                    .listRowMetrics()
                }
            } footer: {
                ListSectionFooter(L10n.adjFooter)
            }
            if model.hasAdjustments {
                Section {
                    ListLinkRow(L10n.adjReset, role: .destructive, action: model.resetAdjustments)
                        .listRowMetrics()
                }
            }
        }
        .task {
            model.prepareTimes()
        }
    }
}

// MARK: - Mitteilungen

/// Einstellungen › Pro Gebet: je Ereignis Ton, Lautlos oder Aus – dieselbe Wahl wie die Glocke der
/// Gebetskarte (`PAGES.perPrayer`).
struct PerPrayerPage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(Prayer.allCases, id: \.self) { prayer in
                    PrayerNotificationRow(prayer: prayer, state: model.bell(for: prayer)) { state in
                        model.setBell(state, for: prayer)
                    }
                    .listRowMetrics()
                }
            } footer: {
                ListSectionFooter(L10n.perPrayerFooter)
            }
        }
    }
}

/// Einstellungen › Vorab-Erinnerung (`PAGES.reminder`) und › Live-Aktivität (`PAGES.live`): eine Wahl
/// unter festen Minuten, 0 heißt aus.
struct LeadTimePage: View {
    enum Kind {
        case reminder
        case liveActivity
    }

    let kind: Kind
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(choices, id: \.self) { minutes in
                    CheckRow(SettingsModel.leadText(minutes), isSelected: selection == minutes) {
                        select(minutes)
                    }
                    .listRowMetrics()
                }
            } footer: {
                if kind == .liveActivity {
                    ListSectionFooter(L10n.liveActFooter)
                }
            }
        }
    }

    private var choices: [Int] {
        kind == .reminder ? NotificationPreferences.reminderChoices : NotificationPreferences.liveActivityChoices
    }

    private var selection: Int {
        kind == .reminder ? model.settings.notifications.reminderMinutes : model.settings.notifications.liveActivityMinutes
    }

    private func select(_ minutes: Int) {
        if kind == .reminder {
            model.setReminder(minutes)
        } else {
            model.setLiveActivity(minutes)
        }
    }
}

/// Einstellungen › Klang, darunter „Adhan anhören“ (`PAGES.sound`). Nur der Standardton von iOS, keine Liste
/// von Tönen: Bei „Systemton“ sagt die Fußzeile, wo man ihn in iOS wählt (Spec § 11.3).
struct SoundPage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(NotificationSound.allCases, id: \.self) { sound in
                    CheckRow(sound.localizedName, isSelected: model.settings.notifications.sound == sound) {
                        model.setSound(sound)
                    }
                    .listRowMetrics()
                }
            } footer: {
                ListSectionFooter(Self.footer(for: model.settings.notifications.sound))
            }
            Section {
                ListLinkRow(L10n.previewAdhan, systemImage: "waveform", action: model.openAdhan)
                    .listRowMetrics()
            }
        }
    }

    /// Fußzeile der Wahl: bei „Systemton“ mit dem Satz, wo man den Ton in iOS wählt (`soundSystemFooter`).
    static func footer(for sound: NotificationSound) -> String {
        sound == .system ? L10n.soundFooter + " " + L10n.soundSystemFooter : L10n.soundFooter
    }
}

// MARK: - Darstellung

/// Einstellungen › Erscheinungsbild: System, Hell, Dunkel (`PAGES.appearance`).
struct AppearancePage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(Appearance.allCases, id: \.self) { appearance in
                    CheckRow(appearance.title, isSelected: model.settings.appearance == appearance) {
                        model.setAppearance(appearance)
                    }
                    .listRowMetrics()
                }
            }
        }
    }
}

/// Einstellungen › Stil (`PAGES.style`, Spec § 11.7): oben die Vorschau der Live-Aktivität, darunter die
/// Grundfarben (zugeklappt die Standardreihe, aufgeklappt 4 × 6), seit Phase 20 der Schalter „App-Icon in der
/// Grundfarbe“, die drei Stile der Live-Aktivität mit dem Schalter „Invertiert“ und, sobald etwas vom Standard
/// abweicht, „Standard wiederherstellen“.
struct StylePage: View {
    @Environment(SettingsModel.self) private var model
    /// Die Unterstützung: Mit laufendem Abo gibt es den Schalter „Goldenes App-Icon“ (Spec § 15.3).
    @Environment(SupportStore.self) private var support: SupportStore?
    @Environment(\.accessibilityReduceMotion) private var reduceMotion
    /// Aufgeklappt oder nicht (`S.palOpen`). Beim Öffnen der Seite aufgeklappt, wenn eine weitere Farbe gewählt ist;
    /// danach wechselt es nur über den Pfeil – sonst klappte das Raster unter dem Finger zu.
    @State private var isPaletteOpen: Bool?

    var body: some View {
        let style = model.settings.style
        let isOpen = isPaletteOpen ?? !style.accent.isInStandardRow
        SettingsList {
            if let content = model.stylePreview(at: model.today.clock.now) {
                Section {
                    LiveActivityPreview(content: content)
                        .listRowInsets(EdgeInsets())
                        .listRowBackground(Color.clear)
                }
                .listSectionSpacing(StyleMetrics.previewBottom)
            }
            Section {
                VStack(spacing: 0) {
                    AccentColorGrid(
                        colors: isOpen ? AccentColorID.allCases : AccentColorID.standardRow,
                        selection: style.accent, onSelect: model.setAccent
                    )
                    AccentMoreButton(isExpanded: isOpen, hiddenSelection: style.accent.isInStandardRow ? nil : style.accent) {
                        withAnimation(reduceMotion ? nil : .spring(duration: 0.3)) {
                            isPaletteOpen = !isOpen
                        }
                    }
                }
                .listRowInsets(EdgeInsets())
            } header: {
                ListSectionHeader(L10n.styleColor)
            } footer: {
                ListSectionFooter(L10n.styleColorFooter)
            }
            // Seit Phase 24 (Spec § 15.3): für Unterstützer mit Abo das goldene Icon, eigene Gruppe über der des Icons.
            let showsGoldIcon = model.offersAppIconSwitch && support?.isSupporter == true
            if showsGoldIcon {
                Section {
                    ListSwitchRow(L10n.styleGoldIcon, isOn: Binding(
                        get: { model.settings.style.supporterIcon }, set: model.setSupporterIcon
                    ))
                    .listRowMetrics()
                } footer: {
                    ListSectionFooter(L10n.styleGoldIconFooter)
                }
            }
            // Seit Phase 20 (Spec § 13.2): eigene Gruppe unter der Grundfarbe; ohne alternative Icons gibt es sie nicht.
            // Solange das goldene Icon an ist, gilt die Grundfarbe nicht für das Icon.
            if model.offersAppIconSwitch {
                Section {
                    ListSwitchRow(L10n.styleIconTint, isOn: Binding(
                        get: { model.settings.style.tintsAppIcon }, set: model.setTintsAppIcon
                    ))
                    .disabled(showsGoldIcon && style.supporterIcon)
                    .listRowMetrics()
                } footer: {
                    ListSectionFooter(L10n.styleIconFooter)
                }
            }
            Section {
                HStack(alignment: .top, spacing: StyleMetrics.tilesGap) {
                    ForEach(LiveActivityStyle.allCases, id: \.self) { kind in
                        LiveActivityStyleTile(
                            style: kind, accent: style.accent, isInverted: style.isInverted,
                            isSelected: style.liveActivity == kind
                        ) {
                            model.setLiveActivityStyle(kind)
                        }
                    }
                }
                .padding(StyleMetrics.tilesPadding)
                .listRowInsets(EdgeInsets())
                .accessibilityElement(children: .contain)
                .accessibilityLabel(L10n.liveAct)
                ListSwitchRow(L10n.laInvert, detail: L10n.laInvertSub, isOn: Binding(
                    get: { model.settings.style.isInverted }, set: model.setInverted
                ))
                .listRowMetrics()
            } header: {
                ListSectionHeader(L10n.liveAct)
            } footer: {
                ListSectionFooter(L10n.styleLiveFooter)
            }
            if !style.isStandard {
                Section {
                    ListLinkRow(L10n.styleReset, action: model.resetStyle)
                        .listRowMetrics()
                }
            }
        }
        .onAppear {
            model.isStylePageShown = true
            if isPaletteOpen == nil {
                isPaletteOpen = !model.settings.style.accent.isInStandardRow
            }
        }
        // Das App-Icon wechselt beim Verlassen der Seite, nicht bei jedem Antippen einer Farbe: iOS zeigt bei jedem
        // Wechsel einen Hinweis (Spec § 13.2).
        .onDisappear {
            model.isStylePageShown = false
            Task { await model.applyAppIcon() }
        }
    }
}

/// Einstellungen › Sprache: die 16 Sprachen in der Reihenfolge von `LANG_NAMES` (`PAGES.language`). Die Wahl wirkt
/// sofort, auch auf die Leserichtung.
struct LanguagePage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            Section {
                ForEach(AppLanguage.allCases, id: \.self) { language in
                    CheckRow(language.name, isSelected: model.language == language) {
                        model.setLanguage(language)
                    }
                    .environment(\.locale, Locale(identifier: language.rawValue))
                    .listRowMetrics()
                }
            }
        }
    }
}

// MARK: - Über

/// Einstellungen › Datenschutz (`PAGES.privacy`).
struct PrivacyPage: View {
    var body: some View {
        ScrollView {
            PrivacyNote(title: L10n.privacyBody1, paragraphs: [L10n.privacyBody2, L10n.privacyBody3])
                .padding(.top, SettingsMetrics.subpageGap)
        }
        .background(Palette.backgroundGrouped)
    }
}

/// Einstellungen › Impressum (`PAGES.imprint`, Spec § 16): „Angaben gemäß § 5 DDG“ mit Name und Anschrift in einer
/// Zeile, auswählbar zum Kopieren; „Kontakt“ mit E-Mail und Telefon als Link. Auf Deutsch in jeder Sprache, nur der Titel
/// ist übersetzt; VoiceOver liest die Seite mit deutscher Stimme. Von rechts nach links spiegelt sie wie die übrigen
/// Seiten, die Zeilen der Anschrift behalten dann ihre Reihenfolge („77855 Achern“).
struct ImprintPage: View {
    @Environment(\.layoutDirection) private var layoutDirection

    var body: some View {
        SettingsList {
            Section {
                Text(Imprint.german(address))
                    .textStyle(.body, lineHeight: ListRowMetrics.lineHeight)
                    .foregroundStyle(Palette.label)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .textSelection(.enabled)
                    .listRowMetrics()
            } header: {
                ListSectionHeader(Imprint.german(Imprint.basis))
            }
            Section {
                LinkValueRow(Imprint.emailLabel, value: Imprint.email, destination: Imprint.emailURL, language: Imprint.language)
                    .listRowMetrics()
                LinkValueRow(Imprint.phoneLabel, value: Imprint.phone, destination: Imprint.phoneURL, language: Imprint.language)
                    .listRowMetrics()
            } header: {
                ListSectionHeader(Imprint.german(Imprint.contact))
            }
        }
    }

    /// Name und Anschrift, je Zeile; von rechts nach links jede Zeile für sich von links nach rechts. Von links nach rechts
    /// ohne die unsichtbaren Zeichen, damit eine kopierte Anschrift sauber bleibt.
    private var address: String {
        let lines = Imprint.addressLines
        return (layoutDirection == .rightToLeft ? lines.map(\.isolatedLeftToRight) : lines).joined(separator: "\n")
    }
}

/// Einstellungen › Lizenzen (Spec § 9.7): je fremdem Teil eine Gruppe mit seinem Namen, die Lizenz und wofür
/// die App ihn braucht; der Lizenztext klappt darunter auf, im englischen Original und auswählbar. Der
/// Prototyp hat diese Seite nicht; sie folgt den Gruppen der übrigen Unterseiten.
struct LicensesPage: View {
    var body: some View {
        SettingsList {
            ForEach(SoftwareLicense.allCases) { license in
                Section {
                    DisclosureGroup {
                        Text(englishText(license.text))
                            .font(.footnote)
                            .foregroundStyle(Palette.textSecondary)
                            .textSelection(.enabled)
                            .listRowMetrics()
                    } label: {
                        RowTitle(license.licenseName, detail: license.localizedPurpose)
                    }
                    .listRowMetrics()
                } header: {
                    ListSectionHeader(license.component)
                } footer: {
                    if license == SoftwareLicense.allCases.last {
                        ListSectionFooter(L10n.licensesFooter)
                    }
                }
            }
        }
    }

    /// Lizenztexte sind englisch: als Englisch markiert, damit VoiceOver sie mit englischer Stimme liest.
    private func englishText(_ text: String) -> AttributedString {
        var attributed = AttributedString(text)
        attributed.languageIdentifier = "en"
        return attributed
    }
}

// MARK: - Bausteine

/// Die Liste einer Unterseite: Gruppen wie im Prototyp, 10 pt unter der Leiste (`.nav-gap`).
struct SettingsList<Content: View>: View {
    @ViewBuilder let content: Content

    var body: some View {
        List {
            content
        }
        .groupedListMetrics()
        .contentMargins(.top, SettingsMetrics.subpageGap, for: .scrollContent)
    }
}

/// Maße der Seiten (`.large-title`, `.nav-gap`, `.searchbar`).
enum SettingsMetrics {
    /// Abstand zwischen großem Titel und erstem Kopf (`.large-title`: `padding-bottom: 14px`). Die Zeile
    /// des großen Titels endet in iOS 26 schon 7,6 pt über der Unterkante der Leiste; gemessen auf dem
    /// iPhone 18 Pro mit iOS 27.2.
    static let largeTitleGap: CGFloat = 14 - 7.6
    /// Abstand zwischen Leiste und erster Gruppe einer Unterseite (`.nav-gap`: 10 pt).
    static let subpageGap: CGFloat = 10
    /// Abstand zwischen Suchfeld und erstem Kopf (`.searchbar`: `margin-bottom: 18px`). Die Leiste endet
    /// 10 pt unter dem Suchfeld des Systems; gemessen auf dem iPhone 18 Pro mit iOS 27.2.
    static let searchGap: CGFloat = 18 - 10
}
