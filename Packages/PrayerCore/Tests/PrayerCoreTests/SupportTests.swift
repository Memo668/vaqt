#if DEBUG

import Foundation
import Testing
@testable import PrayerCore

/// Unterstützen mit Zahlung (Phase 24, Spec § 15): Produkt-IDs, Stufen, Zustände der Seite, Stand des Abos und die
/// Regeln der Erinnerung.
@Suite("Unterstützen mit Zahlung")
struct SupportTests {

    private let german = Locale(identifier: "de_DE")
    /// Ein Euro-Betrag, wie Foundation ihn auf Deutsch schreibt: mit geschütztem Leerzeichen vor dem €.
    private func euro(_ amount: String) -> String { "\(amount)\u{00A0}€" }

    // MARK: - Produkte

    @Test("49 Stufen von 0,99 € bis 9 999,99 €, aufsteigend, wie TIP_LADDER im Prototyp")
    func ladderOfCents() {
        let cents = SupportProducts.onceCents
        #expect(cents.count == 49)
        #expect(cents.first == 99)
        #expect(cents.last == 999_999)
        #expect(cents == cents.sorted())
        #expect(Set(cents).count == cents.count)
        #expect(Array(cents.prefix(10)) == [99, 199, 299, 399, 499, 599, 699, 799, 899, 999])
        #expect(cents.contains(1_499) && cents.contains(4_999) && cents.contains(5_999) && cents.contains(9_999))
        #expect(cents.contains(14_999) && cents.contains(99_999) && cents.contains(149_999) && cents.contains(599_999))
        // 36 Stufen bis 999,99 € gehen ohne Antrag, 13 darüber brauchen Apples Freigabe.
        #expect(cents.filter { $0 <= SupportProducts.withoutApprovalUpToCents }.count == 36)
    }

    @Test("IDs: Betrag in Cent, mindestens vierstellig, dazu das Abo; Rückweg aus der ID")
    func productIDs() {
        #expect(SupportProducts.onceIDs.first == "de.mehmetyilmaz.gebetszeiten.support.once.0099")
        #expect(SupportProducts.onceIDs[2] == "de.mehmetyilmaz.gebetszeiten.support.once.0299")
        #expect(SupportProducts.onceIDs.last == "de.mehmetyilmaz.gebetszeiten.support.once.999999")
        #expect(SupportProducts.monthlyID == "de.mehmetyilmaz.gebetszeiten.support.monthly")
        #expect(SupportProducts.allIDs.count == 50)
        #expect(Set(SupportProducts.allIDs).count == 50)
        #expect(SupportProducts.cents(of: "de.mehmetyilmaz.gebetszeiten.support.once.0499") == 499)
        #expect(SupportProducts.cents(of: SupportProducts.monthlyID) == nil)
        #expect(SupportProducts.cents(of: "de.mehmetyilmaz.gebetszeiten.support.once.0500") == nil)
        #expect(SupportProducts.cents(of: "com.example.once.0099") == nil)
        #expect(SupportProducts.onceIDs.allSatisfy(SupportProducts.isOnce))
    }

    // MARK: - Stufen

    @Test("Start bei 2,99 €, Minus und Plus mit Grenzen")
    func ladderStepping() {
        var ladder = SupportLadder(tiers: SupportFixture.tiers(locale: german))
        #expect(ladder.tiers.count == 49)
        #expect(ladder.current?.cents == 299)
        #expect(ladder.current?.displayPrice == euro("2,99"))
        #expect(ladder.cheapest?.displayPrice == euro("0,99"))
        #expect(ladder.canDecrease && ladder.canIncrease)
        let down = [ladder.step(by: -1), ladder.step(by: -1), ladder.step(by: -1)]
        #expect(down == [true, true, false])
        #expect(ladder.current?.cents == 99)
        #expect(!ladder.canDecrease)
        let up = [ladder.step(by: 100), ladder.step(by: 1)]
        #expect(up == [true, false])
        #expect(ladder.current?.cents == 999_999)
        #expect(!ladder.canIncrease)
    }

    @Test("ohne die 13 hohen Stufen endet Plus bei 999,99 €")
    func ladderWithoutHighPrices() {
        var ladder = SupportLadder(tiers: SupportFixture.tiers(locale: german, upToCents: SupportProducts.withoutApprovalUpToCents))
        #expect(ladder.tiers.count == 36)
        _ = ladder.step(by: 1_000)
        #expect(ladder.current?.cents == 99_999)
        #expect(ladder.current?.displayPrice == euro("999,99"))
    }

