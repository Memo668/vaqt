import DesignSystem
import PrayerCore
import StoreKit
import SwiftUI

/// Einstellungen › Unterstützen (`PAGES.support`, Spec § 15.1): wofür die Unterstützung gedacht ist, darunter einmalig
/// in festen Stufen und monatlich als Abo, „Käufe wiederherstellen“ und „App weiterempfehlen“.
///
/// Gekauft wird über `@Environment(\.purchase)`; das Kauf-Fenster zeichnet iOS, die Seite zeigt solange nur den
/// Drehkreis. Nach dem Kauf steht der Dank über den Beträgen, und man kann erneut geben. Ohne Beträge (kein Netz,
/// Käufe gesperrt) steht dort eine Karte. Verwalten öffnet die Abo-Verwaltung von iOS.
struct SupportPage: View {
    @Environment(SettingsModel.self) private var model
    @Environment(SupportStore.self) private var store
    @Environment(\.purchase) private var purchase
    @State private var managesSubscription = false

    var body: some View {
        ScrollViewReader { proxy in
            SettingsList {
                // Der Kopf hat seinen Abstand selbst (`.sup-hero`: 22 pt unten); die Liste legt keinen dazu.
                Section {
                    SupportHero(
                        title: L10n.ob4Title, message: L10n.supportLead(app: L10n.appName),
                        badge: store.isSupporter ? L10n.supBadge : nil
                    )
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                }
                .listSectionSpacing(0)
                whatSection
                noteSection
                if store.phase.showsAmounts {
                    onceSection
                    if store.monthlyPrice != nil || store.isSupporter {
                        monthlySection
                        Section {
                            ListLinkRow(L10n.tipRestore) {
                                Task { await store.restore() }
                            }
                            .listRowMetrics()
                        }
                    }
                } else {
                    availabilitySection
                }
                shareSection
                SupportMoreSection()
                Section {
                    Text(L10n.supportFoot)
                        .textStyle(.footnote, lineHeight: ListRowMetrics.footerLineHeight)
                        .foregroundStyle(Palette.textSecondary)
                        .frame(maxWidth: .infinity, alignment: .leading)
                        .listRowInsets(ListRowMetrics.footerInsets)
                        .listRowBackground(Color.clear)
                        .id(SupportScrollTarget.bottom)
                }
            }
            .task {
                await store.load()
                await store.refreshSubscription()
                // Nur mit den Debug-Argumenten (`S.scrollPos` im Prototyp): erst, wenn die Liste nach dem Laden steht.
                if let target = store.pendingScroll {
                    store.didScroll()
                    try? await Task.sleep(for: .milliseconds(600))
                    proxy.scrollTo(target, anchor: target == .bottom ? .bottom : .top)
                }
            }
        }
        .manageSubscriptionsSheet(isPresented: $managesSubscription)
        .onChange(of: store.phase) { _, phase in
            announce(phase)
        }
        .onDisappear(perform: store.pageDidDisappear)
    }

    // MARK: - Gruppen

    private var whatSection: some View {
        Section {
            IconRowLabel(L10n.supAcc, detail: L10n.supAccSub, systemImage: "shield")
                .listRowMetrics()
            IconRowLabel(L10n.supCare, detail: L10n.supCareSub, systemImage: "gearshape")
                .listRowMetrics()
            IconRowLabel(L10n.supContent, detail: L10n.supContentSub, systemImage: "book")
                .listRowMetrics()
        } header: {
            ListSectionHeader(L10n.supportWhat)
        }
    }

    /// Dank, „Wartet auf Bestätigung“ oder „Nicht abgeschlossen“ über den Beträgen (`note` in `support()`).
    @ViewBuilder
    private var noteSection: some View {
        if let card = noteCard {
            Section {
                card
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
                    .id(SupportScrollTarget.note)
            }
            .listSectionSpacing(SupportMetrics.noteBottom)
        }
    }

