# App Store – Datenschutz und Angaben zum Upload

Vorbereitet in Phase 11 und für die erste Beta am 14.11.2026 (ohne Konto). Eintragen lässt sich das erst in App Store Connect, wenn es das Entwicklerkonto gibt („Für die erste Beta“ in `docs/OPEN-QUESTIONS.md`). Den Ablauf bis zum Upload beschreibt der letzte Abschnitt, „Mit dem Konto“.

## App-Datenschutz: „Keine Daten erfasst“

In App Store Connect › App › App-Datenschutz gilt für diese App: **„Nein, wir erfassen keine Daten aus dieser App“** (Data Not Collected).

Apple versteht unter „erfassen“, dass Daten das Gerät so verlassen, dass der Anbieter oder seine Partner länger darauf zugreifen können, als es die Antwort auf eine Anfrage in Echtzeit braucht. Die App hat:

- keinen eigenen Server, kein Konto, keine Werbung, keine Analytics und keine Crash-Reporter von Dritten (`CLAUDE.md`);
- als einzigen fremden Code Adhan Swift, das auf dem Gerät rechnet und nichts sendet;
- Netz nur über Apple-Dienste: den Geocoder und die Ortssuche von MapKit.

| Datenart in App Store Connect | Was die App damit tut | Erfasst |
|---|---|---|
| Standort (genau und ungefähr) | Core Location „Beim Verwenden der App“ für Gebetszeiten und Qibla, angefragt mit drei Kilometern Genauigkeit (iOS kann genauer liefern). Der Ort bleibt auf dem Gerät (UserDefaults der App Group). Für den Stadtnamen gehen die Koordinaten an Apples Geocoder (`MKReverseGeocodingRequest`). | Nein: Die Koordinaten gehen nur an Apple und nur, um die Anfrage zu beantworten; beim Anbieter kommt nichts an. |
| Suchverlauf | Der Suchtext der Ortssuche geht an `MKLocalSearchCompleter` (Apple). | Nein, aus demselben Grund. |
| Nutzerinhalte und sonstige Daten | Zahlen des Nachholens, Einstellungen, gespeicherte Städte, Glocken | Nein: nur in den UserDefaults auf dem Gerät. |
| Käufe (seit Phase 24; in Version 1.0 ausgeblendet, Phase 26) | Einmalige und monatliche Unterstützung über StoreKit 2. Die App prüft die Transaktion auf dem Gerät und merkt sich in den UserDefaults der App, ob ein Abo läuft und wann zuletzt bezahlt wurde (Dank und Erinnerung). Version 1.0 bietet keine Käufe an und fragt StoreKit nicht. | Nein: Kauf und Zahlung laufen bei Apple; beim Anbieter kommt nichts an außer Apples Umsatzberichten ohne Personenbezug. |
| Kennungen, Nutzungsdaten, Diagnose, Kontaktdaten, Gesundheit, Finanzen | – | Nein: Die App hat nichts davon. |

**Tracking:** nein. Das Manifest sagt `NSPrivacyTracking = false` und nennt keine Tracking-Domains.

**Vor dem Eintragen zu prüfen:** ob Apple die Anfragen an den Geocoder und die Ortssuche von MapKit beim Anbieter als „erfasst“ ansieht. Nach Apples Definition werden Daten, die nur zur Antwort an Apple gehen, nicht beim Anbieter erfasst. Die Seite „Datenschutz“ in der App (`PAGES.privacy`) sagt dasselbe: „Diese App erhebt keine Daten.“

## Datenschutz-Manifest

| Datei | Inhalt |
|---|---|
| `App/PrivacyInfo.xcprivacy` | kein Tracking, keine erfassten Datentypen; UserDefaults mit den Gründen `CA92.1` (eigene Daten der App, das Nachholen) und `1C8F.1` (App Group: Einstellungen, Stand für Widgets und Live-Aktivität) |
| `Widgets/PrivacyInfo.xcprivacy` | dasselbe, nur `1C8F.1`: Die Extension liest den Stand der App aus der App Group |

Beide liegen in den Ressourcen ihres Targets (XcodeGen nimmt sie aus `App/` und `Widgets/`).

Weitere Schnittstellen, für die Apple einen Grund verlangt – Zeitstempel von Dateien, Laufzeit des Systems, freier Speicher, aktive Tastaturen –, nutzt die App nicht (Codesuche in Phase 11). Adhan Swift steht nicht auf Apples Liste der SDKs, die ein eigenes Manifest brauchen.

## Datenschutzerklärung

Für den App Store Pflicht, für TestFlight mit externen Testern ebenfalls. Der Text liegt in `docs/DATENSCHUTZ.md` (Deutsch, maßgeblich) und `docs/PRIVACY.md` (Englisch), geschrieben am 14.11.2026 auf Grundlage der Seite „Datenschutz“ in der App (`PAGES.privacy`) und dieser Datei, genauer gefasst nach dem Code: was auf dem Gerät bleibt, Standort und Ortssuche über MapKit, Mitteilungen, Widgets und Live-Aktivität ohne Server, Teilen und Links, was Apple erhebt, was TestFlight an den Anbieter gibt, die Rechte nach der DSGVO.

- **Adresse:** seit dem 12.12.2026 auf vaqt.online – `https://vaqt.online/datenschutz` (Deutsch) und `https://vaqt.online/privacy` (Englisch); die Dateien in `docs/` sind die Vorlage der Seiten. Bis dahin lagen sie auf GitHub (entschieden am 14.11.2026). In App Store Connect gehört die deutsche Adresse zur deutschen Lokalisierung, die englische zur englischen.
- **Version 1.0 ohne Käufe (entschieden am 14.12.2026, „Absatz raus“):** Der Abschnitt „Unterstützen (In-App-Kauf)“ und der Halbsatz zum Kauf im „Kurz gesagt“ sind für 1.0 aus `docs/DATENSCHUTZ.md` und `docs/PRIVACY.md` entfernt, „Stand“ 14.12.2026; der Abschnitt zu TestFlight bleibt. Er kommt mit der Version zurück, die die Unterstützung bringt (Text in der Git-Geschichte). Die Seiten auf vaqt.online zieht der Betreiber der Website nach.
- **Vor dem Veröffentlichen ausfüllen:** den Verantwortlichen (Name, Anschrift, E-Mail) und wie lange die Angaben aus TestFlight aufbewahrt werden; beides steht als `TODO(placeholder)` im Text. Danach den Text prüfen lassen.
- **Genauer als die Seite in der App:** Die Seite „Datenschutz“ sagt wie im Prototyp: „Dein Standort wird nur auf diesem Gerät zur Berechnung verwendet und verlässt es nie.“ Für den Stadtnamen gehen die Koordinaten aber an Apple, ebenso der Suchtext der Ortssuche. Die Erklärung sagt das so; der Text in der App ist eine Frage für den App Store (`docs/OPEN-QUESTIONS.md`, „Vor dem App Store“).

