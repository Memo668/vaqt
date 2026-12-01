import SwiftUI

/// Die Erinnerung an die Unterstützung oben auf der Zeiten-Seite (Spec § 15.4, `.banner.sup-rem`): im Stil des Banners
/// „Standortzugriff aus“, mit gefülltem Herz in Akzent, dem Text und einem X.
///
/// Tippen auf den Text öffnet „Unterstützen“, das X blendet das Banner aus. Beide Tippziele sind 44 pt hoch.
public struct SupportReminderBanner: View {
    private let text: String
    private let closeLabel: String
    private let onOpen: () -> Void
    private let onClose: () -> Void

    /// - Parameters:
    ///   - text: „Unterstütze Vaqt gerne mit einem kleinen Betrag.“ (`supReminder`).
    ///   - closeLabel: VoiceOver-Text des X, „Ausblenden“ (`supReminderClose`).
    public init(_ text: String, closeLabel: String, onOpen: @escaping () -> Void, onClose: @escaping () -> Void) {
        self.text = text
        self.closeLabel = closeLabel
        self.onOpen = onOpen
        self.onClose = onClose
    }

    public var body: some View {
        HStack(spacing: BannerMetrics.gap) {
            Image(systemName: "heart.fill")
                .font(.system(size: ReminderBannerMetrics.heartSize))
                .foregroundStyle(Palette.accent)
                .frame(width: BannerMetrics.symbolBox)
                .accessibilityHidden(true)
            Button(action: onOpen) {
                Text(text)
                    .textStyle(.subheadline, lineHeight: BannerMetrics.lineHeight)
                    .foregroundStyle(Palette.label)
                    .multilineTextAlignment(.leading)
                    .frame(maxWidth: .infinity, minHeight: Layout.minTapTarget, alignment: .leading)
                    .contentShape(.rect)
            }
            .buttonStyle(.plain)
            Button(action: onClose) {
                Image(systemName: "xmark")
                    .font(.system(size: ReminderBannerMetrics.closeSize, weight: ReminderBannerMetrics.closeWeight))
                    .foregroundStyle(Palette.textSecondary)
                    .frame(width: Layout.minTapTarget, height: Layout.minTapTarget)
                    .contentShape(.circle)
            }
            .buttonStyle(.plain)
            .accessibilityLabel(closeLabel)
        }
        .padding(.leading, BannerMetrics.leading)
        .padding(.trailing, ReminderBannerMetrics.trailing)
        .padding(.vertical, BannerMetrics.paddingY)
        .background(Palette.backgroundCell, in: .rect(cornerRadius: Radius.group, style: .continuous))
    }
}

/// Maße der Erinnerung (`.banner.sup-rem`, `.sup-rem-x`).
enum ReminderBannerMetrics {
    /// `padding: 4px 4px 4px 14px` – hinten 4 statt 6 pt, das X hat sein eigenes Feld.
    static let trailing: CGFloat = 4
    /// `ic('heart', 18)` gefüllt, als Schriftgröße eines SF Symbols so breit wie die Zeichnung (11,9 pt).
    static let heartSize: CGFloat = 11.3
    /// `ic('xmark', 16)`: ein Kreuz von 7,9 pt mit Strich 1,2 pt.
    static let closeSize: CGFloat = 9
    static let closeWeight: Font.Weight = .semibold
}
