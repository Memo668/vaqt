#if DEBUG

import Foundation
import Testing
@testable import PrayerCore

/// Der Stil der App (Nachtrag zu Phase 18, Spec § 11.7): Grundfarbe und Aussehen der Live-Aktivität, im Inhalt der
/// Aktivität mitgetragen; seit Phase 20 auch das App-Icon in der Grundfarbe (Spec § 13.2).
@Suite("Stil der App")
struct AppStyleTests {

    @Test("Standard: Petrol, farbig, nicht invertiert")
    func standard() {
        #expect(AppStyle.standard == AppStyle(accent: .teal, liveActivity: .full, isInverted: false))
        #expect(AppStyle().isStandard)
        #expect(!AppStyle(accent: .ocean).isStandard)
        #expect(!AppStyle(liveActivity: .mono).isStandard)
        #expect(!AppStyle(isInverted: true).isStandard)
        #expect(AppStyle.standard.tintsAppIcon)
        #expect(!AppStyle(tintsAppIcon: false).isStandard)
    }

    @Test("App-Icon: Petrol und Schalter aus ergeben das Haupt-Icon, sonst AppIcon-<id> (Spec § 13.2)")
    func appIcon() {
        #expect(AppStyle.standard.alternateIconName == nil)
        #expect(AppStyle.standard.appIconAccent == .teal)
        #expect(AppStyle(accent: .ocean).alternateIconName == "AppIcon-ocean")
        #expect(AppStyle(accent: .ocean).appIconAccent == .ocean)
        #expect(AppStyle(accent: .ocean, tintsAppIcon: false).alternateIconName == nil)
        #expect(AppStyle(accent: .ocean, tintsAppIcon: false).appIconAccent == .teal)
        #expect(AppStyle(accent: .teal, tintsAppIcon: false).alternateIconName == nil)
        // Der Stil der Live-Aktivität ändert das Icon nicht.
        #expect(AppStyle(accent: .sand, liveActivity: .mono, isInverted: true).alternateIconName == "AppIcon-sand")
        for accent in AccentColorID.allCases {
            #expect(AppStyle(accent: accent).alternateIconName == AppIconName.alternate(for: accent))
        }
    }

    @Test("24 alternative Icons: eines je Grundfarbe außer Petrol und das goldene, mit eindeutigen Namen")
    func alternateIconNames() {
        #expect(AppIconName.primary == "AppIcon")
        #expect(AppIconName.alternates.count == AccentColorID.allCases.count)
        #expect(Set(AppIconName.alternates).count == AppIconName.alternates.count)
        #expect(AppIconName.alternates.first == "AppIcon-green")
        #expect(AppIconName.alternates.dropLast().last == "AppIcon-sand")
        #expect(AppIconName.alternates.last == "AppIcon-supporter")
        #expect(!AppIconName.alternates.contains("AppIcon-teal"))
        #expect(AppIconName.alternates.allSatisfy { $0.hasPrefix(AppIconName.primary + "-") })
    }

