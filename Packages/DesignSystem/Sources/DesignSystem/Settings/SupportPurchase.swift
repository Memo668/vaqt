import SwiftUI

// Bausteine der Seite „Unterstützen“ seit Phase 24 (Spec § 15.1, `PAGES.support` im Prototyp): der Preis-Knopf, die
// Zeile „Einmalig“ mit Minus und Plus, die Hinweiskarten über den Beträgen und die Fußzeile des Abos mit den Links.
// Den Kauf-Dialog zeichnet iOS selbst.

/// Preis-Knopf (`.tip-btn`): Kapsel 34 pt hoch und mindestens 86 pt breit, getönter Akzent, halbfette Subheadline mit
/// gleich breiten Ziffern. Das Tippziel ist 44 pt hoch.
///
/// Damit Minus und Plus beim Blättern nicht springen, ist er so breit wie der breiteste der Preise, die er zeigen kann
/// (`reservedTitles`), und mindestens `minWidth`. Während die Preise laden, ist er eine graue Fläche; während eines
/// Kaufs dreht sich darin die Anzeige des Systems.
public struct SupportPriceButton: View {

    /// Was der Knopf gerade zeigt.
    public enum Phase: Sendable {
        /// Der Preis; gesperrt erscheint er blass.
        case ready
        /// Die Preise laden: graue Fläche ohne Text (`.is-load`).
        case loading
        /// Ein Kauf läuft: Drehkreis statt Text (`.is-busy`).
        case buying
    }

    private let title: String
    private let reservedTitles: [String]
    private let minWidth: CGFloat
    private let phase: Phase
    private let accessibilityText: String?
    private let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled

    /// - Parameters:
    ///   - title: der Preis, z. B. „2,99 €“ oder „1,99 € / Monat“.
    ///   - reservedTitles: alle Preise, die der Knopf zeigen kann; er wird so breit wie der breiteste.
    ///   - minWidth: Mindestbreite; ohne Angabe 86 pt (`.tip-btn`), für „Einmalig“ `SupportMetrics.onceMinWidth`.
    ///   - accessibilityText: Text für VoiceOver, z. B. „2,99 € geben“; ohne Angabe der Preis.
    public init(
        _ title: String, reservedTitles: [String] = [], minWidth: CGFloat = SupportMetrics.priceMinWidth,
        phase: Phase = .ready, accessibilityText: String? = nil, action: @escaping () -> Void
    ) {
        self.title = title
        self.reservedTitles = reservedTitles
        self.minWidth = minWidth
        self.phase = phase
        self.accessibilityText = accessibilityText
        self.action = action
    }

    public var body: some View {
        Button(action: action) {
            ZStack {
                // Unsichtbar: die übrigen Preise, damit die Breite beim Blättern bleibt.
                ForEach(Array(reservedTitles.enumerated()), id: \.offset) { _, reserved in
                    label(reserved).hidden()
                }
                label(title)
                    .opacity(phase == .ready ? 1 : 0)
                if phase == .buying {
                    ProgressView()
                        .controlSize(.small)
                        .tint(Palette.accent)
                }
            }
            .padding(.horizontal, SupportMetrics.pricePaddingX)
            .frame(minWidth: minWidth, minHeight: SupportMetrics.priceHeight)
            .contentShape(PriceTapArea())
        }
        .buttonStyle(SupportPriceButtonStyle(phase: phase))
        .opacity(phase == .ready && !isEnabled ? SupportMetrics.disabledOpacity : 1)
        .allowsHitTesting(phase == .ready)
        .fixedSize()
        .accessibilityLabel(accessibilityText ?? title)
        .accessibilityAddTraits(phase == .ready ? [] : .updatesFrequently)
    }

    private func label(_ text: String) -> some View {
        Text(text)
            .font(TypeScale.subheadline.font(weight: .semibold))
            .monospacedDigit()
            .lineLimit(1)
    }
}

/// Fläche des Preis-Knopfs: getönter Akzent, gedrückt kräftiger (`.tip-btn:active`: Akzent zu 24 %), beim Laden grau.
private struct SupportPriceButtonStyle: ButtonStyle {
    let phase: SupportPriceButton.Phase

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .foregroundStyle(Palette.accent)
            .background(background(pressed: configuration.isPressed), in: .capsule)
    }

    private func background(pressed: Bool) -> Color {
        if phase == .loading { return Palette.fillTertiary }
        return pressed ? Palette.accent.opacity(SupportMetrics.pressedOpacity) : Palette.accentTint
    }
}