    private var noteCard: SupportNoteCard? {
        switch store.phase {
        case .thanks(.once):
            SupportNoteCard(.thanks, title: L10n.tipThanksTitle, message: L10n.tipThanksBody(app: L10n.appName))
        case .thanks(.monthly):
            // „Goldenes App-Icon verwenden“, bis es an ist (Spec § 15.1).
            SupportNoteCard(
                .thanks, title: L10n.tipThanksTitle, message: L10n.tipSubThanksBody,
                actionTitle: offersGoldIcon ? L10n.tipUseGold : nil, action: useGoldIcon
            )
        case .pending:
            SupportNoteCard(.clock, title: L10n.tipPendingTitle, message: L10n.tipPendingBody)
        case .failed:
            SupportNoteCard(.info, title: L10n.tipFailedTitle, message: L10n.tipFailedBody)
        default:
            nil
        }
    }

    /// Statt der beiden Gruppen: „Gerade nicht verfügbar“ mit „Erneut versuchen“ oder „Käufe sind gesperrt“.
    private var availabilitySection: some View {
        Section {
            Group {
                if store.phase == .disabled {
                    SupportNoteCard(.info, title: L10n.tipDisabledTitle, message: L10n.tipDisabledBody)
                } else {
                    SupportNoteCard(
                        .wifiSlash, title: L10n.tipUnavailTitle, message: L10n.tipUnavailBody, actionTitle: L10n.tipRetry
                    ) {
                        Task { await store.load() }
                    }
                }
            }
            .listRowInsets(EdgeInsets())
            .listRowBackground(Color.clear)
            .id(SupportScrollTarget.note)
        }
        .listSectionSpacing(SupportMetrics.noteBottom)
    }

    /// „Einmalig unterstützen“: Minus und Plus blättern durch die Stufen, der Preis-Knopf kauft die gewählte.
    private var onceSection: some View {
        let ladder = store.ladder
        let price = ladder.current?.displayPrice ?? ""
        return Section {
            SupportOnceRow(
                title: L10n.tipOnce, detail: ladder.cheapest.map { L10n.tipOnceSub(min: $0.displayPrice) },
                price: price, reservedPrices: ladder.tiers.map(\.displayPrice),
                amountLabel: L10n.tipAmount, decreaseLabel: L10n.tipLess, increaseLabel: L10n.tipMore,
                buyLabel: L10n.tipGive(price: price),
                canDecrease: ladder.canDecrease, canIncrease: ladder.canIncrease, phase: buttonPhase(for: .once),
                onDecrease: { store.step(by: -1) }, onIncrease: { store.step(by: 1) },
                onBuy: { buy(.once) }
            )
            .disabled(store.phase.blocksButtons)
            .listRowMetrics()
            .id(SupportScrollTarget.once)
        } header: {
            ListSectionHeader(L10n.tipHeader)
        } footer: {
            ListSectionFooter(L10n.tipFooter)
        }
    }

    /// „Monatlich unterstützen“ mit den Angaben, die Apple vor dem Abschluss verlangt (Spec § 15.1); läuft das Abo,
    /// „Verwalten“ statt des Preises.
    private var monthlySection: some View {
        Section {
            Group {
                if store.isSupporter {
                    HStack(spacing: ListRowMetrics.gap) {
                        RowTitle(L10n.tipSubActive(app: L10n.appName), detail: subscriptionDetail)
                            .accessibilityElement(children: .combine)
                        Button {
                            managesSubscription = true
                        } label: {
                            Text(L10n.tipManage)
                                .font(TypeScale.body.font())
                                .lineLimit(1)
                                .padding(.horizontal, SupportPageMetrics.textButtonPaddingX)
                                .frame(minHeight: Layout.minTapTarget)
                                .contentShape(.rect)
                        }
                        .buttonStyle(.plain)
                        .foregroundStyle(Palette.accent)
                        .fixedSize()
                        // `.tip-row .text-btn { margin-inline-end: -12px }`
                        .padding(.trailing, -SupportPageMetrics.textButtonPaddingX)
                    }
                } else {
                    HStack(spacing: ListRowMetrics.gap) {
                        RowTitle(L10n.tipMonthly, detail: L10n.tipMonthSub)
                            .accessibilityElement(children: .combine)
                        SupportPriceButton(
                            L10n.tipPerMonth(price: store.monthlyPrice ?? ""), phase: buttonPhase(for: .monthly)
                        ) {
                            buy(.monthly)
                        }
                        .disabled(store.phase.blocksButtons)
                        .accessibilityHint(L10n.tipMonthly + ", " + L10n.tipMonthSub)
                    }
                }
            }
            .listRowMetrics()
        } header: {
            ListSectionHeader(L10n.tipMonthHeader)
        } footer: {
            SupportLinksFooter(L10n.tipMonthFooter, links: [
                (L10n.tipTerms, AppInfo.termsOfUseURL),
                (L10n.privacy, AppInfo.privacyPolicyURL),
            ])
        }
    }

