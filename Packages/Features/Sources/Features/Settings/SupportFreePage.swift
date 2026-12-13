import DesignSystem
import SwiftUI

/// Einstellungen › Unterstützen in Vaqt 1.0, ohne Käufe (Phase 26, Teil D, Spec § 15.6): Dank und Bitte, die App zu teilen,
/// „App weiterempfehlen“, die Gruppe „Mehr von Vaqt“ mit Website und Instagram und ein Dank zum Schluss. Kein Wort zu Geld
/// (App Review 3.1.1). Mit Käufen gilt `SupportPage`.
struct SupportFreePage: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        SettingsList {
            // Der Kopf hat seinen Abstand selbst (`.sup-hero`); die Liste legt keinen dazu.
            Section {
                SupportHero(title: L10n.supFreeTitle(app: L10n.appName), message: L10n.supFreeLead(app: L10n.appName))
                    .listRowInsets(EdgeInsets())
                    .listRowBackground(Color.clear)
            }
            .listSectionSpacing(0)
            if let url = model.appStoreURL {
                Section {
                    // Während der Beta die Einladung zu TestFlight, danach die Seite im App Store (project.yml, APP_STORE_URL).
                    ShareLink(item: url) {
                        ListLinkLabel(L10n.supportShare, systemImage: "square.and.arrow.up")
                    }
                    .buttonStyle(.plain)
                    .listRowMetrics()
                }
            }
            SupportMoreSection()
            Section {
                Text(L10n.supFreeThanks)
                    .textStyle(.footnote, lineHeight: ListRowMetrics.footerLineHeight)
                    .foregroundStyle(Palette.textSecondary)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .listRowInsets(ListRowMetrics.footerInsets)
                    .listRowBackground(Color.clear)
            }
        }
    }
}

/// „Mehr von Vaqt“ (Spec § 17): die Website mit dem App-Symbol und Instagram mit seinem Glyph, je mit Pfeil nach außen – auf
/// der Seite ohne Käufe und, unter „App weiterempfehlen“, auf der mit Käufen. Ohne Adressen in project.yml keine Gruppe.
struct SupportMoreSection: View {
    @Environment(SettingsModel.self) private var model

    var body: some View {
        if model.websiteURL != nil || model.instagramURL != nil {
            Section {
                if let url = model.websiteURL {
                    ExternalLinkRow(L10n.website, detail: SettingsModel.websiteDetail(for: url), destination: url) {
                        AppMark(size: .row)
                    }
                    .listRowMetrics()
                }
                if let url = model.instagramURL {
                    ExternalLinkRow(L10n.instagram, detail: SettingsModel.instagramDetail(for: url), destination: url) {
                        InstagramGlyph()
                            .frame(width: AppMarkRowMetrics.logoBox, height: AppMarkRowMetrics.logoBox)
                    }
                    .listRowMetrics()
                }
            } header: {
                ListSectionHeader(L10n.supFreeMore(app: L10n.appName))
            }
        }
    }
}

/// Die Logos der Zeilen sind 28 pt breit wie das App-Symbol (`.row-ic.row-logo`).
enum AppMarkRowMetrics {
    static let logoBox: CGFloat = 28
}
