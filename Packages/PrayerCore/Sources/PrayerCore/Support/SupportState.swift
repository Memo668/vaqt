import Foundation

/// Welche Unterstützung: einmalig oder monatlich (`tip.which` im Prototyp: 'Custom' | 'Monthly').
public enum SupportKind: String, CaseIterable, Codable, Sendable {
    case once
    case monthly
}

/// Wie ein Kauf ausgegangen ist – zusammengefasst aus `Product.PurchaseResult` und der Prüfung der Transaktion.
public enum SupportPurchaseOutcome: Equatable, Sendable {
    /// Bezahlt und geprüft.
    case success
    /// Muss noch freigegeben werden, etwa über „Kaufen mit Erlaubnis der Eltern“.
    case pending
    /// Im Kauf-Fenster abgebrochen.
    case cancelled
    /// Fehler oder eine Transaktion, die die Prüfung nicht besteht.
    case failed
}

/// Der Zustand der Seite „Unterstützen“ – `tip.state` im Prototyp (Spec § 15.1).
public enum SupportPhase: Equatable, Sendable {
    /// Die Preise laden noch: graue Flächen statt der Preise.
    case loading
    /// Beträge da, kein Hinweis.
    case ready
    /// Ein Kauf läuft; iOS zeigt sein Kauf-Fenster, im Knopf dreht sich ein Kreis.
    case buying(SupportKind)
    /// Dank nach dem Kauf, über den Beträgen.
    case thanks(SupportKind)
    /// Der Kauf wartet auf eine Freigabe.
    case pending
    /// Der Kauf ist nicht abgeschlossen; es wurde nichts abgebucht.
    case failed
    /// Die Beträge ließen sich nicht laden: Karte mit „Erneut versuchen“ statt der beiden Gruppen.
    case unavailable
    /// Käufe sind auf dem Gerät gesperrt, etwa über die Bildschirmzeit.
    case disabled

    /// Ob die Knöpfe gesperrt sind (laden oder kaufen).
    public var blocksButtons: Bool {
        switch self {
        case .loading, .buying: true
        default: false
        }
    }

    /// Ob die Gruppen mit den Beträgen zu sehen sind; sonst steht dort eine Karte.
    public var showsAmounts: Bool {
        self != .unavailable && self != .disabled
    }

    /// Was auf ein Ereignis folgt. Ein Kauf beginnt nur, wenn kein anderer läuft und Beträge da sind.
    public func applying(_ event: SupportEvent) -> SupportPhase {
        switch event {
        case .startLoading:
            return .loading
        case .loaded(let hasTiers, let canMakePayments):
            if !canMakePayments { return .disabled }
            guard hasTiers else { return .unavailable }
            // Ein Dank, Hinweis oder Kauf von vorher bleibt stehen, wenn die Preise neu geladen werden.
            return self == .loading || self == .unavailable || self == .disabled ? .ready : self
        case .loadFailed:
            return .unavailable
        case .purchaseStarted(let kind):
            guard !blocksButtons, showsAmounts else { return self }
            return .buying(kind)
        case .purchaseFinished(let kind, let outcome):
            switch outcome {
            case .success: return .thanks(kind)
            case .pending: return .pending
            case .cancelled: return .ready
            case .failed: return .failed
            }
        case .approvedLater(let kind):
            // Eine freigegebene Transaktion aus `Transaction.updates`: Dank, solange die Seite nichts anderes tut.
            return blocksButtons ? self : .thanks(kind)
        }
    }
}

/// Ereignisse der Seite „Unterstützen“.
public enum SupportEvent: Equatable, Sendable {
    case startLoading
    /// Die Produkte sind geladen; `hasTiers`: mindestens eine Stufe der einmaligen Unterstützung.
    case loaded(hasTiers: Bool, canMakePayments: Bool)
    case loadFailed
    case purchaseStarted(SupportKind)
    case purchaseFinished(SupportKind, SupportPurchaseOutcome)
    /// Ein Kauf, der gewartet hat, ist freigegeben (über `Transaction.updates`).
    case approvedLater(SupportKind)
}

/// Der Stand des Abos (Spec § 15.1, § 15.3).
public enum SupportSubscription: Equatable, Sendable {
    /// Kein laufendes Abo.
    case none
    /// Läuft und verlängert sich am Datum (`tipSubActiveSub`).
    case renewing(on: Date)
    /// Gekündigt, läuft bis zum Datum (`tipSubEndsSub`).
    case ending(on: Date)

    /// Ob das Abo läuft: Abzeichen, goldenes Herz, goldenes Icon, keine Erinnerung.
    public var isActive: Bool {
        self != .none
    }

    /// Das Datum der nächsten Verlängerung bzw. des Endes.
    public var date: Date? {
        switch self {
        case .none: nil
        case .renewing(let date), .ending(let date): date
        }
    }
}