    /// „App weiterempfehlen“ mit dem Teilen-Blatt; ohne Adresse im App Store gibt es die Zeile nicht.
    @ViewBuilder
    private var shareSection: some View {
        if let url = model.appStoreURL {
            Section {
                // Während der Beta die Einladung zu TestFlight (project.yml, APP_STORE_URL).
                ShareLink(item: url) {
                    ListLinkLabel(L10n.supportShare, systemImage: "square.and.arrow.up")
                }
                .buttonStyle(.plain)
                .listRowMetrics()
            } footer: {
                ListSectionFooter(L10n.tipShareFoot(app: L10n.appName))
            }
        }
    }

    // MARK: - Handeln

    private func buy(_ kind: SupportKind) {
        Task { await store.buy(kind, using: purchase) }
    }

    /// Der Knopf zeigt den Drehkreis nur bei dem Kauf, der läuft; beim Laden sind beide grau.
    private func buttonPhase(for kind: SupportKind) -> SupportPriceButton.Phase {
        switch store.phase {
        case .loading: .loading
        case .buying(let running) where running == kind: .buying
        default: .ready
        }
    }

    /// „Verlängert sich am 10. Dezember“ oder „Endet am 10. Dezember“, mit dem Preis.
    private var subscriptionDetail: String {
        let price = store.monthlyPrice ?? ""
        switch store.subscription {
        case .renewing(let date): return L10n.tipSubActiveSub(price: price, date: Self.dayMonth(date))
        case .ending(let date): return L10n.tipSubEndsSub(price: price, date: Self.dayMonth(date))
        case .none: return L10n.tipMonthSub
        }
    }

    /// Tag und Monat in der Sprache der App (`{day: 'numeric', month: 'long'}` im Prototyp).
    static func dayMonth(_ date: Date) -> String {
        date.formatted(.dateTime.day().month(.wide).locale(L10n.locale))
    }

    private var offersGoldIcon: Bool {
        model.offersAppIconSwitch && !model.settings.style.supporterIcon
    }

    private func useGoldIcon() {
        model.setSupporterIcon(true)
        Task { await model.applyAppIcon() }
    }

    /// VoiceOver liest Dank und Hinweise vor, sobald sie erscheinen (`role="status"`).
    private func announce(_ phase: SupportPhase) {
        let text: String? = switch phase {
        case .thanks: L10n.tipThanksTitle
        case .pending: L10n.tipPendingTitle
        case .failed: L10n.tipFailedTitle
        case .unavailable: L10n.tipUnavailTitle
        case .disabled: L10n.tipDisabledTitle
        default: nil
        }
        if let text {
            AccessibilityNotification.Announcement(text).post()
        }
    }
}

/// Maße der Seite (`.tip-row .text-btn`).
enum SupportPageMetrics {
    /// `.text-btn { padding: 0 12px }`.
    static let textButtonPaddingX: CGFloat = 12
}