/// Das Tippziel reicht oben und unten 5 pt über die Kapsel hinaus – 44 pt (`.tip-btn::after { inset: -5px 0 }`).
private struct PriceTapArea: Shape {
    func path(in rect: CGRect) -> Path {
        Path(rect.insetBy(dx: 0, dy: -max(0, Layout.minTapTarget - rect.height) / 2))
    }
}

/// Die Zeile „Einmalig“ (`.tip-once`): Titel mit „Ab 0,99 €“, Minus und Plus (Halten blättert weiter) und der
/// Preis-Knopf, der den gewählten Betrag kauft. Mit großer Schrift steht der Titel allein in der ersten Zeile, Minus,
/// Plus und Preis darunter am Ende der Zeile.
public struct SupportOnceRow: View {
    private let title: String
    private let detail: String?
    private let price: String
    private let reservedPrices: [String]
    private let amountLabel: String
    private let decreaseLabel: String
    private let increaseLabel: String
    private let buyLabel: String
    private let canDecrease: Bool
    private let canIncrease: Bool
    private let phase: SupportPriceButton.Phase
    private let onDecrease: () -> Void
    private let onIncrease: () -> Void
    private let onBuy: () -> Void

    @Environment(\.dynamicTypeSize) private var dynamicTypeSize
    @ScaledMetric(relativeTo: .subheadline) private var onceMinWidth = SupportMetrics.onceMinWidth

    /// - Parameters:
    ///   - title: „Einmalig“ (`tipOnce`), `detail`: „Ab 0,99 €“ (`tipOnceSub`); ohne Preise (beim Laden) keiner.
    ///   - price: der gewählte Betrag; `reservedPrices` alle Beträge der Stufen.
    ///   - amountLabel: VoiceOver-Text von Minus und Plus zusammen, „Betrag“ (`tipAmount`); `decreaseLabel` und
    ///     `increaseLabel` die der beiden Tasten (`tipLess`, `tipMore`); `buyLabel` der des Preis-Knopfs
    ///     („2,99 € geben“, `tipGive`).
    ///   - phase: Laden und Kaufen sperren Minus und Plus.
    public init(
        title: String, detail: String?, price: String, reservedPrices: [String],
        amountLabel: String, decreaseLabel: String, increaseLabel: String, buyLabel: String,
        canDecrease: Bool, canIncrease: Bool, phase: SupportPriceButton.Phase = .ready,
        onDecrease: @escaping () -> Void, onIncrease: @escaping () -> Void, onBuy: @escaping () -> Void
    ) {
        self.title = title
        self.detail = detail
        self.price = price
        self.reservedPrices = reservedPrices
        self.amountLabel = amountLabel
        self.decreaseLabel = decreaseLabel
        self.increaseLabel = increaseLabel
        self.buyLabel = buyLabel
        self.canDecrease = canDecrease
        self.canIncrease = canIncrease
        self.phase = phase
        self.onDecrease = onDecrease
        self.onIncrease = onIncrease
        self.onBuy = onBuy
    }

    public var body: some View {
        if dynamicTypeSize.isAccessibilitySize {
            VStack(alignment: .leading, spacing: SupportMetrics.onceStackGap) {
                titleView
                controls
                    .frame(maxWidth: .infinity, alignment: .trailing)
            }
        } else {
            HStack(spacing: ListRowMetrics.gap) {
                titleView
                controls
            }
        }
    }

    private var titleView: some View {
        RowTitle(title, detail: detail)
            .accessibilityElement(children: .combine)
    }

    private var controls: some View {
        let busy = phase != .ready
        return HStack(spacing: SupportMetrics.onceControlsGap) {
            StepperPill(
                amountLabel, canDecrement: canDecrease && !busy, canIncrement: canIncrease && !busy,
                decrementLabel: decreaseLabel, incrementLabel: increaseLabel, size: .narrow, repeats: true,
                onDecrement: onDecrease, onIncrement: onIncrease
            )
            SupportPriceButton(
                price, reservedTitles: reservedPrices, minWidth: onceMinWidth, phase: phase,
                accessibilityText: buyLabel, action: onBuy
            )
            .accessibilityHint([title, detail].compactMap { $0 }.joined(separator: ", "))
        }
        .fixedSize()
    }
}

/// Hinweiskarte über den Beträgen (`.tip-card`): Kreis mit Symbol (44 pt), Titel, Text und wahlweise ein Text-Knopf –
/// der Dank nach einem Kauf, „Wartet auf Bestätigung“, „Nicht abgeschlossen“, „Gerade nicht verfügbar“ und „Käufe
/// sind gesperrt“.
public struct SupportNoteCard: View {

    /// Das Symbol im Kreis; jedes so groß wie seine Zeichnung im Prototyp (`ic(…, 22)`).
    public enum Symbol: Sendable {
        /// Herz auf Akzent – der Dank (`.tip-card.thanks`).
        case thanks
        case clock
        case info
        case wifiSlash