    @Test("fehlt die Stufe zu 2,99 €, startet die Seite bei der nächstkleineren; fehlen alle kleinen, bei der ersten")
    func ladderStartFallback() {
        let all = SupportFixture.tiers(locale: german)
        let without299 = SupportLadder(tiers: all.filter { $0.cents != 299 })
        #expect(without299.current?.cents == 199)
        let onlyHigh = SupportLadder(tiers: all.filter { ($0.cents ?? 0) >= 1_499 })
        #expect(onlyHigh.current?.cents == 1_499)
        #expect(SupportLadder(tiers: []).current == nil)
        #expect(SupportLadder(tiers: []).isEmpty)
    }

    @Test("sortiert nach Preis, unbekannte und doppelte IDs fallen weg")
    func ladderSortingAndFiltering() {
        let tiers = [
            SupportTier(productID: SupportProducts.onceID(cents: 999), price: 9.99, displayPrice: "9,99 €"),
            SupportTier(productID: SupportProducts.onceID(cents: 99), price: 0.99, displayPrice: "0,99 €"),
            SupportTier(productID: SupportProducts.monthlyID, price: 1.99, displayPrice: "1,99 €"),
            SupportTier(productID: "com.example.other", price: 5, displayPrice: "5,00 €"),
            SupportTier(productID: SupportProducts.onceID(cents: 99), price: 0.99, displayPrice: "0,99 €"),
        ]
        let ladder = SupportLadder(tiers: tiers)
        #expect(ladder.tiers.map(\.cents) == [99, 999])
        #expect(ladder.current?.cents == 99)
    }

    @Test("Mock-Preise in Euro wie im Prototyp, je Sprache formatiert")
    func fixturePrices() {
        #expect(SupportFixture.price(of: SupportProducts.monthlyID) == Decimal(string: "1.99"))
        #expect(SupportFixture.price(of: SupportProducts.onceID(cents: 299)) == Decimal(string: "2.99"))
        #expect(SupportFixture.price(of: "unbekannt") == nil)
        #expect(SupportFixture.displayPrice(Decimal(string: "2.99")!, locale: german) == euro("2,99"))
        #expect(SupportFixture.displayPrice(Decimal(string: "2.99")!, locale: Locale(identifier: "en_GB")) == "€2.99")
    }

    // MARK: - Zustände der Seite

    @Test("laden, bereit, nicht verfügbar, gesperrt")
    func phaseLoading() {
        #expect(SupportPhase.ready.applying(.startLoading) == .loading)
        #expect(SupportPhase.loading.applying(.loaded(hasTiers: true, canMakePayments: true)) == .ready)
        #expect(SupportPhase.loading.applying(.loaded(hasTiers: false, canMakePayments: true)) == .unavailable)
        #expect(SupportPhase.loading.applying(.loadFailed) == .unavailable)
        #expect(SupportPhase.loading.applying(.loaded(hasTiers: true, canMakePayments: false)) == .disabled)
        #expect(SupportPhase.unavailable.applying(.loaded(hasTiers: true, canMakePayments: true)) == .ready)
        // Ein Dank bleibt stehen, wenn die Preise neu geladen werden.
        #expect(SupportPhase.thanks(.once).applying(.loaded(hasTiers: true, canMakePayments: true)) == .thanks(.once))
    }

    @Test("Kauf: Dank, wartet, abgebrochen, nicht abgeschlossen")
    func phasePurchase() {
        #expect(SupportPhase.ready.applying(.purchaseStarted(.once)) == .buying(.once))
        #expect(SupportPhase.buying(.once).applying(.purchaseFinished(.once, .success)) == .thanks(.once))
        #expect(SupportPhase.buying(.monthly).applying(.purchaseFinished(.monthly, .success)) == .thanks(.monthly))
        #expect(SupportPhase.buying(.once).applying(.purchaseFinished(.once, .pending)) == .pending)
        #expect(SupportPhase.buying(.once).applying(.purchaseFinished(.once, .cancelled)) == .ready)
        #expect(SupportPhase.buying(.once).applying(.purchaseFinished(.once, .failed)) == .failed)
        // Nach Dank, Hinweis oder Fehler lässt sich erneut geben.
        #expect(SupportPhase.thanks(.once).applying(.purchaseStarted(.once)) == .buying(.once))
        #expect(SupportPhase.failed.applying(.purchaseStarted(.monthly)) == .buying(.monthly))
    }