## In-App-Käufe: Unterstützen (Phase 24, Spec § 15)

**Version 1.0 ohne In-App-Käufe** (Phase 26, Spec § 15.6). Entscheidung des Nutzers am 08.12.2026: 1.0 ohne Käufe, die Unterstützung kommt später. Ein Schalter in der App (`SupportAvailability.isOffered = false`) blendet sie aus; die App fragt StoreKit nicht. Für 1.0 gilt deshalb:

- **Produkte nicht anlegen**, auch nicht mit `scripts/asc-support-products`; keine Käufe zur Prüfung einreichen, den Hinweis für die Prüfung der Käufe (unten) nicht eintragen.
- **Seite „Unterstützen“ ohne Geld** (Phase 26, Teil D): In 1.0 bittet die App nur ums Teilen und verlinkt Website und Instagram; kein Wort zu Geld. Sie darf auf Bildschirmfotos erscheinen.
- **Store-Texte ohne Unterstützung:** Beschreibung, Untertitel, Werbetext, „Neu in dieser Version“ und Bildschirmfotos nennen weder die Unterstützung noch Käufe, kein Bild der Seite „Unterstützen“. „Kostenlos“ bleibt.
- **Händlerstatus nach dem Digital Services Act:** für 1.0 „kein Händler“. Das trägt der Nutzer selbst in App Store Connect ein. Die Händlerangaben im Abschnitt „Impressum und Support-URL“ gelten erst, wenn eine Version Käufe bringt.
- **Nutzungsbedingungen:** Ohne Abo braucht die Beschreibung keinen Link zur EULA.
- **„App weiterempfehlen“** steht nur auf der Seite „Unterstützen“ und ist in 1.0 nicht zu sehen; `APP_STORE_URL` kann trotzdem auf die Seite der App zeigen, für später.
- **Später:** `isOffered = true` (eine Zeile, `Features/Support/SupportAvailability.swift`), dann gilt alles in diesem Abschnitt wieder.

Was folgt, gilt für die Version, die die Unterstützung bringt.

Entschieden am 24.11., 27.11. und 01.12.2026 (Plan „Phase 24“). Die Käufe schalten nichts frei; das Abo bekommt als Dank das Abzeichen „Unterstützer“, ein goldenes Herz auf der Zeiten-Seite und ein goldenes App-Icon (Richtlinie 3.1.2 (a) und (c)). Vertrag „Paid Apps“ vom Nutzer am 01.12.2026 abgeschickt.

| | Produkt-ID | Typ | Preis |
|---|---|---|---|
| Einmalig, 49 Stufen | `de.mehmetyilmaz.gebetszeiten.support.once.<Cent>`, vierstellig mit führender Null: `.0099` bis `.999999` | Verbrauchsartikel | 0,99 € bis 9 999,99 €: bis 9,99 € in 1-€-Schritten, dann 5 € bis 49,99 €, 10 € bis 99,99 €, 50 € bis 499,99 €, 100 € bis 999,99 €, 500 € bis 4 999,99 €, 1 000 € bis 9 999,99 € |
| Monatlich | `de.mehmetyilmaz.gebetszeiten.support.monthly` | Abo mit automatischer Verlängerung, 1 Monat, Gruppe „Unterstützung“ | 1,99 € |

- **Für jedes Produkt:** Familienfreigabe aus, Steuerkategorie wie die App. Anzeigename „Einmalige Unterstützung“ bzw. „Monatliche Unterstützung“ mit kurzer Beschreibung in den Sprachen, die App Store Connect kennt (Entwurf DE/EN/TR wie in `App/Support.storekit`). Für die Prüfung je ein Bildschirmfoto der Seite „Unterstützen“ (`-debugTab support -debugSupport amounts`) und der Hinweis unten.
- **Hohe Preise:** Die 13 Stufen ab 1 499,99 € brauchen Apples Freigabe hoher Preispunkte; den Antrag stellt der Nutzer. Die App zeigt nur die Stufen, die der App Store liefert, und kommt ohne sie aus (Plus endet dann bei 999,99 €).
- **Anlegen:** mit dem Skript für App Store Connect (API-Schlüssel des Nutzers, die Datei `.p8` außerhalb des Repos); zuerst nur die Liste, angelegt wird erst nach seinem Go. Die IDs sind danach endgültig.
- **In welchen Ländern die Käufe erscheinen:** offen bis zum Anlegen (`docs/OPEN-QUESTIONS.md`, „Vor dem App Store“: Länder, in denen Apple die Umsatzsteuer nicht selbst abführt).
- **Nutzungsbedingungen:** Apples Standard-EULA (entschieden am 01.12.2026). Die App verlinkt sie unter „Monatlich unterstützen“ (`AppInfo.termsOfUseURL`) und die Datenschutzerklärung (`PRIVACY_POLICY_URL`, deutsch `PRIVACY_POLICY_URL_DE` in `project.yml`). Für Abos verlangt Apple beide Links auch im App Store: die Datenschutzerklärung im Feld dafür, die EULA in der Beschreibung oder im Feld „Lizenzvereinbarung“ (Schedule 2, 3.8 (b)).
- **Store-Text:** „kostenlos“ statt „gemeinnützig“ (Spec § 15.5), auch in Beschreibung, Untertitel und TestFlight-Texten; die Unterstützung nie „Spende“ nennen.
- **Testen:** In Xcode mit `App/Support.storekit` (Schema „Gebetszeiten“, Ausführen); ohne App Store mit `-debugSupport`. Am Gerät in der Sandbox, sobald der Vertrag aktiv ist und die Produkte angelegt sind; mit dem Sandbox-Account meldet sich der Nutzer selbst an.

### Hinweis für die Prüfung der Käufe

```text
Vaqt is free; nothing in the app is locked. Settings › Support Vaqt offers voluntary support: a one-time purchase in fixed amounts (consumables, minus and plus step through the tiers, starting at €2.99) and a monthly subscription of €1.99. The purchases unlock no features. As a thank-you, subscribers get a "Supporter" badge, a golden heart in the top bar of the Prayers tab and an optional golden app icon (Settings › Style). Without a subscription, a small banner on the Times page reminds people every 10 days that they can support the app; it can be closed and never appears while a subscription is active. Restore Purchases and the subscription terms with links to the Terms of Use (Apple's standard EULA) and the Privacy Policy are on the same page.
```

## Impressum und Support-URL (Phase 25, Spec § 16)

