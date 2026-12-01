import DesignSystem
import SwiftUI

/// Die Seite ohne Stand vom iPhone (Spec § 14.5, `wEmptyHTML()`): Die Uhr kennt weder Ort noch Einstellungen, bis Vaqt
/// auf dem iPhone einmal gelaufen ist – oder bis es dort einen Ort gibt.
struct WatchNoStatePage: View {
    var body: some View {
        VStack(spacing: WatchMetrics.emptyGap) {
            Image(systemName: "iphone")
                .font(.system(size: WatchMetrics.emptySymbolSize * 0.8, weight: .regular))
                .foregroundStyle(Palette.textSecondary)
                .accessibilityHidden(true)
            Text(L10n.watchOpenIphone(app: L10n.appName))
                .font(.system(size: WatchMetrics.emptyFontSize, weight: .semibold))
                .multilineTextAlignment(.center)
                .lineHeight(1.25, fontSize: WatchMetrics.emptyFontSize)
        }
        .padding(.horizontal, WatchMetrics.emptyInset)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
}
