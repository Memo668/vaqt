/// Ob Vaqt die Unterstützung mit Zahlung anbietet (Phase 24, Spec § 15).
///
/// In Version 1.0 nicht (Phase 26, Spec § 15.6). Entscheidung des Nutzers am 08.12.2026: 1.0 ohne Käufe, die Unterstützung
/// kommt später. Solange der Schalter aus ist, entsteht kein `SupportStore`: keine Zeile „Vaqt unterstützen“ unter
/// Einstellungen, keine Erinnerung, kein goldenes Herz, kein Abzeichen, kein goldenes Icon, und die App fragt StoreKit
/// nicht. Schritt 5 des Onboardings zeigt `ob4BodyNoSupport` statt `ob4Body`. Der Code von Phase 24 bleibt.
///
/// Für eine spätere Version genügt es, `isOffered` auf `true` zu setzen. In DEBUG schalten `-debugSupport` und
/// `-debugTab support` die Unterstützung auch bei „aus“ ein (Mock-Preise, für die Referenzbilder von § 15).
public enum SupportAvailability {
    /// Der Schalter: `false` für Vaqt 1.0.
    public static let isOffered = false
}
