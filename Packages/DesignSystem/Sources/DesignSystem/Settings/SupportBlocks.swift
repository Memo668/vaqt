import SwiftUI

// Bausteine der Seite „Unterstützen“ (Spec § 9.9 und § 15, `PAGES.support` im Prototyp): die Zeilen mit Symbol und der
// Kopf. Die Bausteine für die Käufe stehen in `SupportPurchase.swift`.

/// Zeile mit einem Symbol vor Titel und Zusatz (`.row` mit `.row-ic`): in den Einstellungen „Vaqt unterstützen“
/// mit rotem Herz, auf der Seite „Unterstützen“ die drei Zwecke in Akzent. Die Trennlinie der Liste beginnt beim
/// Titel. Hinter dem Titel kann das Abzeichen „Unterstützer“ stehen (Spec § 15.3); passt es nicht mehr in die Zeile,
/// steht es darunter.
public struct IconRowLabel: View {
    private let systemImage: String
    private let tint: Color
    private let title: String
    private let detail: String?
    private let badge: String?

    /// - Parameter badge: Text des Abzeichens hinter dem Titel, z. B. `L10n.supBadge`; ohne Angabe keins.
    public init(
        _ title: String, detail: String? = nil, systemImage: String, tint: Color = Palette.accent,
        badge: String? = nil
    ) {
        self.title = title
        self.detail = detail
        self.systemImage = systemImage
        self.tint = tint
        self.badge = badge
    }

    public var body: some View {
        HStack(spacing: ListRowMetrics.gap) {
            Image(systemName: systemImage)
                .font(.system(size: SupportMetrics.rowSymbolSize, weight: .medium))
                .foregroundStyle(tint)
                .frame(width: SupportMetrics.rowSymbolBox)
                .accessibilityHidden(true)
            Group {
                if let badge {
                    titleWithBadge(badge)
                } else {
                    RowTitle(title, detail: detail)
                }
            }
            .separatorAlignedToLeading()
        }
    }