Ab 1.0 braucht Vaqt ein Impressum nach § 5 DDG, weil die App Käufe anbietet (Recherche und Entscheidungen vom 01.12.2026, `docs/OPEN-QUESTIONS.md`, „Impressum“). Version 1.0 kommt ohne Käufe (Phase 26); das Impressum bleibt in der App und auf der Store-Seite. In der App steht es unter Einstellungen › Über › Impressum, im Netz in `docs/IMPRESSUM.md`, beide mit denselben Angaben.

- **Marketing-URL** der App-Store-Seite, Deutsch und Englisch: `https://vaqt.online` (Phase 26, Spec § 17) – dieselbe Adresse wie die Zeile „Website“ unter Einstellungen › Über. Die Seite darf, solange die App auf sie verlinkt, keine Bezahlung und keinen Aufruf zum Unterstützen außerhalb der In-App-Käufe enthalten (Regel 3.1.1); kommt so etwas dazu, den Link in der App vorher neu prüfen.
- **Support-URL** der App-Store-Seite, Deutsch und Englisch: `https://vaqt.online/impressum` (seit dem 12.12.2026; die Vorlage ist `docs/IMPRESSUM.md`, bis dahin auf GitHub online). Die Seite muss vor dem Release online sein.
- **Beschreibung:** als letzte Zeile die Adresse des Impressums.
  - Deutsch: `Impressum: https://vaqt.online/impressum`
  - Englisch: `Legal notice (Impressum): https://vaqt.online/impressum`
- **Händlerangaben** nach dem Digital Services Act (Status „Händler“): dieselbe Anschrift, Telefonnummer und E-Mail wie im Impressum. Für Version 1.0 ohne Käufe gilt „kein Händler“ (Phase 26, oben unter „In-App-Käufe“); die Angaben hier erst mit der Version, die Käufe bringt. Sie trägt der Inhaber selbst in App Store Connect ein; Apple prüft Telefon und E-Mail mit Codes.
- **Ändert sich eine Angabe,** ändern sich die App (`Imprint`), der Prototyp (`IMPRINT`), `docs/IMPRESSUM.md` und die Händlerangaben zusammen.

## App Store: Version 1.0 (9)

Eingereicht am 14.12.2026 mit manueller Freigabe (Entscheidungen vom 27.11. und 08.12.2026: 1.0 (9), Store-Name „Vaqt – Prayer Time & Verse“ auf Deutsch und Englisch, 1.0 ohne Käufe). Die Texte hat der Nutzer am 14.12.2026 per Auswahl freigegeben („So eintragen“). Grundlage war die Beta-Beschreibung (unten). Sie sagen „kostenlos, werbefrei, ohne Tracking“, nennen weder Unterstützung noch Kauf oder Spende und enden mit der Zeile zum Impressum (oben). App Store Connect lehnt das Zeichen ʿ (U+02BF) in der Beschreibung ab („invalid characters“); dort steht deshalb „Rak'at“ bzw. „rak'ahs“.

**Hauptsprache English (U.S.)** (entschieden am 14.12.2026, „Englisch Haupt, plus Deutsch“): Länder ohne passende Sprachfassung zeigen die Hauptsprache; vorher war es Deutsch. Deutsch bleibt als zweite Fassung.

| Feld in App Store Connect | Eintrag |
|---|---|
| Support-URL (DE, EN) | https://vaqt.online/impressum |
| Marketing-URL (DE, EN) | https://vaqt.online |
| Datenschutz-URL | EN https://vaqt.online/privacy, DE https://vaqt.online/datenschutz |
| Copyright | 2026 Mehmet Zahit Yilmaz |
| Kategorie | Lifestyle, zweite Kategorie Reference (Annahme) |
| Altersfreigabe | 4+ (Fragebogen überall „Nein“/„None“, keine Kinder-Kategorie) |
| App-Datenschutz | „Data Not Collected“, veröffentlicht am 14.12.2026 auf das ausdrückliche Ja des Inhabers |
| Inhaltsrechte | fremde Inhalte ja, Rechte vorhanden (Verse, Adhan, Schriften; `docs/THIRD-PARTY.md`); auf das ausdrückliche Ja des Inhabers eingetragen |
| Preis | kostenlos (Basis USA, 0,00) |
| Länder | 174, alle außer China (Festland, fehlende ICP-Nummer); Malaysia und Indonesien dabei (Option A aus der Recherche vom 01.12.2026, Annahme); künftige Länder automatisch |
| Mac mit Apple-Chip | aus (entschieden am 14.12.2026, „Mac aus“: auf dem Mac nicht getestet); Vision Pro meldet „not compatible“ |
| Freigabe | manuell |
| Händlerstatus (DSA) | „I'm not a trader“, für das ganze Konto unter Business, auf das ausdrückliche Ja des Inhabers |
| DAC7 (Business) | „Do any of your apps provide personal services?“ – No; ohne diese Angabe nimmt App Store Connect neue Apps nicht zur Prüfung an |
| Prüfkontakt | Name und Telefon wie in TestFlight, E-Mail mail@vaqt.online |
| TestFlight | Feedback- und Kontaktadresse mail@vaqt.online, Datenschutz- und Marketing-URL auf vaqt.online (14.12.2026) |

### Deutsch

| Feld | Inhalt | Zeichen |
|---|---|---|
| Name | Vaqt – Prayer Time & Verse | 26 |
| Untertitel | Gebetszeiten, Qibla & Adhan | 27 |
| Werbetext | Kostenlos, werbefrei, ohne Tracking: Gebetszeiten für deinen Ort, Qibla-Kompass, Adhan, ein Vers am Tag und Nachholen – auf iPhone und Apple Watch. | 147 |
| Schlüsselwörter | `Gebetszeiten,Namaz,Salah,Qibla,Kibla,Adhan,Ezan,Gebet,Islam,Muslim,Koran,Vakit,Kaaba,Hijri,Kaza,Fajr` | 100 |

Beschreibung (1963 Zeichen):

