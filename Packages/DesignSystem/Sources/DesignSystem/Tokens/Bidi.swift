import Foundation

extension String {

    /// Der Text zwischen U+2066 (Left-to-Right Isolate) und U+2069 (Pop Directional Isolate): Er behält auch in
    /// Arabisch, Urdu und Persisch seine Reihenfolge von links nach rechts. Ohne das stünde dort etwa „Achern 77855“
    /// statt „77855 Achern“, und die Gruppen einer Telefonnummer kämen rückwärts (Impressum, Spec § 16). Die beiden
    /// Zeichen sind unsichtbar; VoiceOver liest sie nicht.
    public var isolatedLeftToRight: String {
        "\u{2066}\(self)\u{2069}"
    }
}