    @Test("kein zweiter Kauf, solange einer läuft oder die Preise laden; keiner ohne Beträge")
    func phaseBlocking() {
        #expect(SupportPhase.buying(.once).applying(.purchaseStarted(.monthly)) == .buying(.once))
        #expect(SupportPhase.loading.applying(.purchaseStarted(.once)) == .loading)
        #expect(SupportPhase.unavailable.applying(.purchaseStarted(.once)) == .unavailable)
        #expect(SupportPhase.disabled.applying(.purchaseStarted(.once)) == .disabled)
        #expect(SupportPhase.loading.blocksButtons && SupportPhase.buying(.once).blocksButtons)
        #expect(!SupportPhase.ready.blocksButtons && !SupportPhase.thanks(.once).blocksButtons)
        #expect(!SupportPhase.unavailable.showsAmounts && !SupportPhase.disabled.showsAmounts)
        #expect(SupportPhase.pending.showsAmounts && SupportPhase.loading.showsAmounts)
    }

    @Test("ein später freigegebener Kauf zeigt den Dank, außer während eines Kaufs")
    func phaseApprovedLater() {
        #expect(SupportPhase.pending.applying(.approvedLater(.once)) == .thanks(.once))
        #expect(SupportPhase.ready.applying(.approvedLater(.monthly)) == .thanks(.monthly))
        #expect(SupportPhase.buying(.once).applying(.approvedLater(.monthly)) == .buying(.once))
    }

    @Test("Stand des Abos: läuft, gekündigt, keins")
    func subscription() {
        let date = Date(timeIntervalSince1970: 1_800_000_000)
        #expect(!SupportSubscription.none.isActive)
        #expect(SupportSubscription.renewing(on: date).isActive)
        #expect(SupportSubscription.ending(on: date).isActive)
        #expect(SupportSubscription.none.date == nil)
        #expect(SupportSubscription.ending(on: date).date == date)
    }

    // MARK: - Erinnerung

    private let start = Date(timeIntervalSince1970: 1_796_000_000)
    private func days(_ n: Double) -> TimeInterval { n * 86_400 }

    @Test("das erste Mal 10 Tage nach dem ersten Start, ohne ersten Start nie")
    func reminderFirstTime() {
        let record = SupportReminderRecord(firstLaunch: start)
        #expect(!SupportReminder.isDue(at: start.addingTimeInterval(days(9.9)), record: record, subscriptionActive: false))
        #expect(SupportReminder.isDue(at: start.addingTimeInterval(days(10)), record: record, subscriptionActive: false))
        #expect(!SupportReminder.isDue(at: start.addingTimeInterval(days(400)), record: SupportReminderRecord(), subscriptionActive: false))
    }

    @Test("mit laufendem Abo nie")
    func reminderNeverWithSubscription() {
        let record = SupportReminderRecord(firstLaunch: start)
        #expect(!SupportReminder.isDue(at: start.addingTimeInterval(days(30)), record: record, subscriptionActive: true))
    }

    @Test("nach X oder Antippen 10 Tage Pause; fällig bleibt es bis dahin")
    func reminderAfterDismissal() {
        let dismissed = start.addingTimeInterval(days(12))
        let record = SupportReminderRecord(firstLaunch: start, lastDismissed: dismissed)
        #expect(!SupportReminder.isDue(at: dismissed.addingTimeInterval(days(9)), record: record, subscriptionActive: false))
        #expect(SupportReminder.isDue(at: dismissed.addingTimeInterval(days(10)), record: record, subscriptionActive: false))
        // Nicht weggeklickt: fällig über Tage.
        let open = SupportReminderRecord(firstLaunch: start)
        #expect(SupportReminder.isDue(at: start.addingTimeInterval(days(25)), record: open, subscriptionActive: false))
    }

    @Test("nach einer Zahlung 180 Tage Ruhe, danach wieder alle 10 Tage")
    func reminderAfterPayment() {
        let paid = start.addingTimeInterval(days(20))
        let record = SupportReminderRecord(firstLaunch: start, lastDismissed: start.addingTimeInterval(days(15)), lastPayment: paid)
        #expect(!SupportReminder.isDue(at: paid.addingTimeInterval(days(179)), record: record, subscriptionActive: false))
        #expect(SupportReminder.isDue(at: paid.addingTimeInterval(days(180)), record: record, subscriptionActive: false))
        var later = record
        later.lastDismissed = paid.addingTimeInterval(days(181))
        #expect(!SupportReminder.isDue(at: paid.addingTimeInterval(days(190)), record: later, subscriptionActive: false))
        #expect(SupportReminder.isDue(at: paid.addingTimeInterval(days(191)), record: later, subscriptionActive: false))
        #expect(SupportReminder.dueDate(for: record) == paid.addingTimeInterval(days(180)))
    }

    @Test("das Gemerkte übersteht Speichern und Laden")
    func reminderCodable() throws {
        let record = SupportReminderRecord(firstLaunch: start, lastDismissed: start.addingTimeInterval(5), lastPayment: nil)
        let decoded = try JSONDecoder().decode(SupportReminderRecord.self, from: JSONEncoder().encode(record))
        #expect(decoded == record)
    }
}

#endif