```text
Vaqt zeigt dir die fünf täglichen Gebetszeiten – kostenlos, werbefrei, ohne Tracking und ohne Konto. Die App rechnet die Zeiten auf deinem iPhone, für deinen Standort oder eine Stadt, die du wählst.

GEBETSZEITEN
• Tagesbogen mit Countdown zum nächsten Gebet, Sonnenaufgang und Verbotszeiten
• Berechnungsmethoden für viele Länder, Asr nach Hanafi oder Standard, Regeln für hohe Breiten und Korrekturen je Gebet
• Verbotszeiten nach deiner Rechtsschule
• Die Zeiten anderer Tage, dazu das Datum nach dem Hidschra-Kalender

QIBLA
• Kompass mit der Richtung zur Kaaba – er zeigt dir, wann du richtig ausgerichtet bist

ANLEITUNG
• Zu jedem Gebet die Rak'at und die Formeln auf Arabisch und in Umschrift
• „Gebet Schritt für Schritt“ begleitet dich durch ein ganzes Gebet

VERS DES TAGES
• Jeden Tag ein Vers aus dem Koran, auf Arabisch und in deiner Sprache – zum Teilen und Kopieren

NACHHOLEN
• Behalte im Blick, welche Gebete du nachholst, mit Tagesplan und einem Rechner für versäumte Zeiträume

MITTEILUNGEN UND WECKER
• Zu jedem Gebet eine Mitteilung mit Adhan, Systemton oder still, auf Wunsch mit Erinnerung vorher
• Wecker zu Fadschr, der auch im Stummmodus und bei Fokus klingelt
• Live-Aktivität zum nächsten Gebet auf dem Sperrbildschirm und in der Dynamic Island

WIDGETS, CARPLAY UND APPLE WATCH
• Widgets für Home- und Sperrbildschirm, StandBy und CarPlay
• Eine App für die Apple Watch mit den Zeiten des Tages und der Qibla

DEINE APP
• 24 Grundfarben, hell und dunkel, auf Wunsch auch das App-Icon in deiner Farbe
• 16 Sprachen: Deutsch, Türkisch, Englisch, Spanisch, Französisch, Niederländisch, Bosnisch, Albanisch, Arabisch, Urdu, Indonesisch, Malaiisch, Bengali, Persisch, Russisch und Italienisch

DATENSCHUTZ
Vaqt erhebt keine Daten: kein Konto, keine Werbung, keine Analyse-Tools. Einstellungen und Nachholen bleiben auf deinem Gerät. Für den Ortsnamen und die Ortssuche nutzt die App Apple Karten.

Impressum: https://vaqt.online/impressum
```

### Englisch (U.S., Hauptsprache)

| Feld | Inhalt | Zeichen |
|---|---|---|
| Name | Vaqt – Prayer Time & Verse | 26 |
| Untertitel | Qibla, Adhan & Salah Guide | 26 |
| Werbetext | Free, ad-free, no tracking: prayer times for where you are, a Qibla compass, the adhan, a verse a day and qada tracking – on iPhone and Apple Watch. | 148 |
| Schlüsselwörter | `salah,salat,namaz,qibla,adhan,azan,athan,muslim,islam,quran,fajr,qada,kaaba,hijri,compass,mosque` | 96 |

Beschreibung (1837 Zeichen):

```text
Vaqt shows you the five daily prayer times – free, ad-free, no tracking and no account. The app calculates the times on your iPhone, for your location or a city you choose.

PRAYER TIMES
• A day arc with a countdown to the next prayer, sunrise and the makruh times
• Calculation methods for many countries, Asr by Hanafi or standard, high-latitude rules and adjustments per prayer
• Makruh times according to your madhab
• The times of other days, with the Hijri date

QIBLA
• A compass pointing to the Kaaba that tells you when you are facing the right way

PRAYER GUIDE
• The rak'ahs and recitations of every prayer in Arabic and transliteration
• “Prayer step by step” walks you through a whole prayer

VERSE OF THE DAY
• A verse from the Quran every day, in Arabic and your language – to share and copy

QADA
• Keep track of the prayers you are making up, with a daily plan and a calculator for missed periods

NOTIFICATIONS AND ALARM
• A notification for every prayer with the adhan, a system sound or silent, plus an optional reminder before
• A Fajr alarm that rings even in silent mode and with Focus on
• A Live Activity for the next prayer on the Lock Screen and in the Dynamic Island

WIDGETS, CARPLAY AND APPLE WATCH
• Widgets for the Home Screen, Lock Screen, StandBy and CarPlay
• An Apple Watch app with today’s times and the Qibla

MAKE IT YOURS
• 24 accent colours, light and dark, and the app icon in your colour if you like
• 16 languages: German, Turkish, English, Spanish, French, Dutch, Bosnian, Albanian, Arabic, Urdu, Indonesian, Malay, Bengali, Persian, Russian and Italian

PRIVACY
Vaqt collects no data: no account, no ads, no analytics. Your settings and qada progress stay on your device. For the city name and the city search the app uses Apple Maps.

Legal notice (Impressum): https://vaqt.online/impressum
```

**Stand:** Am 14.12.2026 um 17:32 (laut App Store Connect) zur Prüfung eingereicht, auf das ausdrückliche Ja des Nutzers („Ja, jetzt einreichen“) nach Durchsicht von Texten und Bildern. Status „Waiting for Review“, Freigabe danach manuell.

**Hochladen der Bilder:** Der Browser in der Claude-App kann keine Dateien hochladen, und App Store Connect lässt Seiten nicht auf lokale Adressen zugreifen. Hochgeladen über das Playwright-Plugin in Chrome (Anmeldung durch den Nutzer); es nimmt nur Dateien aus dem Projektordner (`.playwright-mcp/`, danach gelöscht). Jede Gruppe per „Upload“, die Reihenfolge folgt der Dateiliste; App Store Connect übernimmt die Bilder der Größe medium für alle iPhone-Größen.

### Bildschirmfotos und App-Vorschau

- **Pflichtgröße:** In App Store Connect (Stand 14.12.2026) ist nicht 6,9″ Pflicht, sondern „iPhone with Dynamic Island (medium display)“ (6,1″/6,3″: 1206 × 2622 oder 1179 × 2556); größere Geräte zeigen diese Bilder skaliert. Die Store-Bilder sind dafür mit `sips -z 2622 1206` aus 1320 × 2868 verkleinert (Seitenverhältnis weicht um 0,07 % ab).
- **Apple Watch:** Weil die App eine Uhr-App hat, braucht es Bilder der Uhr (416 × 496 u. a.). Je Sprache zwei aus dem Simulator Apple Watch Series 12 (46 mm): `-debugFixtureTimes -debugDate 2026-11-10 -debugTime 14:25 -debugTab today` und `-debugTab qibla -debugQiblaHeading 137`; vor jedem Start `simctl terminate`, sonst bleibt die Seite stehen. Die Uhrzeit oben lässt sich im Uhr-Simulator nicht festlegen (`status_bar` geht nicht), deshalb keine Seite „Jetzt“ mit Countdown. Alphakanal per JPEG/PNG-Umwandlung entfernt.
- **Vorlage 6,9″ (1320 × 2868), Deutsch und Englisch:** je 10 Bilder mit Überschrift aus den Store-Bildern des Nutzers vom 30.11.2026 (`DE.zip`, `EN.zip`, nicht im Repo), in ihrer Reihenfolge 01–10: Zeiten, Qibla, Schritt für Schritt, Anleitung, Nachholen, Vers, Wecker zu Fadschr, Stil, Berechnungsmethode, Zeiten nachts. Freigegeben am 14.12.2026 („Deine 10 + Videos“). Keine Seite mit Geld; nur das schlichte Herz oben links aus Phase 26 fehlt auf den Bildern.
- **App-Vorschau:** je ein Video, 886 × 1920, H.264, 30 fps, 21,4 s, Stereo-Ton; passt auch in den Platz für 6,1″/6,3″ (`3_App_Vorschau_Video_iPhone.zip`, nicht im Repo).
- **Ersatz aus dem Simulator:** Mit `-debugSkipOnboarding -debugFixtureTimes -debugDate 2026-11-10 -debugTime 14:25 -debugCity berlin` und `-debugTab today|qibla|verses|qada|style`, `-debugQiblaHeading 137`, `-debugWalk dhuhr -debugWalkStep 1` auf dem iPhone 18 Pro Max entstehen Bilder in 1320 × 2868. Nach dem Start bis zu zehn Sekunden warten; vorher ist der Bildschirm leer.