    /// Titel und Abzeichen in einer Zeile, sonst untereinander (`.support-row .sup-badge`: hinter dem Titel, 1 pt über
    /// der Grundlinie); der Zusatz darunter.
    private func titleWithBadge(_ badge: String) -> some View {
        VStack(alignment: .leading, spacing: ListRowMetrics.detailGap) {
            ViewThatFits(in: .horizontal) {
                HStack(alignment: .firstTextBaseline, spacing: SupportMetrics.rowBadgeGap) {
                    titleText
                        .fixedSize()
                    SupporterBadge(badge)
                        .alignmentGuide(.firstTextBaseline) { $0[.firstTextBaseline] + SupportMetrics.rowBadgeRaise }
                }
                VStack(alignment: .leading, spacing: SupportMetrics.rowBadgeGap / 2) {
                    titleText
                    SupporterBadge(badge)
                }
            }
            if let detail {
                Text(hyphenating: detail)
                    .textStyle(.footnote, lineHeight: ListRowMetrics.lineHeight)
                    .foregroundStyle(Palette.textSecondary)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .accessibilityElement(children: .combine)
    }

    private var titleText: some View {
        Text(hyphenating: title)
            .textStyle(.body, lineHeight: ListRowMetrics.lineHeight)
            .foregroundStyle(Palette.label)
    }
}

/// Kopf der Seite „Unterstützen“: Herz im getönten Kreis (88 pt), „Kostenlos. Ohne Werbung.“ und der
/// Absatz dazu (`.sup-hero`). Solange das Abo läuft, steht das Abzeichen „Unterstützer“ unter dem Titel.
public struct SupportHero: View {
    private let title: String
    private let message: String
    private let badge: String?

    /// - Parameter badge: Text des Abzeichens unter dem Titel, z. B. `L10n.supBadge`; ohne Angabe keins.
    public init(title: String, message: String, badge: String? = nil) {
        self.title = title
        self.message = message
        self.badge = badge
    }

    public var body: some View {
        VStack(spacing: 0) {
            IconBadge(
                systemImage: "heart", symbolSize: IconBadgeMetrics.supportHeartSymbolSize,
                side: IconBadgeMetrics.supportSide
            )
            Text(title)
                .textStyle(.title2, weight: .bold, lineHeight: SupportMetrics.heroTitleLineHeight)
                .foregroundStyle(Palette.label)
                .padding(.top, SupportMetrics.heroTitleTop)
                .padding(.bottom, SupportMetrics.heroTitleBottom)
                .accessibilityAddTraits(.isHeader)
            if let badge {
                // `.sup-hero .sup-badge { margin: 2px 0 10px }`
                SupporterBadge(badge)
                    .padding(.top, SupportMetrics.heroBadgeTop)
                    .padding(.bottom, SupportMetrics.heroBadgeBottom)
            }
            Text(message)
                .textStyle(.subheadline, lineHeight: SupportMetrics.heroLineHeight)
                .foregroundStyle(Palette.textSecondary)
        }
        .multilineTextAlignment(.center)
        .frame(maxWidth: .infinity)
        .padding(SupportMetrics.heroPadding)
    }
}

/// Die Karte „Spenden sind bald möglich“ mit dem Knopf, der die App weiterempfiehlt (`.sup-soon`). Ohne
/// Adresse im App Store fehlt der Knopf.
public struct SupportSoonCard<Share: View>: View {
    private let title: String
    private let message: String
    private let share: Share

    public init(title: String, message: String, @ViewBuilder share: () -> Share) {
        self.title = title
        self.message = message
        self.share = share()
    }

    public var body: some View {
        Card {
            VStack(alignment: .leading, spacing: 0) {
                HStack(spacing: SupportMetrics.soonHeadGap) {
                    Image(systemName: "sparkles")
                        .font(.system(size: SupportMetrics.soonSymbolSize, weight: .medium))
                        .foregroundStyle(Palette.accent)
                        .accessibilityHidden(true)
                    Text(title)
                        .textStyle(.headline, lineHeight: SupportMetrics.soonTitleLineHeight)
                        .foregroundStyle(Palette.label)
                        .accessibilityAddTraits(.isHeader)
                }
                .padding(.bottom, SupportMetrics.soonTitleBottom)
                Text(message)
                    .textStyle(.subheadline, lineHeight: SupportMetrics.heroLineHeight)
                    .foregroundStyle(Palette.textSecondary)
                    .padding(.bottom, SupportMetrics.soonMessageBottom)
                share
            }
        }
    }
}

/// Maße der Seite „Unterstützen“ (`.support-row`, `.sup-hero`, `.tip-btn`, `.tip-once`, `.tip-card`, `.tip-links`).
public enum SupportMetrics {
    /// `.row-ic`: 24 pt breit, `ic(…, 20)`.
    static let rowSymbolBox: CGFloat = 24
    static let rowSymbolSize: CGFloat = 17
    /// Abzeichen hinter dem Titel der Zeile: ein Leerzeichen und `margin-inline-start: 4px`, `vertical-align: 1px`.
    static let rowBadgeGap: CGFloat = 8
    static let rowBadgeRaise: CGFloat = 1
    /// `.sup-hero`: `padding: 4px 28px 22px` (seit Phase 24, vorher 18 pt unten); Titel `margin: 16px 0 6px`,
    /// 700 Title 2/1,25; Absatz Subheadline/1,42; Abzeichen `margin: 2px 0 10px`.
    static let heroPadding = EdgeInsets(top: 4, leading: 28, bottom: 22, trailing: 28)
    static let heroTitleTop: CGFloat = 16
    static let heroTitleBottom: CGFloat = 6
    static let heroTitleLineHeight: CGFloat = 1.25
    static let heroLineHeight: CGFloat = 1.42
    static let heroBadgeTop: CGFloat = 2
    static let heroBadgeBottom: CGFloat = 10

    // MARK: Preis-Knopf und „Einmalig“

    /// `.tip-btn`: `min-width: 86px; height: 34px; padding: 0 14px`.
    public static let priceMinWidth: CGFloat = 86
    static let priceHeight: CGFloat = 34
    static let pricePaddingX: CGFloat = 14
    /// Gedrückt: Akzent zu 24 % (`color-mix(in srgb, var(--accent) 24%, transparent)`); gesperrt 40 % Deckkraft.
    static let pressedOpacity = 0.24
    static let disabledOpacity = 0.4
    /// `.tip-once .tip-btn { min-width: 7.4em }` bei 15 pt – wächst mit der Schrift.
    public static let onceMinWidth: CGFloat = 7.4 * 15
    /// `.tip-ctrl { gap: 10px }`; mit großer Schrift `row-gap: 10px` zwischen Titel und Knöpfen.
    static let onceControlsGap: CGFloat = 10
    static let onceStackGap: CGFloat = 10

    // MARK: Hinweiskarte

    /// `.card.tip-card`: `gap: 14px; padding: 16px`; Kreis 44 pt (`.tip-ic`); Titel 600 Headline/1,3 mit 3 pt
    /// Abstand; Text-Knopf `margin: 4px 0 -10px`, `padding: 0 12px`.
    static let noteGap: CGFloat = 14
    static let notePadding: CGFloat = 16
    static let noteCircle: CGFloat = 44
    static let noteTitleLineHeight: CGFloat = 1.3
    static let noteTitleBottom: CGFloat = 3
    static let noteActionTop: CGFloat = 4
    static let noteActionBottom: CGFloat = -10
    static let textButtonPaddingX: CGFloat = 12
    /// Abstand unter einer Hinweiskarte (`margin-bottom: var(--sp-5)`).
    public static let noteBottom: CGFloat = 20
    /// Die Symbole `ic(…, 22)` als Schriftgröße eines SF Symbols, so breit wie die Zeichnung des Prototyps: das Herz
    /// 14,5 pt, Uhr und Info 18,2 pt (Kreis mit Radius 9), WLAN 19,1 pt.
    static let noteHeartSize: CGFloat = 13.8
    static let noteCircleSymbolSize: CGFloat = 19
    static let noteWifiSize: CGFloat = 17

    // MARK: Fußzeile des Abos

    /// `.tip-links { display: block; margin-top: 6px }`.
    static let linksTop: CGFloat = 6

    /// `.sup-soon`: `margin-top: 18px`; Kopf `gap: 8px; margin-bottom: 6px`, `ic('sparkle', 18)`, 600
    /// Headline/1,3; Absatz `margin: 0 0 14px`.
    public static let soonTop: CGFloat = 18
    static let soonHeadGap: CGFloat = 8
    static let soonSymbolSize: CGFloat = 15
    static let soonTitleLineHeight: CGFloat = 1.3
    static let soonTitleBottom: CGFloat = 6
    static let soonMessageBottom: CGFloat = 14
}