        var systemImage: String {
            switch self {
            case .thanks: "heart"
            case .clock: "clock"
            case .info: "info.circle"
            case .wifiSlash: "wifi.slash"
            }
        }

        var size: CGFloat {
            switch self {
            case .thanks: SupportMetrics.noteHeartSize
            case .clock, .info: SupportMetrics.noteCircleSymbolSize
            case .wifiSlash: SupportMetrics.noteWifiSize
            }
        }
    }

    private let symbol: Symbol
    private let title: String
    private let message: String
    private let actionTitle: String?
    private let action: () -> Void

    /// - Parameters:
    ///   - actionTitle: Text-Knopf unter dem Text, z. B. „Goldenes App-Icon verwenden“ oder „Erneut versuchen“.
    public init(
        _ symbol: Symbol, title: String, message: String, actionTitle: String? = nil,
        action: @escaping () -> Void = {}
    ) {
        self.symbol = symbol
        self.title = title
        self.message = message
        self.actionTitle = actionTitle
        self.action = action
    }

    public var body: some View {
        HStack(alignment: .top, spacing: SupportMetrics.noteGap) {
            Image(systemName: symbol.systemImage)
                .font(.system(size: symbol.size, weight: .medium))
                .foregroundStyle(symbol == .thanks ? Palette.onAccent : Palette.accent)
                .frame(width: SupportMetrics.noteCircle, height: SupportMetrics.noteCircle)
                .background(symbol == .thanks ? Palette.accent : Palette.accentTint, in: .circle)
                .accessibilityHidden(true)
            VStack(alignment: .leading, spacing: 0) {
                Text(title)
                    .textStyle(.headline, lineHeight: SupportMetrics.noteTitleLineHeight)
                    .foregroundStyle(Palette.label)
                    .padding(.bottom, SupportMetrics.noteTitleBottom)
                    .accessibilityAddTraits(.isHeader)
                Text(message)
                    .textStyle(.subheadline, lineHeight: SupportMetrics.heroLineHeight)
                    .foregroundStyle(Palette.textSecondary)
                if let actionTitle {
                    Button(action: action) {
                        Text(actionTitle)
                            .font(TypeScale.subheadline.font())
                            .multilineTextAlignment(.leading)
                            .padding(.horizontal, SupportMetrics.textButtonPaddingX)
                            .frame(minHeight: Layout.minTapTarget)
                            .contentShape(.rect)
                    }
                    .buttonStyle(.plain)
                    .foregroundStyle(Palette.accent)
                    // `.tip-card .text-btn { margin: 4px 0 -10px; margin-inline-start: -12px }`
                    .padding(.leading, -SupportMetrics.textButtonPaddingX)
                    .padding(.top, SupportMetrics.noteActionTop)
                    .padding(.bottom, SupportMetrics.noteActionBottom)
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding(SupportMetrics.notePadding)
        .frame(maxWidth: .infinity, alignment: .leading)
        .background(Palette.backgroundCell, in: .rect(cornerRadius: Radius.group, style: .continuous))
        .accessibilityElement(children: .contain)
    }
}

/// Fußzeile der Gruppe „Monatlich unterstützen“: der Text zum Abo und darunter die Links „Nutzungsbedingungen ·
/// Datenschutz“ (`.tip-links`), die im Browser öffnen.
public struct SupportLinksFooter: View {
    private let text: String
    private let links: [(title: String, url: URL)]

    public init(_ text: String, links: [(title: String, url: URL)]) {
        self.text = text
        self.links = links
    }

    public var body: some View {
        VStack(alignment: .leading, spacing: SupportMetrics.linksTop) {
            Text(text)
                .textStyle(.footnote, lineHeight: ListRowMetrics.footerLineHeight)
                .foregroundStyle(Palette.textSecondary)
            if !links.isEmpty {
                Text(linkLine)
                    .textStyle(.footnote, lineHeight: ListRowMetrics.footerLineHeight)
                    .foregroundStyle(Palette.textSecondary)
                    .tint(Palette.accent)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .listRowInsets(ListRowMetrics.footerInsets)
    }

    /// „Nutzungsbedingungen · Datenschutz“: die Links in Akzent, dazwischen ein Punkt. Die Schrift bleibt die der
    /// Fußzeile wie im Referenzbild (`.inline-link` setzt im Prototyp nur die Farbe durch).
    private var linkLine: AttributedString {
        var line = AttributedString()
        for (index, link) in links.enumerated() {
            if index > 0 {
                line.append(AttributedString(" · "))
            }
            var part = AttributedString(link.title)
            part.link = link.url
            line.append(part)
        }
        return line
    }
}