### Hinweise für die Prüfung (App Review)

```text
No account or sign-in is needed. Location access is optional: without it, choose a city in the city sheet that opens on the Prayers tab. Prayer times are calculated on the device with the Adhan library; notifications are local (bell icon next to each prayer). A Live Activity starts 30 minutes before each prayer (Settings › Live Activity). The optional Fajr alarm uses AlarmKit (Settings › Fajr Alarm). The Apple Watch app shows today's times and the Qibla; open the iPhone app once first. The app has no server, no in-app purchases and no ads, and collects no data; it only uses Apple's MapKit for the city name and the city search. Third-party content: the Arabic Quran text from Tanzil (CC BY 3.0), short excerpts of published verse translations used with the permission of the rights holders, one adhan recording (CC BY) and the Amiri fonts (SIL OFL 1.1); sources and licences are listed in Settings › About › Licences.
```

## Exportkontrolle

`ITSAppUsesNonExemptEncryption = NO` steht seit dem 14.11.2026 in der Info.plist der App (`project.yml`). Die App verschlüsselt nicht selbst – keine Kryptografie im Code, auch nicht in Adhan Swift – und geht nur über MapKit ins Netz, mit dem HTTPS des Systems. Damit fragt App Store Connect beim Upload nicht mehr nach der Exportkontrolle.

## Archiv

`make archive` baut das Release-Archiv ohne Signatur und prüft es mit `scripts/check-archive` (README, Abschnitt „App Store“). Stand 14.11.2026: in Ordnung, mit Hinweisen nur auf die Platzhalter (Bundle-ID, App Group, Link „Quellcode“) und die fehlende Signatur. Bis Build 0.1.0 (6) hatte die App das Platzhalter-Icon (`App/Assets.xcassets/AppIcon.appiconset`, erzeugt von `scripts/app-icon.swift`). Seit der Golden Beta 0.9.1 (Phase 20) ist es das endgültige Icon `App/AppIcon.icon` mit 23 alternativen Icons der Grundfarben (`App/AlternateIcons/`); `scripts/check-archive` prüft das helle Bild ohne Alphakanal und die alternativen Icons in Info.plist und `Assets.car`.

Beim ersten Release-Archiv fiel auf: App und Extension waren als iPhone- und iPad-App gebaut, weil XcodeGen an iOS-Targets „1,2“ setzt. Mit nur Hochformat hätte Apple den Upload abgelehnt (iPad-Multitasking verlangt alle vier Ausrichtungen), und App Store Connect hätte iPad-Bilder verlangt. Seitdem steht „1“ an beiden Targets.

## TestFlight