    @Test("die Kennungen sind die des Prototyps (ACCENTS, LA_STYLES)")
    func identifiers() {
        #expect(AccentColorID.allCases.map(\.rawValue) == [
            "teal", "green", "blue", "violet", "berry", "graphite",
            "cyan", "grass", "indigo", "orchid", "orange", "gold",
            "ocean", "forest", "navy", "plum", "wine", "mono",
            "mint", "sage", "ice", "lavender", "mauve", "sand",
        ])
        #expect(LiveActivityStyle.allCases.map(\.rawValue) == ["full", "arc", "mono"])
        #expect(AccentColorID.standardRow.allSatisfy { $0.isInStandardRow })
        #expect(!AccentColorID.orange.isInStandardRow)
    }

    @Test("unbekannte oder fehlende Werte gelten als Standard, statt alles zu verwerfen")
    func decoding() throws {
        let decode = { (json: String) in try JSONDecoder().decode(AppStyle.self, from: Data(json.utf8)) }
        #expect(try decode(#"{"accent":"ocean","liveActivity":"arc","isInverted":true}"#)
            == AppStyle(accent: .ocean, liveActivity: .arc, isInverted: true))
        #expect(try decode(#"{"accent":"neon","liveActivity":"glow"}"#) == .standard)
        #expect(try decode("{}") == .standard)
        // Vor Phase 20 gespeichert, ohne den Schalter: das Icon folgt der Grundfarbe.
        #expect(try decode(#"{"accent":"ocean"}"#).tintsAppIcon)
        #expect(try decode(#"{"accent":"ocean","tintsAppIcon":false}"#) == AppStyle(accent: .ocean, tintsAppIcon: false))
        let style = AppStyle(accent: .sand, liveActivity: .mono, isInverted: true)
        #expect(try JSONDecoder().decode(AppStyle.self, from: JSONEncoder().encode(style)) == style)
        // Vor Phase 24 gespeichert, ohne das goldene Icon: aus.
        #expect(try !decode(#"{"accent":"ocean"}"#).supporterIcon)
        let golden = AppStyle(accent: .ocean, supporterIcon: true)
        #expect(try JSONDecoder().decode(AppStyle.self, from: JSONEncoder().encode(golden)) == golden)
    }

    @Test("goldenes Icon (Phase 24): Vorrang vor der Grundfarbe, zählt nicht für „Standard wiederherstellen“")
    func supporterIcon() {
        #expect(!AppStyle.standard.supporterIcon)
        #expect(AppStyle.standard.appIcon == .accent(.teal))
        let golden = AppStyle(accent: .ocean, supporterIcon: true)
        #expect(golden.appIcon == .supporter)
        #expect(golden.alternateIconName == "AppIcon-supporter")
        #expect(AppStyle(accent: .ocean, tintsAppIcon: false, supporterIcon: true).alternateIconName == "AppIcon-supporter")
        #expect(AppStyle(supporterIcon: true).isStandard)
        #expect(!AppStyle(accent: .ocean, supporterIcon: true).isStandard)
        #expect(golden.restored == AppStyle(supporterIcon: true))
        #expect(AppStyle(accent: .wine, liveActivity: .arc).restored == .standard)
    }

    @Test("die Live-Aktivität trägt den Stil; ältere Inhalte ohne Stil lesen sich ohne")
    func content() throws {
        let style = AppStyle(accent: .gold, liveActivity: .arc)
        let plans = LiveActivityPlanner(source: FixtureTimesSource()).plan(
            at: FixtureTimes.referenceDay.at("14:25", in: .berlin), place: fixturePlace("berlin"),
            settings: CalculationSettings(),
            options: LiveActivityPlanner.Options(
                leadMinutes: 30, cityName: "Berlin", isCurrentLocation: true, showKerahat: true, style: style
            )
        )
        let content = try #require(plans.first?.content)
        #expect(content.style == style)
        #expect(content.markedBegun.style == style)
        let decoded = try JSONDecoder().decode(LiveActivityContent.self, from: JSONEncoder().encode(content))
        #expect(decoded == content)

        var object = try #require(try JSONSerialization.jsonObject(with: JSONEncoder().encode(content)) as? [String: Any])
        object.removeValue(forKey: "style")
        let old = try JSONDecoder().decode(LiveActivityContent.self, from: JSONSerialization.data(withJSONObject: object))
        #expect(old.style == nil)
    }

    @Test("ein anderer Stil ändert den Inhalt – geplante Aktivitäten werden ersetzt, laufende aufgefrischt")
    func lifecycle() throws {
        let now = FixtureTimes.referenceDay.at("14:25", in: .berlin)
        func plan(_ style: AppStyle) -> [LiveActivityPlan] {
            LiveActivityPlanner(source: FixtureTimesSource()).plan(
                at: now, place: fixturePlace("berlin"), settings: CalculationSettings(),
                options: LiveActivityPlanner.Options(
                    leadMinutes: 30, cityName: "Berlin", isCurrentLocation: true, showKerahat: true, style: style
                )
            )
        }
        let before = plan(.standard), after = plan(AppStyle(accent: .ocean))
        let existing = before.map {
            LiveActivityLifecycle.Existing(activityID: "a-" + $0.id, planID: $0.id, start: $0.start, isPending: true, content: $0.content)
        }
        let actions = LiveActivityLifecycle.actions(existing: existing, plan: after, now: now)
        #expect(actions.filter { if case .end = $0 { true } else { false } }.count == before.count)
        #expect(actions.filter { if case .request = $0 { true } else { false } }.count == after.count)
        let running = try #require(before.first)
        let update = LiveActivityLifecycle.actions(
            existing: [LiveActivityLifecycle.Existing(activityID: "r", planID: running.id, start: running.start, isPending: false, content: running.content)],
            plan: after, now: now
        )
        #expect(update.contains { if case .update(activityID: "r", _) = $0 { true } else { false } })
    }
}

#endif