Einzutragen in App Store Connect › TestFlight › Testinformationen, auf Deutsch und Englisch (entschieden am 14.11.2026: „Deutsch und Englisch“). Apple nennt für „Was testen“ keine Höchstlänge; nach einem [Beitrag im Entwicklerforum](https://developer.apple.com/forums/thread/810627) erschienen Texte über etwa 2 KB bei den Testern nicht. Alle Texte hier bleiben deshalb unter 1 000 Zeichen.

| Feld | Inhalt |
|---|---|
| Beta-Beschreibung (Beta App Description) | unten, Pflicht |
| Feedback-E-Mail | die Adresse aus der Datenschutzerklärung (eingetragen am 16.11.2026); sie ist auch die Antwortadresse der Einladungen. Seit dem 12.12.2026 mail@vaqt.online (Phase 26, Teil C) – in App Store Connect selbst umstellen |
| Marketing-URL | `https://vaqt.online` (seit Phase 26, wie die Zeile „Website“ in der App) |
| Datenschutzrichtlinie (URL) | `https://vaqt.online/datenschutz` bzw. `https://vaqt.online/privacy` (seit dem 12.12.2026, oben) |
| Was testen (What to Test) | je Build, unten |
| Beta-App-Prüfung: Kontakt | Name, Telefon und E-Mail für Rückfragen von Apple, eingetragen am 16.11.2026 (die Telefonnummer steht nur in App Store Connect) |
| Beta-App-Prüfung: Anmeldung erforderlich | nein, die App hat kein Konto |
| Beta-App-Prüfung: Hinweise | unten, auf Englisch für Apple |
| Lizenzvereinbarung | die Standardvereinbarung von Apple |
| Exportkontrolle | beantwortet die Info.plist (oben) |

### Beta-Beschreibung

Stand 26.11.2026, Golden Beta 0.9.1: Auf die Frage, ob die Beschreibung angepasst werden soll, hat der Nutzer „Wie im Entwurf“ gewählt. Seitdem heißt es „Golden Beta vor dem Release“ statt „erste Beta“, das App-Symbol ist nicht mehr vorläufig, und bei den Widgets stehen StandBy und CarPlay. So in App Store Connect eingetragen und nach dem Neuladen bestätigt (Deutsch 1043, Englisch 995 Zeichen).

Deutsch:

```text
Vaqt ist eine gemeinnützige App für die fünf täglichen Gebete – werbefrei, ohne Tracking und ohne Konto. Sie rechnet die Zeiten auf dem iPhone, für deinen Standort oder eine gewählte Stadt, und zeigt sie als Tagesbogen mit Countdown. Dazu kommen die Qibla-Richtung mit Kompass, eine Anleitung zu jedem Gebet, ein Vers des Tages und eine Übersicht zum Nachholen. Mitteilungen mit Adhan, Widgets für Home- und Sperrbildschirm, StandBy und CarPlay und eine Live-Aktivität zum nächsten Gebet sind dabei; auf dem iPhone Duo nutzt die App beide Hälften. Sprachen: Deutsch, Türkisch, Englisch, Spanisch, Französisch, Niederländisch, Bosnisch, Albanisch, Arabisch, Urdu, Indonesisch, Malaiisch, Bengali, Persisch, Russisch und Italienisch.

Dies ist die Golden Beta vor dem Release. Einige Inhalte sind noch vorläufig: die Auswahl der Vers-Übersetzungen und die einzelne Adhan-Aufnahme. Die Texte der Anleitung und der Verbotszeiten hat noch niemand fachlich geprüft, und die Sprachen ab Französisch sind Entwürfe, die noch Muttersprachler durchsehen.
```

Englisch:

```text
Vaqt is a non-profit app for the five daily prayers – no ads, no tracking, no account. It calculates the times on your iPhone, for your location or a city you choose, and shows them as a day arc with a countdown. It also has the Qibla direction with a compass, a guide to each prayer, a verse of the day and an overview for making up missed prayers. Notifications with the adhan, widgets for the Home Screen, Lock Screen, StandBy and CarPlay and a Live Activity for the next prayer are included; on iPhone Duo the app uses both halves. Languages: German, Turkish, English, Spanish, French, Dutch, Bosnian, Albanian, Arabic, Urdu, Indonesian, Malay, Bengali, Persian, Russian and Italian.

This is the golden beta before the release. Some content is still provisional: the selection of verse translations and the single adhan recording. Nobody has reviewed the guide and makruh texts for religious accuracy yet, and the languages from French on are drafts that native speakers have yet to review.
```

### Was testen – Build 0.9.1 (8)

Nachtrag zu Phase 20: eigene Symbole statt SF Symbols im Icon. Auf die Frage nach dem Text hat der Nutzer am 26.11.2026 die kurze Fassung gewählt („Kurz“; die ausführliche mit allem seit Build 7 war die Empfehlung). Deutsch 441, Englisch 453 Zeichen. Am 26.11.2026 so in App Store Connect eingetragen; beim Zuordnen zu „Extern“ waren beide Texte vorbelegt.

Deutsch:

```text
Golden Beta 0.9.1 – Build 8: Das App-Icon hat eigene Symbole statt Apples SF Symbols (gleiche Motive, neu gezeichnet), in allen 24 Grundfarben und im kleinen Zeichen in App, Widgets und Live-Aktivität. Zeigt der Home-Bildschirm noch das alte Icon, das iPhone einmal neu starten. Sonst wie Build 7. Bitte vor allem das Icon ansehen: hell, dunkel, klar, getönt und in deiner Grundfarbe. Feedback am besten mit Screenshot direkt aus TestFlight.
```

Englisch:

```text
Golden Beta 0.9.1 – build 8: the app icon has its own symbols instead of Apple's SF Symbols (same motifs, newly drawn), in all 24 accent colors and in the small mark in the app, widgets and Live Activity. If your Home Screen still shows the old icon, restart the iPhone once. Otherwise as in build 7. Please look at the icon in particular: light, dark, clear, tinted and in your accent color. Feedback ideally with a screenshot straight from TestFlight.
```

### Was testen – Build 0.9.1 (7)

Golden Beta 0.9.1 mit Phase 19 (CarPlay-Widgets, StandBy und Live-Aktivität „klein“), Phase 20 (App-Icon) und dem Hotfix aus Build 6. Am 26.11.2026 so in App Store Connect eingetragen, nach „Passt, eintragen“ des Nutzers, und nach dem Neuladen bestätigt; Deutsch 1635, Englisch 1618 Zeichen. „Bekannt“ ohne das Symbol, weil das Icon jetzt endgültig ist. Beim Zuordnen zu „Extern“ waren beide Texte vorbelegt.

Deutsch:

```text
Golden Beta 0.9.1 – neu in Build 7:
– Neues App-Icon: der Tagesbogen mit Glas-Linse, hell und dunkel. Unter Einstellungen › Stil der Schalter „App-Icon in der Grundfarbe“: Das Icon wechselt, wenn du die Seite verlässt; iOS bestätigt mit einem Hinweis.
– Neues kleines Widget mit dem Tagesbogen und den Verbotszeiten.
– StandBy und CarPlay: Die kleinen Widgets zeigen dort das nächste Gebet mit großer Uhrzeit. Die Live-Aktivität hat eine eigene Ansicht für CarPlay und den Smart Stack der Apple Watch.
– Behoben: Absturz beim Teilen („App weiterempfehlen“, Vers teilen) mit einer anderen Grundfarbe als Petrol (bei Intern schon in Build 6).
Bitte besonders prüfen: Wie wirkt das Icon auf deinem Home-Bildschirm (hell, dunkel, klar, getönt) und in deiner Grundfarbe? Sind Widgets und Live-Aktivität in StandBy, im Auto oder auf der Uhr gut lesbar? Klappt Teilen mit deiner Grundfarbe?

Außerdem im Alltag prüfen:
– Stimmen die Gebetszeiten für deinen Ort (Vergleich mit Moschee oder Kalender; Methode und Minuten in den Einstellungen)?
– Kommen Mitteilungen und Wecker pünktlich, auch bei gesperrtem iPhone, im Stummmodus und bei Fokus?
– Stimmen Widgets und Live-Aktivität (ab 30 Minuten vor jedem Gebet)?
– Zeigt der Qibla-Kompass ruhig in die richtige Richtung?
– Unverständlich, abgeschnitten oder falsch übersetzt? Arabisch, Urdu und Persisch laufen von rechts nach links.
Bekannt: Anleitung und Verbotszeiten-Texte fachlich ungeprüft; Sprachen ab Französisch sind Entwürfe; Vers-Ausschnitte noch von niemandem mit Muttersprache gelesen; der Adhan hat keine Fadschr-Fassung.
Feedback am besten mit Screenshot direkt aus TestFlight.
```

Englisch:

```text
Golden Beta 0.9.1 – new in build 7:
– New app icon: the day arc with a glass lens, light and dark. Under Settings › Style, the switch "App Icon in Accent Color": the icon changes when you leave the page; iOS confirms with a notice.
– New small widget with the day arc and the makruh times.
– StandBy and CarPlay: the small widgets show the next prayer with a large time there. The Live Activity has its own view for CarPlay and the Smart Stack on Apple Watch.
– Fixed: crash when sharing ("Recommend the App", sharing a verse) with an accent color other than Teal (already in build 6 for Intern).
Please check in particular: How does the icon look on your Home Screen (light, dark, clear, tinted) and in your accent color? Are widgets and the Live Activity readable in StandBy, in the car or on the watch? Does sharing work with your accent color?

Also check in everyday life:
– Are the prayer times right for your location (compare with your mosque or calendar; method and minutes in Settings)?
– Do notifications and the alarm arrive on time, also with the iPhone locked, in silent mode and with a Focus on?
– Are widgets and Live Activity (from 30 minutes before each prayer) right?
– Does the Qibla compass point the right way, without jitter?
– Anything unclear, cut off or mistranslated? Arabic, Urdu and Persian run right to left.
Known: the guide and the makruh texts are not reviewed for religious accuracy yet; the languages from French on are drafts; nobody who speaks the language has read the verse excerpts yet; the adhan has no Fajr version.
Feedback ideally with a screenshot straight from TestFlight.
```

### Was testen – Build 0.1.0 (6)

Hotfix nach Build 5 (`ba8782c`): Absturz beim Teilen mit einer anderen Grundfarbe als Petrol. Am 26.11.2026 so in App Store Connect eingetragen, nach „Passt, eintragen“ des Nutzers; Deutsch 1482, Englisch 1481 Zeichen. Der Rest wie bei Build 5, „Neu in Build 5“ zu einer Zeile gekürzt.

Deutsch:

```text
Neu in Build 6:
– Behoben: Die App stürzte beim Teilen ab („App weiterempfehlen“ unter Unterstützen und „Teilen“ beim Vers des Tages), wenn unter Stil eine andere Grundfarbe als Petrol gewählt war.

Seit Build 5: Verse als wörtlicher Ausschnitt einer veröffentlichten Übersetzung, ein echter Adhan (DARSA TV, CC BY), Stil mit 24 Grundfarben, Rechtsschule für die Verbotszeiten, Onboarding auch durch Wischen.
Bitte besonders prüfen: Klappt Teilen mit deiner Grundfarbe? Klingt der Adhan gut, und endet der Ausschnitt (30 Sekunden) passend? Stimmen die Verbotszeiten für deine Rechtsschule? Sind Farben und Live-Aktivität auf deinem Hintergrundbild lesbar? Sind die Verse in deiner Sprache verständlich?

Außerdem im Alltag prüfen:
– Stimmen die Gebetszeiten für deinen Ort (Vergleich mit Moschee oder Kalender; Methode und Minuten in den Einstellungen)?
– Kommen Mitteilungen und Wecker pünktlich, auch bei gesperrtem iPhone, im Stummmodus und bei Fokus?
– Stimmen Widgets und Live-Aktivität (ab 30 Minuten vor jedem Gebet)?
– Zeigt der Qibla-Kompass ruhig in die richtige Richtung?
– Unverständlich, abgeschnitten oder falsch übersetzt? Arabisch, Urdu und Persisch laufen von rechts nach links.
Bekannt: Symbol ist ein Platzhalter; Anleitung und Verbotszeiten-Texte fachlich ungeprüft; Sprachen ab Französisch sind Entwürfe; Vers-Ausschnitte noch von niemandem mit Muttersprache gelesen; der Adhan hat keine Fadschr-Fassung.
Feedback am besten mit Screenshot direkt aus TestFlight.
```

Englisch:

```text
New in build 6:
– Fixed: the app crashed when sharing ("Recommend the App" under Support and "Share" on the Verse of the Day) if an accent color other than Teal was chosen under Style.

Since build 5: verses as a literal excerpt of a published translation, a real adhan (DARSA TV, CC BY), Style with 24 accent colors, madhhab for the makruh times, onboarding by swiping too.
Please check in particular: Does sharing work with your accent color? Does the adhan sound good, and does the excerpt (30 seconds) end in a fitting place? Are the makruh times right for your madhhab? Are colors and the Live Activity readable on your wallpaper? Are the verses understandable in your language?

Also check in everyday life:
– Are the prayer times right for your location (compare with your mosque or calendar; method and minutes in Settings)?
– Do notifications and the alarm arrive on time, also with the iPhone locked, in silent mode and with a Focus on?
– Are widgets and Live Activity (from 30 minutes before each prayer) right?
– Does the Qibla compass point the right way, without jitter?
– Anything unclear, cut off or mistranslated? Arabic, Urdu and Persian run right to left.
Known: the icon is a placeholder; the guide and the makruh texts are not reviewed for religious accuracy yet; the languages from French on are drafts; nobody who speaks the language has read the verse excerpts yet; the adhan has no Fajr version.
Feedback ideally with a screenshot straight from TestFlight.
```

### Was testen – Build 0.1.0 (5)

Neu seit Build 4 (Phase 18, Spec § 11). Für jeden weiteren Build anpassen: Was ist neu, was soll geprüft werden?

Deutsch:

```text
Neu in Build 5:
– Verse: statt Platzhalter ein wörtlicher Ausschnitt einer veröffentlichten Übersetzung in deiner Sprache (Name darunter).
– Adhan: eine echte Aufnahme (Ustadh Mmanga Muharram, DARSA TV, CC BY) für Mitteilungen, Wecker und „Adhan anhören“, ohne Wahl der Stimme. Quellen: Einstellungen › Über › Lizenzen.
– Stil (Einstellungen › Stil): 24 Grundfarben, sechs Varianten der Live-Aktivität.
– Rechtsschule (Einstellungen › Berechnung, auch im Onboarding): Hanafi, Schafii, Hanbali oder Maliki bestimmen die Verbotszeiten.
– Onboarding: auch durch Wischen. Bei „Systemton“ steht jetzt, wo man den Ton wählt.
Bitte besonders prüfen: Klingt der Adhan gut, und endet der Ausschnitt (30 Sekunden) passend? Stimmen die Verbotszeiten für deine Rechtsschule? Sind Farben und Live-Aktivität auf deinem Hintergrundbild lesbar? Sind die Verse in deiner Sprache verständlich?
In Build 3 und 4 dazugekommen: Wecker zu Fadschr, Verbotszeiten mit Erklärung, durchscheinende Live-Aktivität, Nachholen für Mann oder Frau.

Außerdem im Alltag prüfen:
– Stimmen die Gebetszeiten für deinen Ort (Vergleich mit Moschee oder Kalender; Methode und Minuten in den Einstellungen)?
– Kommen Mitteilungen und Wecker pünktlich, auch bei gesperrtem iPhone, im Stummmodus und bei Fokus?
– Stimmen Widgets und Live-Aktivität (ab 30 Minuten vor jedem Gebet)?
– Zeigt der Qibla-Kompass ruhig in die richtige Richtung?
– Unverständlich, abgeschnitten oder falsch übersetzt? Arabisch, Urdu und Persisch laufen von rechts nach links.
Bekannt: Symbol ist ein Platzhalter; Anleitung und Verbotszeiten-Texte fachlich ungeprüft; Sprachen ab Französisch sind Entwürfe; Vers-Ausschnitte noch von niemandem mit Muttersprache gelesen; der Adhan hat keine Fadschr-Fassung.
Feedback am besten mit Screenshot direkt aus TestFlight.
```

Englisch:

```text
New in build 5:
– Verses: instead of placeholders, a literal excerpt of a published translation in your language (name below it).
– Adhan: a real recording (Ustadh Mmanga Muharram, DARSA TV, CC BY) for notifications, the alarm and "Preview Adhan", with no choice of voice. Sources: Settings › About › Licences.
– Style (Settings › Style): 24 accent colors, six variants of the Live Activity.
– Madhhab (Settings › Calculation, also in onboarding): Hanafi, Shafi‘i, Hanbali or Maliki set the makruh times.
– Onboarding: you can also swipe. With "System Sound" a note now says where to choose the tone.
Please check in particular: Does the adhan sound good, and does the excerpt (30 seconds) end in a fitting place? Are the makruh times right for your madhhab? Are colors and the Live Activity readable on your wallpaper? Are the verses understandable in your language?
Added in builds 3 and 4: Fajr alarm, makruh times with an explanation, translucent Live Activity, make-up prayers for men or women.

Also check in everyday life:
– Are the prayer times right for your location (compare with your mosque or calendar; method and minutes in Settings)?
– Do notifications and the alarm arrive on time, also with the iPhone locked, in silent mode and with a Focus on?
– Are widgets and Live Activity (from 30 minutes before each prayer) right?
– Does the Qibla compass point the right way, without jitter?
– Anything unclear, cut off or mistranslated? Arabic, Urdu and Persian run right to left.
Known: the icon is a placeholder; the guide and the makruh texts are not reviewed for religious accuracy yet; the languages from French on are drafts; nobody who speaks the language has read the verse excerpts yet; the adhan has no Fajr version.
Feedback ideally with a screenshot straight from TestFlight.
```

### Hinweise für die Beta-App-Prüfung

```text
No account or sign-in is needed. Location access is optional: without it, choose a city in the city sheet that opens on the Prayers tab. Prayer times are calculated on the device with the open-source Adhan library; notifications are local (bell icon next to each prayer). A Live Activity starts 30 minutes before each prayer (Settings › Live Activity). The app has no server and collects no data; it only uses Apple's MapKit for the city name and the city search.
```

## Mit dem Konto: Ablauf bis zum Upload

Was ohne Konto nicht geht, in der Reihenfolge, in der es dran ist. Durchlaufen am 16.11.2026 bis zum Upload von 0.1.0 (1) und zur internen Gruppe „Intern“; die Liste steht auch unter „Für die erste Beta“ in `docs/OPEN-QUESTIONS.md`.

1. **Konto und Team (erledigt am 15.11.2026):** Apple Developer Program als Einzelperson, Team `V7652FBKMY` in `DEVELOPMENT_TEAM` (`project.yml`).
2. **Kennungen (eingetragen am 15.11.2026):** `de.mehmetyilmaz.gebetszeiten`, `.widgets` und `group.de.mehmetyilmaz.gebetszeiten` in `project.yml` (`APP_BUNDLE_ID`, `APP_GROUP_ID`), danach `make project`. Registriert werden die App-ID, die der Extension (`<Bundle-ID>.widgets`) und die App Group beim ersten signierten Build mit automatischer Signatur oder von Hand unter Certificates, Identifiers & Profiles. Als Fähigkeit brauchen beide nur App Groups; Mitteilungen und Live-Aktivität kommen ohne Push aus.
3. **App Store Connect:** die App anlegen – iOS, Name „Vaqt – Prayer Time“ (Arbeitsname, entschieden am 15.11.2026, Spec § 9.13; „Vaqt“ allein ist vergeben, auf dem Home-Bildschirm steht `CFBundleDisplayName` „Vaqt“; den endgültigen Namen vorher noch einmal festlegen, `docs/OPEN-QUESTIONS.md`), Primärsprache Deutsch, Bundle-ID, SKU. Dann App-Datenschutz „Keine Daten erfasst“, die Adressen der Datenschutzerklärung und die Testinformationen von oben.
4. **Signiertes Archiv** und Prüfung, auch der App Group in den Entitlements:

   ```bash
   xcodebuild archive -project Gebetszeiten.xcodeproj -scheme Gebetszeiten -configuration Release -destination 'generic/platform=iOS' -derivedDataPath /Volumes/Extern/Builds/NamazVakti/DerivedData -archivePath /Volumes/Extern/Builds/NamazVakti/Archives/Gebetszeiten-signiert.xcarchive -allowProvisioningUpdates
   ```

   ```bash
   scripts/check-archive /Volumes/Extern/Builds/NamazVakti/Archives/Gebetszeiten-signiert.xcarchive
   ```

5. **Upload:** in Xcode über Organizer › Distribute App › App Store Connect, oder mit `xcodebuild -exportArchive` und einer Export-Liste mit `method` = `app-store-connect` und `destination` = `upload`. Jeder weitere Upload braucht eine höhere Build-Nummer (`CURRENT_PROJECT_VERSION` in `project.yml`).

   **Stolperstein (16.11.2026):** Nach der Hochstufung des persönlichen Teams scheiterte der Upload mit „Failed to Use Accounts – App Store Connect access for "V7652FBKMY" is required“, auch über den Organizer. Xcode hatte das Team noch als kostenloses „Personal Team“ gespeichert (`defaults read com.apple.dt.Xcode IDEProvisioningTeamByIdentifier`). Ein Neustart von Xcode half nicht. Erst Abmelden und neu Anmelden unter Xcode › Einstellungen › Apple Accounts hat es behoben, danach stand dort `teamType = Individual`. Am 25.11.2026 kam derselbe Fehler noch einmal, bei Build 5: Die Kontenliste von Xcode war leer (`defaults read com.apple.dt.Xcode DVTDeveloperAccountManagerAppleIDLists` ohne Eintrag unter `IDE.Identifiers.Prod`), das Team stand richtig als `Individual` da. Wieder half nur die Anmeldung unter Xcode › Einstellungen › Apple Accounts, die der Nutzer selbst macht; danach lief derselbe Export durch. Am 14.12.2026 (Release 1.0 (9)) scheiterte schon das signierte Archiv mit „No Accounts“ und „No profiles for 'de.mehmetyilmaz.gebetszeiten.watchkitapp'“ – die Uhr-App (seit Phase 21) war das erste Mal im Archiv, ihr Profil entsteht erst mit Konto. Nach der Anmeldung des Nutzers legte `-allowProvisioningUpdates` das Profil an; Archiv und Upload liefen durch.

   ```bash
   xcodebuild -exportArchive -archivePath /Volumes/Extern/Builds/NamazVakti/Archives/Vaqt-0.1.0-1.xcarchive -exportOptionsPlist ExportOptions-upload.plist -exportPath /Volumes/Extern/Builds/NamazVakti/Export/Vaqt-0.1.0-1 -allowProvisioningUpdates
   ```

   Die Export-Liste: `method` = `app-store-connect`, `destination` = `upload`, `teamID` = `V7652FBKMY`, `signingStyle` = `automatic`, `uploadSymbols` = ja, `manageAppVersionAndBuildNumber` = nein.
6. **Testen:** zuerst intern (Mitglieder des Teams, ohne Prüfung durch Apple), dann externe Tester; der erste Build für externe Tester geht durch die Beta-App-Prüfung.
