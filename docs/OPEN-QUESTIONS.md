# Offene Fragen

Hier steht, was für die erste Beta und vor dem App Store noch fehlt, was eine Entscheidung braucht und was entschieden ist. Darunter steht je Phase, was die App annimmt und wo sie von den Referenzbildern abweicht. Die offenen Designfragen der Spec selbst stehen in `design/prayer-times-design-spec.md` § 6.

Stand: 14.12.2026, 17:32: **Vaqt 1.0 (9) ist bei Apple zur Prüfung eingereicht** („Waiting for Review“, Freigabe manuell, auf das ausdrückliche Ja des Nutzers). Phase 26 ist per Fast-Forward in `main` und gepusht, darauf „Release 1.0 (9)“ (Version, App-Store-Link, Rechtstexte ohne Käufe, Store-Texte); Einträge in App Store Connect in `docs/APP-STORE.md`, „App Store: Version 1.0 (9)“. Davor: Phase 26 (Vaqt 1.0 ohne Käufe, Spec v0.18 § 15.6–§ 17) ist abgenommen („Abnehmen“) auf `claude/eager-euclid-0f6029` (ab `main` = `475f141`): Teil A ein Schalter für die Käufe (`SupportAvailability.isOffered = false`), Teil B/C Website, Instagram, mail@vaqt.online, keine Zeile „Quellcode“, Rechtstexte auf vaqt.online, Teil D die Seite „Unterstützen“ ohne Geld mit dem schlichten Herzen, Teil E das App-Symbol der Live-Aktivität als festes helles Bild. Am 14.12.2026 per Fast-Forward in `main` (`06946b0`, „Ja, nach main“), darauf Release 1.0 (9) (`ec514c5`). Davor, 01.12.2026, spät abends: Phase 25 (Impressum nach § 5 DDG, Spec v0.17 § 16) ist gebaut auf `claude/intelligent-mcnulty-440f78` (ab `main` = `fc37785`) und am selben Abend abgenommen („Abnehmen“), auf „Ja, nach main“ per Fast-Forward in `main` gebracht und auf „Ja, pushen“ gepusht; damit ist `docs/IMPRESSUM.md` online (Entscheidungen unter „Impressum“, Annahmen unten). Davor am selben Abend: Phase 24 (Unterstützen mit Zahlung, Spec v0.16 § 15) ist gebaut auf `claude/phase-24-unterstuetzen-f2635d` (ab `main` = `0f5c455`) und am selben Abend abgenommen („Abnehmen“, nach „Erst ansehen“ im Simulator); auf „Ja, nach main“ per Fast-Forward in `main` gebracht und auf „Ja, pushen“ gepusht, zusammen mit Phase 21 (Annahmen unten); dazu sind die Rechte der Vers-Übersetzungen nachgetragen. Davor am selben Tag: Phase 21 (Apple Watch, die App, Spec v0.15 § 14) ist gebaut auf `claude/phase-21-watch-1dec56`, am selben Tag abgenommen, per Fast-Forward in `main` gebracht und mit Phase 24 gepusht (Annahmen unten). Davor 26.11.2026, Golden Beta 0.9.1 (Build 7): In `main` zusammengeführt sind Phase 19 (CarPlay-Widgets, StandBy und Live-Aktivität „klein“, Spec § 12), Phase 20 (App-Icon, Spec § 13) und der Hotfix „App weiterempfehlen“ (Absturz beim Teilen mit einer anderen Grundfarbe als Petrol, `ba8782c`); Phase 19 und 20 abgenommen am 26.11.2026. Build 0.9.1 (7) und (8) sind bei „Intern“; für „Extern“ ist Build 8 zur Beta-App-Prüfung eingereicht („Waiting for Review“, Build 7 dafür zurückgezogen; bis dahin haben die externen Tester Build 0.1.0 (5)). Davor Phase 18 (Verse und Adhan, Spec § 11.1–11.2, mit dem Nachtrag Klang, Stil, Rechtsschule und Onboarding, Spec § 11.3–11.7), abgenommen am 25.11.2026. Dazu der Nachtrag zu Phase 20: eigene Symbole statt SF Symbols im Icon (Spec v0.14 § 13.1), am 26.11.2026 abgenommen („Ja, Build 8“) und per Fast-Forward in `main` (`fdbffd1`); daraus Build 0.9.1 (8).

## Für die erste Beta

Die erste Beta über TestFlight kommt nach Phase 11 – seit dem 15.11.2026 nach den Phasen 12–15 mit den Änderungen vor der Beta (unten, Spec § 9) – und enthält alles, auch Mitteilungen, Widgets, Live-Aktivität und Duo (entschieden am 12.11.2026). Was ohne Konto geht, ist vorbereitet (14.11.2026, unten). Seit dem 15.11.2026 gibt es das Konto; was noch fehlt, beschreibt `docs/APP-STORE.md` unter „Mit dem Konto“:

- **Konto und Team (erledigt am 15.11.2026):** Apple Developer Program als Einzelperson (Auswahl „Als Person“ statt Verein), Team `V7652FBKMY` – das bisherige persönliche Team, von Apple hochgestuft. Im App Store steht damit der volle Name des Inhabers als Anbieter; in der Datenschutzerklärung ist er der Verantwortliche. Ein späterer Wechsel zu einem eigenen Studio (juristische Person, etwa UG oder GmbH) geht über Apples Support oder eine Übertragung der App.
- **Kennungen (festgelegt am 15.11.2026, „Mit deinem Namen“):** App `de.mehmetyilmaz.gebetszeiten`, Extension `de.mehmetyilmaz.gebetszeiten.widgets`, App Group `group.de.mehmetyilmaz.gebetszeiten`, eingetragen in `project.yml`. Registriert werden sie beim ersten signierten Build. Die Bundle-ID ist nach dem ersten Upload fest.
- **App Store Connect:** die App anlegen unter dem Namen „Vaqt – Prayer Time“ (Arbeitsname, entschieden am 15.11.2026 abends, Spec § 9.13; „Vaqt“ allein ist vergeben, auf dem Home-Bildschirm steht „Vaqt“; bis zur Freigabe änderbar, den endgültigen Namen siehe „Vor dem App Store“; der frühere Name „Gebetszeiten – Namaz Vakti“ ist überholt), App-Datenschutz „Keine Daten erfasst“, die Datenschutzerklärung als Adresse und die Testinformationen. Alles vorbereitet in `docs/APP-STORE.md`; einzutragen sind noch Feedback-E-Mail und Kontakt. Die Adresse der Datenschutzerklärung entsteht, sobald das Repo öffentlich auf GitHub liegt (entschieden am 14.11.2026); vorher Verantwortlichen und Aufbewahrung im Text ausfüllen. Mit dem öffentlichen Repo bekommt auch „Quellcode“ (`SOURCE_CODE_URL`) seine Adresse.
- **Signiertes Archiv und Upload (erledigt am 16.11.2026):** Build 0.1.0 (1) aus `main` (`3d3420c`) signiert archiviert, von `scripts/check-archive` in Ordnung befunden und hochgeladen.
- **Angelegt am 16.11.2026:** die App „Vaqt – Prayer Time“ in App Store Connect (Apple-ID `6835351684`, Primärsprache Deutsch, SKU `gebetszeiten-ios`) und die interne TestFlight-Gruppe „Intern“ mit automatischer Verteilung. Darin ist der Inhaber als Tester.
- **Externe Tester (16.11.2026, „Alles für externe Tester fertig machen“):**
  - Das Repo ist öffentlich auf GitHub, `https://github.com/Memo668/vaqt` (Auswahl „Ganzes Repo öffentlich“). Gepusht ist nur `main`.
  - Lizenz des Repos (16.11.2026, Auswahl „Ja, MIT“): MIT in `LICENSE`. Die fremden Teile aus `docs/THIRD-PARTY.md` behalten ihre eigene Lizenz.
  - In der Datenschutzerklärung stehen Name und E-Mail des Verantwortlichen (Auswahl „Nur Name und E-Mail“) und die Aufbewahrung „höchstens bis zum Ende der Beta“. Den Text hat noch niemand rechtlich geprüft.
  - „Quellcode“ in der App zeigt seit Build 2 auf das Repo.
  - In App Store Connect sind die Testinformationen auf Deutsch und Englisch eingetragen: Beschreibung, Feedback-E-Mail, Adresse der Datenschutzerklärung je Sprache, der Kontakt für die Beta-App-Prüfung, die Hinweise für Apple und „Anmeldung erforderlich: nein“.
  - Die externe Gruppe heißt „Extern“. Build 0.1.0 (2) ist darin und steht seit dem 16.11.2026 zur Beta-App-Prüfung bei Apple („Waiting for Review“).
  - Sicherheitsprüfung (17.11.2026, korrigiert am 18.11. auf Wunsch des Nutzers):
    - Koordinaten gehen nur auf 0,01° gerundet weiter (`Coordinates.coarse`).
    - Adhan Swift ist fest auf 1.5.0.
    - Der Stadtname steht nicht mehr offen im Protokoll.
    - „App weiterempfehlen“ zeigt auf die TestFlight-Einladung.
    - `.gitignore` schützt Signier-Dateien.
    - Für die Adhan-Aufnahmen stehen Prüfsummen in `docs/THIRD-PARTY.md`.
    - Die Commit-Adresse ist jetzt vaqt@m-yilmaz.com, auch rückwirkend.
    - Offen: Die Datenschutztexte in der App (Standort geht für den Ortsnamen an Apple Karten) ändern sich mit Phase 16, nach Abnahme des Prototyps vom 17./18.11.
  - Öffentlicher Link (16.11.2026, Auswahl „Öffentlicher Link“): `https://testflight.apple.com/join/2jTMrhur`, offen für alle, ohne Obergrenze. Beitreten geht erst, wenn Apple einen Build der Gruppe freigegeben hat.
  - Build 0.1.0 (2) ist für „Extern“ freigegeben (Status „Testing“).
  - Build 0.1.0 (3) (Phase 16, `c866b7d`) ist am 18.11.2026 hochgeladen und verarbeitet.
    - „Was testen“ steht auf Deutsch und Englisch drin (`docs/APP-STORE.md`).
    - Der Build ist den Gruppen „Intern“ und „Extern“ zugeordnet und war sofort ohne erneute Prüfung freigegeben („Testing“).
  - Build 0.1.0 (4) (Phase 17) ist nur der Gruppe „Intern“ zugeordnet („Ready to Submit“); bei „Extern“ steht zuletzt Build 3 (Stand App Store Connect, 25.11.2026).
  - Build 0.1.0 (5) (Phase 18, `b3bcbc4`) ist am 25.11.2026 um 09:16 hochgeladen und war nach wenigen Minuten verarbeitet. Er ist den Gruppen „Intern“ („Ready to Submit“, 5 Tester) und „Extern“ zugeordnet.
    - „Was testen“ steht auf Deutsch und Englisch drin (`docs/APP-STORE.md`), eingetragen am 25.11.2026 mit dem Go des Nutzers („Passt, eintragen“).
    - Für „Extern“ hat der Nutzer ihn am 25.11.2026 freigegeben („Ja, für Extern freigeben“): Er war sofort „Testing“, ohne erneute Prüfung, „Automatically notify testers“ stand an. Bei „Extern“ stehen jetzt Build 2, 3 und 5.
    - Die Beta-Beschreibung (Deutsch und Englisch) ist am 25.11.2026 mit dem Go des Nutzers geändert: Verse und Adhan sind „vorläufig“ statt „Platzhalter“, letzter Absatz (`docs/APP-STORE.md`, „Beta-Beschreibung“).
  - Build 0.1.0 (6) (Hotfix „App weiterempfehlen“, `9c6b3f6`) ist am 26.11.2026 um 17:05 hochgeladen und war nach wenigen Minuten verarbeitet. Er ist automatisch bei „Intern“ („Ready to Submit“, 5 Tester).
    - „Was testen“ steht auf Deutsch und Englisch drin (`docs/APP-STORE.md`), eingetragen am 26.11.2026 mit dem Go des Nutzers („Passt, eintragen“).
    - Noch nicht bei „Extern“: Der Nutzer will erst die Icons freigeben (26.11.2026, „warte auf Freigabe der Icons“). Bis dahin steht bei „Extern“ Build 5, der beim Teilen mit einer anderen Grundfarbe als Petrol abstürzt.
  - Build 0.9.1 (7), die Golden Beta mit Phase 19, Phase 20 und dem Hotfix (`18760c4`), ist am 26.11.2026 um 17:59 hochgeladen und war nach rund 14 Minuten verarbeitet (länger als bisher, das Paket ist mit den 24 Icons größer). Er ist automatisch bei „Intern“ (5 Tester).
    - „Was testen“ steht auf Deutsch und Englisch drin (`docs/APP-STORE.md`), eingetragen am 26.11.2026 mit dem Go des Nutzers („Passt, eintragen“).
    - Bei „Extern“ mit der Freigabe des Nutzers vom 26.11.2026, die nur für diesen Build gilt: am 26.11.2026 gegen 18:15 der Gruppe zugeordnet und zur Beta-App-Prüfung eingereicht, „Automatically notify testers“ an. Weil die Versionsnummer neu ist, prüft Apple erneut. Am 26.11.2026 gegen 20:25 wieder aus der Prüfung genommen („Remove from Review“), zugunsten von Build 8 (unten); seitdem „Ready to Submit“, für externe Tester nicht freigegeben.
    - Die Beta-Beschreibung (Deutsch und Englisch) ist am 26.11.2026 mit dem Go des Nutzers („Wie im Entwurf“) geändert: „Golden Beta vor dem Release“ statt „erste Beta“, das App-Symbol nicht mehr vorläufig, Widgets auch für StandBy und CarPlay (`docs/APP-STORE.md`, „Beta-Beschreibung“).
  - Build 0.9.1 (8), der Nachtrag zu Phase 20 mit eigenen Symbolen statt SF Symbols im Icon (`6910349`), ist am 26.11.2026 um 20:14 hochgeladen und war wenige Minuten später verarbeitet. Er ist automatisch bei „Intern“ (5 Tester).
    - „Was testen“ steht auf Deutsch und Englisch drin, die kurze Fassung (`docs/APP-STORE.md`), eingetragen am 26.11.2026 mit dem Go des Nutzers („Kurz“).
    - „Extern“: Auf die Frage, ob Build 8 auch an „Extern“ soll, hat der Nutzer „Build 8 statt 7“ gewählt. App Store Connect lässt je Version nur einen Build zugleich in die Beta-App-Prüfung; deshalb ist Build 7 zurückgezogen und Build 8 am 26.11.2026 gegen 20:25 für „Extern“ eingereicht, „Automatically notify testers“ an. Stand „Waiting for Review“; bis zur Freigabe bekommen die externen Tester weiter Build 5.
  - Rückmeldungen aus TestFlight zu Build 2 (Tester, 17.11.2026), noch zu beheben:
    - Im Adhan-Sheet ist „Stimme 3“ stumm. Für sie gibt es keine Aufnahme; Stimme 1 und 2 sind Platzhalter von Wikimedia.
    - Ist der Schalter für die Fadschr-Fassung an, kommt bei keiner Stimme ein Ton.

Erledigt ohne Konto am 14.11.2026: `make archive` baut das Release-Archiv ohne Signatur, und `scripts/check-archive` findet es in Ordnung – nur iPhone (vorher iPhone und iPad, unten unter „Annahmen in der Beta-Vorbereitung“), Exportkontrolle `ITSAppUsesNonExemptEncryption = NO`, beide Manifeste, Icon, alle Texte in vier Sprachen, kein Debug-Code. Dazu die Datenschutzerklärung (`docs/DATENSCHUTZ.md`, `docs/PRIVACY.md`) und die Texte für TestFlight (`docs/APP-STORE.md`). Mit Phase 11 kamen das Platzhalter-Icon und die Datenschutz-Manifeste. Die Platzhalter – Übersetzungen der Verse, Adhan-Aufnahmen, Texte der Anleitung, Icon, Link „Quellcode“ – dürfen in der Beta bleiben; „Was testen“ nennt sie.

## Unterstützen mit Zahlung, entschieden am 24.11., 27.11. und 01.12.2026

Nach den Vorschlägen vom 24.11.2026 (Prototyp https://claude.ai/artifact/QM1rUzWc24rMfSZDs9NmaB, Version 6 am 01.12.2026 „Passt so“) und dem Plan „Phase 24“ (freigegeben am 01.12.2026, „Freigeben, Vertrag noch nicht“; Go zum Bau mit „Vertrag abgeschickt“ am selben Tag). Beschreibung in Spec § 15, Bau in Phase 24.

| Frage | Antwort des Nutzers | Umsetzung |
|---|---|---|
| Wann bauen? | 24.11.2026: nichts einbauen, bis der Vertrag mit Apple steht und der Plan freigegeben ist; 27.11.2026: die Unterstützung kommt in 1.0 | Phase 24 nach „Vertrag abgeschickt“ (01.12.2026); das Release von 1.0 wartet darauf |
| Wortwahl | „Unterstützung“, nie „Spende“ oder „Trinkgeld“; „kostenlos“ statt „gemeinnützig“ (24.11.2026) | alle 16 Sprachen (Spec § 15.5) |
| Einmalig | nur selbst gewählter Betrag ab 0,99 €, feste Stufen bis zu Apples Höchstpreis (24.11.2026) | 49 Verbrauchsartikel bis 9 999,99 €, Minus und Plus |
| Startbetrag | „2,99 €“ (01.12.2026) | `SupportProducts.startCents` |
| Monatlich | 1,99 € im Monat (24.11.2026) | Abo, Gruppe „Unterstützung“ |
| Dank für das Abo | Abzeichen, goldenes Herz neben den Chips der Zeiten-Seite (nur für Unterstützer), neues goldenes App-Icon; alle 10 Tage eine dezente Erinnerung mit X; „das alles nicht so ausführlich in der App erwähnt“ (01.12.2026) | Spec § 15.3 und § 15.4 |
| Goldenes Icon | „Neues goldenes Icon (Empfohlen)“, Entwurf „A · Goldfläche (Empfohlen)“ (01.12.2026) | `AppIcon-supporter` |
| Erinnerung | „Banner in der App (Empfohlen)“; „Mit laufendem Abo nie. Das erste Mal 10 Tage nach dem ersten Start. Nach einer einmaligen Unterstützung 180 Tage Ruhe, danach wieder alle 10 Tage.“ (01.12.2026) | `SupportReminder` (PrayerCore) |
| Nutzungsbedingungen | „Apples Standard-EULA (Empfohlen)“ (01.12.2026) | Link unter „Monatlich unterstützen“ |
| Produkte anlegen | „Skript mit API-Schlüssel (Empfohlen)“ (01.12.2026) | Schlüssel und `.p8` legt der Nutzer an, außerhalb des Repos; das Skript legt erst nach seinem Go an |

## 1.0 ohne Käufe, entschieden am 08.12.2026

Entscheidung des Nutzers am 08.12.2026: 1.0 ohne Käufe, die Unterstützung kommt später. Beschreibung in Spec § 15.6, Bau in Phase 26 (Plan per Auswahl am 08.12.2026 freigegeben). Der Code von Phase 24 bleibt; ein Schalter blendet die Unterstützung aus.

| Frage | Antwort des Nutzers | Umsetzung |
|---|---|---|
| Unterstützung in 1.0? | „1.0 ohne Kauf“ (08.12.2026) | Phase 26; das Release von 1.0 wartet nicht mehr auf die Käufe |
| Wie sieht der Schalter aus? | „Swift-Konstante (Empfohlen)“ | `SupportAvailability.isOffered = false` (`Features/Support/SupportAvailability.swift`); später genügt `true` |
| Text von Schritt 5 des Onboardings | „A: vollständig, für alle (Empfohlen)“: „{app} ist kostenlos und bleibt es – vollständig und für alle.“ | `ob4BodyNoSupport` in 16 Sprachen; mit Unterstützung wieder `ob4Body` |
| „App weiterempfehlen“ (nur auf der Seite „Unterstützen“) | „Fällt mit weg (Empfohlen)“ | keine neue Zeile; der Link ist in 1.0 nicht zu sehen |
| Händlerstatus nach dem Digital Services Act | „kein Händler“ für 1.0; trägt der Nutzer selbst in App Store Connect ein | `docs/APP-STORE.md` („In-App-Käufe“) |
| Produkte in App Store Connect | nicht anlegen | `scripts/asc-support-products` bleibt ungenutzt |
| Bauen | „Go, so bauen (Empfohlen)“ | Phase 26, Zweig `claude/eager-euclid-0f6029` |
| Adressen der Rechtstexte (12./13.12.2026) | Impressum und Datenschutzerklärung ab dem Release auf vaqt.online (Hauptsitzung); Adressen „/impressum, /datenschutz, /privacy (Empfohlen)“, eintragen „Ja, eintragen“ | `https://vaqt.online/impressum`, `https://vaqt.online/datenschutz`, `https://vaqt.online/privacy` in project.yml und `docs/APP-STORE.md` |
| Link zu vaqt.online (Nachtrag über die Hauptsitzung, 08.12.2026) | „die Verlinkung zu vaqt.online sollte trotzdem irgendwo in der App drin sein“; Platz „Über „Quellcode“ (Empfohlen)“ und „Go, so bauen (Empfohlen)“ (09.12.2026) | Teil B: Zeile „Website“ mit `vaqt.online` als erste Zeile unter „Über“ (Spec § 17), `WEBSITE_URL` in project.yml, Marketing-URL im App Store |
| Unterstützen über die Website | nicht in dieser Phase; der Nutzer entscheidet später gesondert | die Zeile und die App sagen nichts über Unterstützen oder Bezahlen (Regel 3.1.1) |
| Instagram und neue E-Mail (Nachtrag über die Hauptsitzung, 12.12.2026) | „wir haben vaqt.online als Domäne angemeldet und auch die mail@vaqt.online als E-mail adress. Zu dem haben wir auch ein Instagram Kanal was wir auch noch in der App verlinkt haben möchten“; Kanal @vaqt.online, die neue Adresse ersetzt die alte überall öffentlich (Hauptsitzung); Zeile „„Instagram“ mit @vaqt.online (Empfohlen)“ | Teil C: Zeile „Instagram“ nach „Website“ (Spec § 17), `INSTAGRAM_URL`; mail@vaqt.online in Impressum, Datenschutzerklärung, Spec und Prototyp |
| Seite „Unterstützen“ ohne Geld (09.12.2026) | „Ich fand die Unterstützen-Tab in den Einstellungen fand ich sehr süß mit diesem Herzchen … unterstützt uns halt, indem du die App teilst … So etwas minimal Liebevolles muss da rein.“; am 12.12.2026: Website und Instagram „viel zu lieblos“ unter „Über“, das Herz oben links „deutlich dezenter … keine Umkreisung … In der weißen Ansicht weiß, in der dunklen Ansicht schwarz“, bei Instagram das Instagram-Logo, bei der Website das Vaqt-Logo; Go am 13.12.2026: „Ja, D auch“ | Teil D (Spec § 15.6, § 17) |
| Instagram-Logo als Datei von Meta | „Du suchst die Datei“, dann „Ja, herunterladen (Empfohlen)“ (13.12.2026) – mit der Bestätigung von Metas Bedingungen auf der Seite | `IG_brand_asset_pack_2023.zip` geladen (nicht im Repo), der Glyph schwarz und weiß unverändert als Bildsatz `InstagramGlyph`; Herkunft in `docs/THIRD-PARTY.md` |
| Zeile „Quellcode“ | „Die Verlinkung zum Quellcode nehmen wir raus … Wichtig ist nur, dass Quellcode Open Source auf GitHub wegkommt.“ (12.12.2026); Go für den angepassten Teil C („Go, so bauen (Empfohlen)“) | Zeile, `SOURCE_CODE_URL` und die Texte `source`, `sourceSub`, `linkToast` entfernt; in der Datenschutzerklärung Website und Instagram statt Quellcode |

## Impressum, entschieden am 01.12.2026

Mit den Käufen ab 1.0 braucht Vaqt ein Impressum nach § 5 DDG. Recherche am 01.12.2026 in der Hauptsitzung (`docs/vorschlaege/2026-12-01/impressum.md`, nicht im Repo; keine Rechtsberatung): Ein Postfach reicht nicht, gebraucht werden Name, ladungsfähige Anschrift, E-Mail und ein zweiter schneller Kontaktweg; das Impressum gehört in die App (höchstens zwei Schritte) und auf die Store-Seite. Beschreibung in Spec § 16, Bau in Phase 25.

| Frage | Antwort des Nutzers | Umsetzung |
|---|---|---|
| Anschrift | die Wohnanschrift, weil ein Postfach nicht reicht (Hauptsitzung); „Hauptstraße 4, 77855 Achern“ (Phase 25) | Impressum in der App, im Prototyp und in `docs/IMPRESSUM.md`; dieselbe Anschrift für Apples Händlerangaben, die der Nutzer selbst einträgt |
| Telefon | eine eigene Nummer für Vaqt (Hauptsitzung); „+49 170 5913978“ (Phase 25) | zweiter Kontaktweg neben der E-Mail; dieselbe Nummer bei Apple |
| USt-IdNr. oder W-IdNr. | „Keine von beiden“ | keine Zeile; gibt es später eine, kommt sie an alle Stellen |
| Datenschutzerklärung mit Anschrift (Art. 13 DSGVO)? | „Nein, wie bisher“ | `docs/DATENSCHUTZ.md` und `docs/PRIVACY.md` nennen weiter nur Name und E-Mail |
| Umsetzung | eigene kleine Phase 25: erst Prototyp und Spec, gebaut nach dem Go, alles vor dem Release (Hauptsitzung); Go mit „Go, so bauen (Empfohlen)“ | Spec v0.17 § 16 |
| `docs/IMPRESSUM.md` vorab allein online? | „Erst mit Phase 25“ | geht nach der Abnahme zusammen mit der App nach `main` |

## Änderungen vor der Golden Beta, entschieden am 24.11.2026

Der Nutzer hat am 24.11.2026 entschieden, woher die Übersetzungen der Verse und der Adhan kommen. Beschreibung in Spec § 11, Bau in Phase 18.

| Frage | Antwort des Nutzers | Umsetzung |
|---|---|---|
| Woher kommen die Übersetzungen der Verse? | „Für Übersetzung erstmal“ das Repo fawazahmed0/quran-api | Auswahl je Sprache aus dem Repo, Wortlaut mit den Quellen des Repos abgeglichen (`docs/THIRD-PARTY.md`) |
| Ganze Verse oder Ausschnitte? | „Kurze Ausschnitte wie bisher“ | Wörtliche Ausschnitte, die dem gezeigten arabischen Teil entsprechen; „…“ steht für Ausgelassenes |
| Welche Übersetzungen? | „Vorschlag nehmen“ | Liste in Spec § 11.1. Niederländisch weicht vom Vorschlag ab: Leemhuis statt Siregar, weil dessen Text in der Quelle Tippfehler hat |
| Welche Adhan-Aufnahme? | Die Aufnahme von Ustadh Mmanga Muharram, „von Youtube bezogen und ist als Freilizensiert gekenzeicnet“ | Das Video von DARSA TV trägt auf YouTube die Lizenz „Creative Commons Attribution license (reuse allowed)“ (nachgesehen am 24.11.2026). Eine Aufnahme statt dreier Platzhalter-Stimmen, kein Schalter „Fadschr-Variante“ |

Offen bleibt:

- **Rechte an den Übersetzungen:** Die Übersetzungen gehören den Übersetzern und Verlagen. Tanzil, über das die meisten kommen, erlaubt nur nicht kommerzielle Nutzung. Für eine kostenlose App ohne Werbung passt das. Bevor „Unterstützen“ Geld annimmt, muss es geklärt sein. **Erledigt am 01.12.2026:** Tanzil und die Rechteinhaber haben der Nutzung in Vaqt, auch mit freiwilligen Käufen, zugestimmt (Stand 01.12.2026); die Antworten liegen beim Inhaber. Offen bleibt nur die Frage zu den Ausschnitten bei QuranEnc (unten, „Vor dem App Store“).
- **Durchsicht:** Die Ausschnitte sind per Skript und von zwei Hilfsagenten geprüft. Niemand mit der jeweiligen Muttersprache hat sie gelesen.
- **Welche Verse und wie viele:** Es bleiben die sechs bisherigen. Bei einem Vers am Tag wiederholen sie sich jede Woche (Spec § 6.12).
- **Rechte an der Aufnahme:** Die Lizenz hat der Kanal DARSA TV gesetzt, der im Video als Produzent genannt ist. Eine eigene Zusage des Muezzins liegt nicht vor.
- **Fadschr:** Für eine Fassung mit „aṣ-ṣalātu khayrun mina n-nawm“ braucht es eine eigene Aufnahme. Bis dahin spielt Fadschr dieselbe wie die übrigen Gebete.

## App-Icon, entschieden am 25./26.11.2026

Nach dem Vorschlag „Neues App-Icon“ (Prototyp https://claude.ai/artifact/FHC9umY9SGxcLaRibudgk9, Beschreibung in `docs/vorschlaege/2026-11-25/icon.md`, nicht im Repo). Go zum Bau am 26.11.2026 („bauen“), gebaut in Phase 20 (Spec § 13).

| Punkt | Antwort | Entscheidung |
|---|---|---|
| Variante | „B (Empfohlen)“, 25.11.2026 | Hell weißer Grund, dunkel schwarzer Grund, Bogen in der Grundfarbe. |
| Glas-Punkt | „Linse“ und „Oben (Empfohlen)“, dann „prägnanter und größer“: „Groß mit Glasrand“, 26.11.2026 | Glas-Linse auf dem oberen Punkt, Radius 140, heller Rand, darunter 1,6-fach. |
| Icon in der Grundfarbe | „Dafür brauchen wir keinen Prototypen. Du kannst einfach direkt umsetzen.“, 26.11.2026 | 24 Icons, Petrol ist das Haupt-Icon; Schalter unter Stil, standardmäßig an; Wechsel beim Verlassen der Seite. |
| Bauweg | „Ja, eintragen“, 26.11.2026 | Icon-Composer-Datei `App/AppIcon.icon`; PNGs nur als Rückfall (nicht nötig: XcodeGen und actool verarbeiten `.icon`). |
| Nummer | Hauptsitzung, 26.11.2026 | Phase 20; die Apple Watch rückt auf 21 bis 23. |
| Paketgröße | „Alle 24 behalten (Empfohlen)“, 26.11.2026 | actool legt je Icon drei fertige Bilder 1024 × 1024 ab (rund 1,8 MB, auch ohne Glas). Archiv 94 statt 9,2 MB, für ein iPhone nach dem Ausdünnen rund 55 MB. |
| Text am Schalter | „App-Icon in der Grundfarbe“, 26.11.2026 | `styleIconTint` |
| Wechsel im Hintergrund | „Beim nächsten Öffnen (Empfohlen)“, 26.11.2026 – nach dem Befund, dass iOS den Wechsel im Hintergrund ablehnt | Verlässt man die App von Stil aus, wechselt das Icon, sobald sie wieder vorn ist und Stil nicht offen (beim Start oder Zurückkommen), mit dem Hinweis von iOS. |
| Fußnote | „Nur der Hinweis von iOS“, 26.11.2026 | `styleIconFooter`: „Das Icon auf dem Home-Bildschirm wechselt, wenn du diese Seite verlässt. iOS bestätigt jeden Wechsel mit einem Hinweis.“ |
| Symbole im Icon | „Vertraut besser“ (aus „Vertraut“, „Schlicht“ und „Nur die Linse“; Empfehlung war „Schlicht“), 26.11.2026; Go zum Bau „Jetzt, vor dem Release (Empfohlen)“ | Eigene Zeichnung statt SF Symbols, weil das Xcode and Apple SDKs Agreement § 2.10 SF Symbols und ähnliche Bilder in App-Icons und Logos verbietet. Gleiche Motive, frei gezeichnet (volle Scheiben, spitze Strahlen, Spiegelung statt Pfeil, runde Sterne), als SVG-Ebenen; in allen 24 Icons und in `AppMark`. Gebaut als Nachtrag zu Phase 20 (Spec v0.14 § 13.1). |

## CarPlay und Apple Watch, entschieden am 25.11.2026

Nach dem Vorschlag „CarPlay und Apple Watch“ vom 24.11.2026 (Prototyp https://claude.ai/artifact/UFPJkRBD6A5hXzseS1G8cZ, Recherche mit Quellen in `docs/vorschlaege/2026-11-24/carplay-watch.md`, nicht im Repo). Bauplan freigegeben am 25.11.2026 („Plan freigeben“):

| Punkt | Entscheidung |
|---|---|
| Eigene CarPlay-App | Nein. Gebetszeiten passen in keine Kategorie; die Berechtigung „Audio“ wird nicht beantragt. |
| CarPlay | Phase 19: beide kleinen Widgets („Nächstes Gebet“ angepasst, neu „Tagesbogen“) und die Live-Aktivität „klein“ (Spec § 12). |
| Apple Watch | Phasen 21 bis 23 (bis 26.11.2026: 20 bis 22; Phase 20 wurde das App-Icon), nacheinander, jede in einer eigenen Sitzung: App (rechnet selbst, Einstellungen vom iPhone, Qibla mit Kompass), Komplikationen und Smart Stack, Feinschliff am Gerät. Nur zusammen mit der iPhone-App, watchOS 26. Phase 21 gestartet am 01.12.2026 („Jetzt starten“), gebaut am selben Tag (Spec § 14, „Annahmen in Phase 21“). |
| Zeitpunkt | Nach der Abnahme von Phase 18; geplant war Phase 19 erst fürs erste Update nach dem Release am 29.11.2026. Am 26.11.2026 anders entschieden: Phase 19 kommt mit Phase 20 (App-Icon) in die Golden Beta 0.9.1 (Build 7) und damit vor den Release („Abnahmen“ unten). Die Uhr bleibt danach. |
| „Tagesbogen“ in StandBy und CarPlay | Nach dem Test am Gerät (25.11.2026, „Da sind 7 Punkte auf dem Widget und der Halbkreis bringt ja auch mal gar nichts.“) auf die Frage, was er dort zeigen soll: „Wie „Nächstes Gebet““. Ohne Hintergrund also dieselbe große Anordnung, kein Bogen; dort in der Galerie hinten. Auf dem Home-Bildschirm bleibt der Bogen (Spec § 12.2). |

## Nachtrag zu Phase 18: Stil, Klang und Verbotszeiten nach Rechtsschule, entschieden am 24.11.2026

Im Prototyp „Stil“ (Version 11, https://claude.ai/artifact/RT2pyH3n2NuU5u3DpzQSHo) gezeigt und am 24.11.2026 abgenommen: „Ja, die Farbauswahl ist deutlich besser. Behalten wir so, wird mit in Phase 18 übernommen, so wie im Prototypen.“ und für die Verbotszeiten „Ja, übernehmen“. Go zum Bau am selben Abend („Phase 18 go“). Beschreibung in Spec § 11.3–11.7. Grundlage der Verbotszeiten sind zwei Texte von Ibrahim Gezer vom 24.11.2026, vom Nutzer weitergegeben.

| Frage | Entscheidung des Nutzers (24.11.2026) | Umsetzung |
|---|---|---|
| Töne von Apple unter „Systemton“ wählbar? | „Nur iOS-Standard“ | Seite bleibt Systemton / Kurzer Adhan / Lautlos; bei „Systemton“ sagt die Fußzeile, wo man den Ton in iOS wählt (§ 11.3) |
| Wo steht „Darstellung“? | „die Anpassung der Darstellung hätte ich gerne in den Einstellungen über Berechnung“ | Gruppe direkt unter „Standort“ (§ 11.4) |
| Stil der App | Grundfarbe wählbar, Live-Aktivität invertiert, reduziert, schwarz-weiß, nur Bogen farbig; Durchsichtigkeit immer gleich | 24 Grundfarben, aufklappbar (zugeklappt die sechs Standardfarben, aufgeklappt 4 × 6, kein sichtbarer Name), sechs Varianten der Live-Aktivität bei 30 % (§ 11.7) |
| Warme Farben | „Orange, gelb, gold, braun und Sand kannst du ja aber trotzdem einbauen und dann bei diesen Farben die Verbotszeitfarbe abändern“, dann „Ja“ zu drei Farben | Orange, Gold und Sand; Verbotszeit dort violett. Gelb und Braun fehlen, weil sie hell von Gold und Sand nicht zu unterscheiden wären |
| Andere Rechtsschulen | Neue Einstellung „Rechtsschule“ (statt nur Hanafi) | Hanafi, Maliki, Schafii, Hanbali; ändert die Fenster und die Texte, nicht die Asr-Zeit (§ 11.6) |
| Zeiten nach dem Fadschr- und dem Asr-Gebet | Nur im Info-Blatt | Abschnitt „Nach dem Fadschr- und dem Asr-Gebet“, nicht im Bogen |
| Nachholen in Verbotszeiten | Nur im Info-Blatt | Abschnitt „Versäumte Gebete nachholen“ je Schule, kein Hinweis im Tab „Nachholen“ |
| Quellen | Nur in der Doku | unten, nicht in der App |
| Dauer der Fenster | „Je Schule“ nach der Recherche | Hanafi 45/10/45, Schafii 25/10/25 (freitags kein Fenster vor Dhuhr), Hanbali 20/10/20, Maliki 20/–/20 |
| Rechtsschule im Onboarding | Eigene Seite nach dem Standort, als Auswahlmenü („Dropdown“), Hanafi vorgewählt | Seite 3 von 5, `Picker` mit `.pickerStyle(.menu)` (§ 11.5) |
| Wischen im Onboarding | „für Phase 18“ | Vor und zurück per Wischen, gespiegelt im Arabischen, an den Enden federnd, ohne Erlaubnis-Abfrage; die letzte Seite schließt nur der Knopf |
| Übersetzungen | „Die restlichen 13 Sprachen kannst du ja selbst übersetzen“ | KI-Entwurf für ES und die zwölf ab FR (69 Schlüssel), Katalog wie bisher (ES „translated“, die zwölf „Needs Review“) |

Offen bleibt:

- **Fachliche Prüfung:** Ibrahim Gezer soll die neuen Texte lesen, vor allem „Versäumte Gebete nachholen“ und die Einleitungen für Maliki, Schafii und Hanbali – vor dem App Store. Fiqh-Aussagen gehen nicht über seine Texte hinaus.
- **Dauer der Fenster, als Annahme markiert** (Recherche vom 24.11.2026, `docs/vorschlaege/2026-11-24/recherche-dauer-verbotszeiten.md` im Hauptordner):
  1. Maliki: Es gibt keine belastbaren Minuten; 20 ist eine Annahme in Anlehnung an Hanbali. Unklar ist auch, ob das Fenster vor Sonnenuntergang nur den Untergang selbst meint (ʿAṭiyya Ṣaqr) oder ab dem Gelbwerden gilt (Dar al-Ifta).
  2. Schafii und Hanbali vor Sonnenuntergang: keine Minuten von Behörden; gespiegelt vom Morgenfenster.
  3. Hanbali vor Dhuhr: 10 (Ibn ʿUthaymīn) oder 15–20 (Ibn Bāz)?
  4. Schafii vor Dhuhr: keine Behörde nennt eine Zahl; 10 liegt am unteren Rand der ägyptischen Angaben.
  5. Hanafi in Südasien weicht stark ab (15–20 / unter 1 / 20–25 Minuten, Deoband). Unter Hanafi bleibt Diyanet (40–50 / etwa 10 / 40–50) der Maßstab; 45/10/45 sind die Mittelwerte.
  6. Mufti WP (12–15), Ägypten (etwa 15) und Deoband waren nur über Spiegel oder Suchauszüge lesbar.
- **Mekka:** Die schafiitische Ausnahme für Mekka steht nur im Text; der Ort bestimmt sie nicht genau genug.
- **Asr bei Hanafi:** Die Rechtsschule ändert die Asr-Berechnung mit Absicht nicht. Der Kalender der Diyanet rechnet nach unserem Wissen mit Standard-Asr; nicht nachgeprüft.
- **Voreinstellung:** Hanafi für alle; eine Vorauswahl je Land gibt es nicht.
- **Zweite Quellenliste** in Ibrahims Text ist abgeschnitten („Read more“); laut Nutzer nicht dringend.
- **Lesbarkeit der Live-Aktivität** hängt vom Hintergrundbild ab: Mit fester Deckkraft sind die normalen Varianten nur auf dunklen Bildern gut lesbar, die invertierten nur auf hellen. Die App kann das Bild nicht erkennen.
- **Am Gerät:** Wie iOS eine helle oder farblose Fläche mit 30 % zeichnet und wie die Farben auf dem Display wirken.

Annahmen des Prototyps, die mit der Abnahme gelten (aus `LIESMICH.md` des Vorschlags):

1. **Verbotszeit je Stil:** „Farbig“ wird orange wie bisher; bei „Nur Bogen“ wird nur der Bogen orange, dazu „Verbotszeit bis …“ in Orange; „Schwarz-weiß“ bleibt ohne Farbe, die Verbotszeit steht im Text und ist im Bogen gestreift.
2. **Fehlende Farben:** Gelb, Braun, reines Signalrot, ein mittleres Grau. Bei allen nicht warmen Farben bleibt die Verbotszeit orange.
3. **Kontrast:** Jede Farbe erreicht 4,5 : 1. Kleinste Werte: hell 5,05 : 1 auf Weiß und 4,52 : 1 auf dem grauen Seitengrund (Grün), dunkel 5,03 : 1 auf der Zelle (Bordeaux), Schrift auf der dunklen Akzentfläche 5,21 : 1 (Bordeaux).
4. **Rosa, Rot und Gras:** Bei Beere und Bordeaux hebt sich die Verbotszeit dunkel schwächer ab, bei Gras hell in den vergangenen Abschnitten. Die Verbotszeit steht immer auch als Text da.
5. **Mono:** „Farbig“ und „Nur Bogen“ sehen fast gleich aus; Knöpfe aus Text unterscheiden sich nur durch die Schriftstärke.
6. **Sechs Varianten:** drei Stufen mal „Invertiert“.
7. **Widget:** Der Stil gilt auch für das Widget mit dem Bogen („Live“). Der Hinweis spricht vom „Widget mit dem Bogen“, weil das Widget auf dem iPhone „Vaqt“ heißt.

Beim Übernehmen in `design/` ergänzt (25.11.2026): Bei warmen Grundfarben werden auch die Marken der Verbotszeiten unter dem Balken der Dynamic Island violett. Im Vorschlag blieben sie orange (`#E0A84F`), obwohl die Entscheidung „überall“ lautet.

Quellen nach Ibrahim Gezer (24.11.2026), nur in der Doku (Entscheidung des Nutzers):

- Erster Text, „Kurzüberblick“:
  1. al-Mawsūʿa al-Fiqhiyya al-Kuwaytiyya, 7/180 und 7/181 (Sonnenstandszeiten, malikitische und schafiitische Abweichungen)
  2. al-Mawsūʿa al-Fiqhiyya al-Kuwaytiyya, 3/244 (nach Fadschr und Asr, die vier Schulen)
  3. Wahba al-Zuḥaylī, al-Fiqh al-Islāmī wa-Adillatuh, 2/1528 und 2/1529 (Totengebet)
  4. al-Rīmī, al-Maʿānī al-Badīʿa fī Maʿrifat Ikhtilāf Ahl al-Sharīʿa, 1/194 (Nachholen)
  5. al-Bayhaqī, al-Khilāfiyyāt (Taḥqīq al-Naḥḥāl), 3/300
  6. Fayṣal Āl Mubārak, Bustān al-Aḥbār Mukhtaṣar Nayl al-Awṭār, 1/338
- Zweiter Text, „Klassische Belege und Unterschiede der vier Schulen“ (Liste abgeschnitten):
  1. Ibn Qudāma, al-Mughnī (Taḥqīq al-Turkī), 2/513 (nach Fadschr und Asr; Nachholen) und 2/524
  2. Ibn Rushd al-Ḥafīd, Bidāyat al-Mujtahid wa-Nihāyat al-Muqtaṣid, 1/109 (Bericht von ʿUqba ibn ʿĀmir; malikitische und schafiitische Position)
  3. al-Kāsānī, Badāʾiʿ al-Ṣanāʾiʿ fī Tartīb al-Sharāʾiʿ (Stelle abgeschnitten)
  4. al-Shāfiʿī, al-Risāla (im Text genannt, Stelle fehlt)
- Dauer der Fenster (Recherche vom 24.11.2026, die tragenden Angaben selbst nachgelesen):
  - Diyanet, Fetva „Mekruh vakitler hangileridir …“: 40–50 / etwa 10 / 40–50 Minuten – https://kurul.diyanet.gov.tr/tr/fetva/mekruh-vakitler-hangileridir-hangi-vakitlerde-kaza-ve-hangi-vakitlerde-nafile-namaz-kilinmaz/0193c42d-52b7-7186-d5b4-f1d3c950ad73
  - TDV İslâm Ansiklopedisi, „Vakit“: 45–50 Minuten nach Sonnenaufgang – https://islamansiklopedisi.org.tr/vakit
  - JAKIM e-Solat: Dhuha = Syuruk + 25 Minuten – https://www.e-solat.gov.my/
  - Ibn ʿUthaymīn: 15–20 Minuten nach Sonnenaufgang, etwa 10 vor Zawāl (sekundär, islamqa.info 566728, fiqh.islamonline.net)
  - Ibn Bāz: 15–20, zur Vorsicht 30 Minuten vor dem Adhan zu Dhuhr – https://binbaz.org.sa/fatwas/12348
  - Dar al-Ifta (Ägypten): Fenster nur über den Sonnenstand, ohne Minuten – https://www.dar-alifta.org/ar/fatwa/details/11593
  - Die ganze Liste mit 20 Quellen und dem Stand jeder Angabe: `docs/vorschlaege/2026-11-24/recherche-dauer-verbotszeiten.md` (im Hauptordner, nicht eingecheckt).

## Änderungen nach der ersten Beta, entschieden am 17./18.11.2026

Rückmeldungen des Nutzers und von Ibrahim Gezer nach Build 0.1.0 (2). Der Nutzer hat sie im Prototyp angesehen (Artifact „Vaqt Änderungen 17.11.“, Kopie in `docs/vorschlaege/2026-11-17/`, nicht eingecheckt), korrigiert und am 18.11. abgenommen („Sonst kann man alles so weit übernehmen“). Beschreibung in Spec § 10, Bau in Phase 16 (Build 3) und Phase 17 (Wecker, Build 4).

- **Kerahat im Bogen:** „Auf der Spur, länger“ – Mindestlänge, damit kein Fenster unter einem Punkt verschwindet (vorher lag das vor Dhuhr ganz unter dem Dhuhr-Punkt).
- **Deutsch „Verbotszeit“** statt „Kerahat“ (Wunsch 18.11.).
- **Infopunkt ⓘ** an den Kerahat-Zeilen öffnet die Erklärung. Ein Zusatz in der Asr-Zeile („Farḍ noch erlaubt“) ist wieder weg, die Erklärung reicht.
- **Live-Aktivität:**
  - Deckkraft 30 % (zwischendurch 20 %, am Ende 30 %).
  - Orange ab Beginn der Verbotszeit (Auswahl „Orange ab Verbotszeit“).
  - Kein „Jetzt“ mehr, damit es überall gleich ist.
  - Zwei Aktivitäten bei Dhuhr und Maghrib (Auswahl „Zwei Aktivitäten (Empfohlen)“).
- **Überlappung:**
  - „Neueste oben“ und „Alte kompakt“ (beide empfohlen).
  - Nicht gewählt: Knopf „Ausblenden“ und eigener Server.
  - Getestet am 18.11. im Simulator: Die Widget-Erweiterung sieht die Aktivitäten der App nicht (`Activity.activities` leer) und kann sie deshalb nicht beenden.
- **Widget „Live“:** Deckkraft 30 %.
- **Slogan:** „Jedes Gebet zur rechten Zeit.“ (Auswahl unter vier Vorschlägen).
- **Onboarding Schritt 3:** Hinweis auf die Live-Aktivität und wo man sie abschaltet (Wunsch 18.11.).
- **Nachholen:**
  - Mann oder Frau. Bei Frauen werden Regel und Wochenbett abgezogen.
  - „Alles zurücksetzen“ mit Warnung. Zurückgesetzt wird alles: Zähler, Plan und Rechner. Diese Auslegung stammt von mir, der Nutzer hat nicht widersprochen.
- **Wecker zu Fadschr:** „Erst Build 4“, also eigene Phase 17.
  - Mit dem Plan für Phase 17 am 18.11.2026 entschieden:
    - Kein Schlummern; die Weckanzeige hat nur den Knopf zum Beenden.
    - Klang wählbar: Systemton oder kurzer Adhan (Wunsch: „Beides, man soll es sich aussuchen können“). Spec § 10.8 und Prototyp sind ergänzt.
    - Lehnt man die Erlaubnis ab, bleibt der Schalter aus und gesperrt, darunter „iOS-Einstellungen öffnen“ mit Hinweis.
- **Verse:** Die Entscheidung geht ans Sekretariat. Der Entwurf der Anfrage liegt in `docs/vorschlaege/2026-11-17/verse-sekretariat.md`. Am 18.11.2026 ist er an das Sekretariat übergeben (eigene Claude-Sitzung „Sekretariat“).
- **Offen vor dem App Store:** fachliche Prüfung der neuen religiösen Texte, also der Erklärung der Verbotszeiten und der Regel für Frauen beim Nachholen (Ibrahim).

## Änderungen vor der Beta, entschieden am 15.11.2026

Der Nutzer hat zwölf Änderungen gewünscht, im Prototyp angesehen, korrigiert und mit „Passt, umsetzen“ abgenommen. Beschreibung in Spec § 9, Bau in den Phasen 12–15 (`docs/BUILD-PLAN.md`).

- **Qibla-Toleranz:** ±40°, zusammen 80° (Auswahl „±40°, zusammen 80°“; die Empfehlung war ±20°).
- **Spenden:** „Erst nur der Hinweis“ – Onboarding-Seite und Seite „Unterstützen“ ohne Zahlung. Eine spätere Spende geht nach Apples Regeln über In-App-Kauf; dafür braucht es den Vertrag für kostenpflichtige Apps (Bank- und Steuerdaten), und mit Einnahmen gilt man in der EU eher als Händler (Anschrift und Telefon im Store). Links auf eigene Zahlungsseiten lehnt Apple außerhalb der USA in der Regel ab.
- **Spenden auch in den Einstellungen:** ja („Auch in den Einstellungen“).
- **Schritt für Schritt:** das ganze Gebet mit allen Rakʿas („Das ganze Gebet“).
- **Kerahat:** nur im Bogen eingezeichnet, die Uhrzeiten bleiben in den Zeilen (Korrektur nach dem ersten Entwurf mit Uhrzeiten im Bogen).
- **Obere Leiste:** mittig, Einstellungskreis rechts (Korrektur).
- **Nachhol-Rechner:** ganz unten (Korrektur nach dem ersten Entwurf oben).
- **Sprachen:** alle zwölf vorgeschlagenen zusätzlich – FR, NL, BS, SQ, AR, ID, UR, MS, BN, FA, RU, IT.
- **Tage vor und zurück:** dezent (Korrektur nach dem ersten Entwurf mit Kreis-Knöpfen und Pille).
- **Widgets:** derselbe Bogen in der Live-Aktivität; Halbkreis im rechteckigen Sperrbildschirm-Widget; neues mittleres Home-Widget im Stil der Live-Aktivität.
- **Hohe Breiten:** zusätzlich „Manuelle Winkel“.

Offen bzw. Annahmen:

- **Welches Widget bekommt den Halbkreis?** Gesagt: „Homescreen-Widget, also das große Sperrbildschirm-Widget“. Entschieden mit dem Plan für Phase 14: das rechteckige Sperrbildschirm-Widget („Das rechteckige (Empfohlen)“).
- **Übersetzungen der zwölf neuen Sprachen** sind KI-Entwürfe (Hilfsagenten, 15.11.2026), seit Phase 15 in der App: vor dem App Store von Muttersprachlern prüfen lassen, besonders die religiösen Begriffe (unten unter „Vor dem App Store“). Die festen Mehrzahlformen der Entwürfe (z. B. Bosnisch „{n} rekata“, Arabisch, Russisch „Дней: {d}“) sind seit Phase 15 Plural-Varianten im String Catalog, Quelle `PLURAL` im Prototyp.
- **Vers-Übersetzungen** gibt es nur für DE/TR/EN/ES (Platzhalter); die übrigen Sprachen fallen auf Englisch zurück, Arabisch zeigt keine Übersetzung – so entschieden am 15.11.2026 und so gebaut in Phase 15. Lizenzierte Übersetzungen je Sprache gehören zur Frage „Übersetzungen der Verse“ unten.
- **Neue Texte der Anleitung** (kurzes Sitzen, zweite Niederwerfung, erstes/letztes Sitzen) sind wie die übrige Anleitung fachlich ungeprüft. Seit Phase 13 tragen sie und alle übrigen Texte der Anleitung im String Catalog den Kommentar `TODO(review)` (unten unter „Texte der Anleitung“).
- **Duo:** Der Prototyp zeigt die neuen Elemente nur auf dem iPhone ausführlich; auf dem Duo gelten die Regeln aus Spec § 8 (Durchlauf als Vollbild, Tage-Navigation in der linken Spalte).

## Vor dem App Store

- **„App weiterempfehlen“** – erledigt mit 1.0 (9) am 14.12.2026: `APP_STORE_URL` = `https://apps.apple.com/app/id6835351684` (vorher die Einladung zu TestFlight); `scripts/check-archive` meldet keinen Hinweis mehr. In Version 1.0 ist der Link nicht zu sehen: Er steht nur auf der Seite „Unterstützen“ mit Geld, die Phase 26 ausblendet.

**Inhalte und Rechte**

- **Die zwölf neuen Sprachen** (Phase 15, Spec § 9.10): FR, NL, BS, SQ, AR, UR, ID, MS, BN, FA, RU, IT sind KI-Entwürfe vom 15.11.2026. Vor dem App Store liest je Sprache jemand mit Muttersprache alle Texte durch – besonders die religiösen Begriffe, die Anleitung (`TODO(review)`), die Mehrzahlformen in `PLURAL` und die Texte, die die App selbst zusammensetzt (Zeitspannen, Countdown, „Rakʿa 1 von 4“). Im String Catalog tragen sie den Status „Needs Review“ (`needs_review`); nach der Durchsicht wird er im Prototyp-Import auf `translated` gesetzt (`draftLanguages` in `scripts/import-strings.swift`). Dazu die Store-Texte und die Datenschutzerklärung, falls die App in diesen Sprachen im Store erscheinen soll.
- **Übersetzungen der Verse** (Phase 18, Spec § 11.1): Seit dem 24.11.2026 wörtliche Ausschnitte veröffentlichter Übersetzungen, eine vorläufige Auswahl. **Rechte – erledigt am 01.12.2026:** Tanzil und die Rechteinhaber haben der Nutzung in Vaqt, auch mit freiwilligen Käufen, zugestimmt (Stand 01.12.2026). Die Antworten liegen beim Inhaber und kommen nicht ins Repo; als Beleg für Apple (Richtlinie 5.2.1) aufheben. Angenommen ist, dass sie keine eigenen Bedingungen nennen. Die 15 Übersetzungen bleiben; Indonesisch bleibt die des Religionsministeriums über QuranEnc (Entscheidung „Übersetzung des Religionsministeriums nehmen“, 01.12.2026), mit Version `indonesian_affairs` 1.0.1 auf der Lizenzseite. **Offen:** ob die Ausschnitte mit „…“ zur Bedingung von QuranEnc passen, nichts auszulassen (Entwurf einer Anfrage in `docs/vorschlaege/2026-11-27/vers-lizenzen.md`, nicht im Repo). Vor dem App Store außerdem: die Ausschnitte von Menschen mit Muttersprache lesen lassen und entscheiden, welche und wie viele Verse die App zeigt. Der arabische Text entspricht dem von Tanzil (CC BY 3.0, Hinweis auf der Lizenzseite).
- **Adhan-Aufnahme** (Phase 18, Spec § 11.2): Seit dem 24.11.2026 eine Aufnahme, der Adhan von Ustadh Mmanga Muharram (DARSA TV, auf YouTube unter CC BY). Vor dem App Store: festhalten, wer die Rechte an der Aufnahme hält – am besten eine kurze schriftliche Zusage von DARSA TV oder dem Muezzin –, und entscheiden, ob es eine Fadschr-Fassung geben soll. Den Schnitt (welcher Teil des Adhan in 30 Sekunden passt) sollte jemand fachlich ansehen.
- **Texte der Anleitung** (Phase 5, Spec § 6.14): Niemand hat sie fachlich geprüft (Imam oder Gelehrter je Sprache). Offen sind auch eine neutrale Fassung oder Varianten je Rechtsschule und für Frauen, echte Illustrationen und Audio für die Formeln. Seit Phase 13 gehören die Texte von „Gebet Schritt für Schritt“ dazu (Spec § 9.6: Start, Stehen in Rakʿa 1–2, „Sprich dreimal“, kurzes Sitzen, zweite Niederwerfung, erstes und letztes Sitzen, Schluss). Im String Catalog tragen alle 43 Texte den Kommentar `TODO(review)`; `scripts/import-strings` setzt ihn (`walkReviewKeys`, `guideReviewKeys`).
- **Icon** (Spec § 6.9, § 13): Seit Phase 20 das endgültige Icon (entschieden am 25./26.11.2026, unten „App-Icon“), in jeder Grundfarbe. Ändert sich ein Icon, den Bildsatz `AppMark` mit `scripts/app-mark` neu erzeugen. Vor dem App Store:
  - **SF Symbols im Icon – erledigt am 26.11.2026:** Die fünf Symbole im Icon waren SF Symbols (`sun.horizon`, `sun.max`, `sun.min`, `sunset`, `moon.stars`), übernommen aus dem Platzhalter. Das Xcode and Apple SDKs Agreement § 2.10 und die HIG verbieten sie in App-Icons und Logos. Entscheidung am 26.11.2026: eigene Symbole „Vertraut“ (Antwort des Nutzers: „Vertraut besser“), gebaut vor dem Release („Jetzt, vor dem Release (Empfohlen)“) als Nachtrag zu Phase 20 (Spec v0.14 § 13.1, oben „App-Icon“), in allen 24 Icons und in `AppMark`. In die Golden Beta kommt das mit Build 0.9.1 (8), freigegeben am 26.11.2026 („Ja, Build 8“), bei „Intern“ und für „Extern“ eingereicht; Build 7 zeigt noch die SF Symbols.
  - Am Gerät in allen sechs Darstellungen ansehen (Prüfliste in `docs/BUILD-PLAN.md`, Phase 20).
- **Name** (Spec § 9.13): „Vaqt“ ist ein Arbeitsname (entschieden am 15.11.2026, „Vaqt als Arbeitsname (Empfohlen)“); den endgültigen Namen vor dem App Store festlegen. Im App Store gibt es schon:
  - „Vaqt“ (Huriye DIVARCI, Kategorie Lifestyle, seit 09/2026) – deshalb heißt der Store-Eintrag „Vaqt – Prayer Time“;
  - „Vaqt: Prayer Times & Qibla“ (Shokhabbos Makhmudov, eine Gebetszeiten-App, seit 05/2026, im deutschen Store „Vaqt: Gebetszeiten & Qibla“, letzte Version am 10.11.2026). Verwechslung und eine Ablehnung wegen Ähnlichkeit sind möglich.
  - Domains (geprüft am 15.11.2026, nichts gekauft): vergeben sind vaqt.com, vaqt.app, vaqt.co und vaqt-app.com; laut Registry frei sind unter anderem vaqt.de, vaqt.eu, vaqt.org, vaqt.net, vaqt.io und getvaqt.com.
  - In der App steht der Name in `T.appName` (alle 16 Sprachen) und in `CFBundleDisplayName` (`project.yml`, App und Erweiterung); Bundle-ID, App Group und Targets heißen weiter „gebetszeiten“.
- **App-Store-Link** (Phase 12): erledigt, siehe „App weiterempfehlen“ oben.
- **Datenschutzerklärung:** Der Text liegt auf Deutsch und Englisch in `docs/DATENSCHUTZ.md` und `docs/PRIVACY.md` (Beta-Vorbereitung). Vor dem App Store: auf Türkisch und Spanisch übersetzen und den Text prüfen lassen.
- **Seite „Datenschutz“ in der App:** Sie sagt wie im Prototyp, der Standort werde „nur auf diesem Gerät zur Berechnung verwendet und verlässt es nie“ (`privacyBody2`); ähnlich die Begründung der Standortabfrage (`alLocBody`). Für den Stadtnamen gehen die Koordinaten aber an Apple (MapKit), ebenso der Suchtext der Ortssuche. Die Datenschutzerklärung sagt das genau. Offen: den Text im Prototyp in allen vier Sprachen anpassen oder so lassen.
- **Lizenzen** (erledigt in Phase 13): Einstellungen › Über › Lizenzen nennt Amiri/Amiri Quran (SIL OFL 1.1) und Adhan Swift (MIT) mit Lizenztext; Herkunft und Prüfsummen in `docs/THIRD-PARTY.md`. Kommt ein weiterer fremder Teil dazu, gehört er auf diese Seite (`SoftwareLicense`).
- **Version** (Phase 7): seit dem 14.12.2026 1.0 (9), vorher 0.9.1 (Golden Beta) und 0.1.0. Die Zeile „Quellcode“ ist seit Phase 26 (12.12.2026) entfallen.
- **Rechtstexte auf vaqt.online** (Phase 26, Teil C, entschieden am 12.12.2026): Impressum `https://vaqt.online/impressum`, Datenschutzerklärung `https://vaqt.online/datenschutz` und `https://vaqt.online/privacy`; die Dateien in `docs/` sind die Vorlage. Seit dem 14.12.2026 online (alle drei 200) und in App Store Connect eingetragen (Support-URL, Datenschutz-URL je Sprache, Zeile „Impressum“ in der Beschreibung). **Offen:** Auf der Website stehen noch der Abschnitt zu Käufen und der Satz zum Abo; die Fassung ohne Käufe ist seit `4a19ee9` in `docs/`, der Betreiber der Website zieht sie nach.
- **mail@vaqt.online** (Phase 26, Teil C): In App Store Connect seit dem 14.12.2026 eingetragen (TestFlight-Feedback DE/EN, Kontakt der Beta-Prüfung und der App-Prüfung). **Offen:** dass eine Test-Mail ankommt – das Impressum verlangt eine erreichbare Adresse.
- **Türkische Texte:** Die Endung der Vorab-Erinnerung rechnet die App seit Phase 11 („12:53’te“). Jemand mit Türkisch als Muttersprache sollte die Texte einmal lesen.

**Unterstützen mit Zahlung** (Phase 24, Spec § 15)

- **Instagram-Logo** (Phase 26, Teil D): erledigt am 13.12.2026 – die Datei aus Metas Markenressourcen ist eingesetzt (`docs/THIRD-PARTY.md`).
- **Rechtstexte und In-App-Kauf** (Hinweis aus der Website-Sitzung, 13.12.2026) – **entschieden am 14.12.2026: „Absatz raus“.** Für 1.0 sind der Abschnitt „Unterstützen (In-App-Kauf)“, die Zeile zum Abo unter „Was auf deinem iPhone bleibt“ und der Halbsatz zum Kauf im „Kurz gesagt“ aus `docs/DATENSCHUTZ.md` und `docs/PRIVACY.md` entfernt, „Stand“ 14.12.2026; TestFlight bleibt drin. **Mit der Version, die die Unterstützung bringt, kommt der Abschnitt zurück** (Text in der Git-Geschichte vor dem Commit „Release 1.0 (9): Rechtstexte ohne Käufe“), ebenso auf vaqt.online.
- **Website vaqt.online und Instagram @vaqt.online** (Phase 26, Spec § 17): Die App verlinkt beide auf der Seite „Unterstützen“ (seit Teil D, vorher unter Einstellungen › Über), im App Store ist die Website die Marketing-URL. Solange das so ist, keine Bezahlung und kein Aufruf zum Unterstützen auf der Seite und im Kanal (Regel 3.1.1). Am 08.12.2026 gesehen: Die Seite sagt noch „gemeinnützig“ bzw. „non-profit“ (seit dem 27.11.2026 gilt „kostenlos“) und verlinkt die Einladung zu TestFlight; sie liegt nicht in diesem Repo – vor dem Release anpassen.
- **Version 1.0 ohne Käufe** (Phase 26, Spec § 15.6, oben „1.0 ohne Käufe“): Die Unterstützung ist ausgeblendet. Für 1.0 keine Produkte anlegen, Händlerstatus „kein Händler“, in den Store-Texten kein Hinweis auf die Unterstützung. Die folgenden Punkte gelten erst für die Version, die die Käufe bringt.
- **Produkte anlegen:** mit dem Skript für App Store Connect, erst nach dem Go des Nutzers; die 13 hohen Stufen (ab 1 499,99 €) erst nach Apples Freigabe hoher Preispunkte (Antrag stellt der Nutzer). Danach die Anzeigenamen in allen Sprachen, die Bildschirmfotos und den Hinweis für die Prüfung eintragen (`docs/APP-STORE.md`).
- **Länder der Käufe:** Laut Anhang B zum Vertrag (Stand 18.11.2026) führt Apple die Umsatzsteuer der Kunden nicht in allen Ländern selbst ab, darunter Pakistan, Jordanien, Kuwait, Katar, Algerien, Tunesien, Irak und Libanon; für Brasilien gilt laut Anhang C dasselbe. Zu entscheiden: Käufe überall anbieten oder nur in den Ländern aus Anhang B (die App selbst bleibt überall). Die Frage gehört zum Steuerberater, zusammen mit der Umsatzsteuer auf die Auszahlungen aus Irland (Anhang C, Abschnitt 16).
- **Händlerstatus nach dem Digital Services Act:** für 1.0 am 14.12.2026 „I'm not a trader“ eingetragen (für das ganze Konto, unter Business), auf das ausdrückliche Ja des Nutzers. Mit der Version, die Käufe bringt, neu entscheiden (dann als Händler mit Anschrift und Telefon wie im Impressum; Apple prüft mit Codes).
- **Impressum** (Phase 25, Spec § 16): in der App unter Einstellungen › Über › Impressum, im Netz `https://vaqt.online/impressum` (Vorlage `docs/IMPRESSUM.md`). Support-URL und Zeile „Impressum: …“ in der Beschreibung sind seit dem 14.12.2026 in App Store Connect eingetragen.
- **Steuerformulare:** W-8BEN und Steuerangaben in App Store Connect füllt der Nutzer selbst aus.
- **Am Gerät in der Sandbox:** Kauf, Abbruch, „Kaufen mit Erlaubnis der Eltern“, Abo abschließen, kündigen und auslaufen lassen, Käufe wiederherstellen, das goldene Icon und sein Rückfall nach dem Ende des Abos – sobald der Vertrag aktiv ist und die Produkte angelegt sind.
- **Texte im App Store und in TestFlight:** „kostenlos“ statt „gemeinnützig“, Links zur EULA und zur Datenschutzerklärung (`docs/APP-STORE.md`).
- **Vers-Übersetzung Indonesisch:** ob die Ausschnitte mit „…“ zur Bedingung von QuranEnc passen, nichts auszulassen (oben, „Übersetzungen der Verse“).

**Rechnung**

- **JAKIM und Kemenag** rechnen mit reinen Winkeln 20°/18°, ohne Sicherheitsminuten (entschieden am 10.11.2026). Beide sind gegen offizielle Tabellen zu prüfen. Bisher gibt es nur den Vergleich mit dem Mock für Jakarta: Kemenag liegt bis zu 3 Minuten daneben (Dhuhr 11:36 statt 11:39). Die Voreinstellung `singapore` von Adhan Swift – dieselben Winkel, Dhuhr +1, aufgerundet – läge näher (11:38).

**Am Gerät prüfen** – der Simulator kann es nicht:

- **App-Symbol der Live-Aktivität** (Phase 26, Teil E, 13.12.2026): in CarPlay (Auto oder Device Hub) und im Smart Stack der Uhr, auch bei gesenktem Handgelenk, ob links das helle Symbol statt eines schwarzen Felds erscheint. Zeigt die Uhr während der laufenden Live-Aktivität ein Symbol, obwohl die Fassung „klein“ dort keinen Kopf hat, zeichnet es wohl das System aus dem Icon der Uhr-App (`App/AppIcon.icon`, dunkel schwarz) – das ließe sich nicht im Code der Live-Aktivität ändern.

- **Kompass** (Phase 4): dass die Skala ruhig und in die richtige Richtung dreht, geografisch Nord mit und magnetisch Nord ohne Standortfreigabe, ab welcher Abweichung die Karte „Kompass kalibrieren“ erscheint (angenommen 25°), die Haptik beim Ausrichten, der Verbrauch bei offener Seite.
- **Mitteilungen** (Phase 8): die Aufnahmen als Mitteilungston, die Hintergrundaktualisierung über Tage (rollt das Fenster weiter?), Fokus und geplante Übersicht, die Gruppierung über mehrere Tage.
- **Widgets und Live-Aktivität** (Phase 9): der geplante Start über Stunden und Tage mit gesperrtem Gerät und beendeter App; wie schnell iOS ab Gebetsbeginn „Jetzt“ zeichnet (im Simulator bis zu zwei Minuten „0:00“); das Ende 15 Minuten nach Beginn ohne laufende App; der stille Hinweis, Apple Watch und StandBy; die Grenze von fünf Aktivitäten; getönte und klare Widgets; große Schrift (Phase 11: Die Texte wachsen bis zum 1,2-Fachen).
- **iPhone Duo** (Phase 10): Auf- und Zuklappen bei laufender App, auch beim Scrollen und mit offenem Sheet; der Wechsel in die Tischhaltung und ihr echter Winkel, die Haltung wie ein Buch; der Kompass außen und innen; Widgets und Live-Aktivität. Dazu der Abgleich innen (`duo/open-*`) mit dem Stand von Phase 11 und große Schrift innen – im Simulator braucht beides jemanden, der in Device Hub aufklappt. Seit der Beta-Vorbereitung ist die App nur noch für die Gerätefamilie iPhone gebaut, zu der das Duo gehört, vorher für iPhone und iPad: innen einmal ansehen, ob Querformat, Hochformat, Tischhaltung und Split View unverändert laufen.
- **Leistung und Akku** (Phase 11): Verbrauch am Gerät mit Instruments (Energy Log) – auf der Zeiten-Seite, mit offenem Kompass, mit laufender Live-Aktivität und über einen Tag mit Hintergrundaktualisierung. Im Simulator gemessen ist nur die CPU-Zeit („Annahmen in Phase 11“).
- **VoiceOver von Hand** (Phase 11): Geprüft sind der Baum der Bedienungshilfen und die Prüfung von Xcode, nicht VoiceOver selbst; einmal mit VoiceOver durch alle Seiten, Widgets und die Live-Aktivität gehen.
- **iOS 26:** Getestet ist mit iOS 27.2. Auf iOS 26, der Mindestversion, Leisten, Liquid Glass und die Silbentrennung ansehen.

## Braucht eine Entscheidung

Zurzeit nichts. Die Punkte 1 bis 6, die bis Phase 10 offen waren, sind entschieden (unten unter „Offene Punkte 1 bis 6“).

## Entschieden

### Entschieden mit dem Plan für Phase 15 am 15.11.2026

Der Plan für Phase 15 wurde am 15.11.2026 freigegeben („Freigeben, bauen (Empfohlen)“), über die Auswahl-Fragen:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Welche Ziffern auf Persisch und Arabisch? | „Wie das System (Empfohlen)“ | Die App schreibt Zahlen wie das System der Region: Persisch immer ۰–۹, Arabisch ٠–٩ dort, wo die Region es tut (z. B. Saudi-Arabien, Ägypten; auf Arabisch ohne passende Region 0–9), Urdu und Bengali 0–9. Das gilt einheitlich für Uhrzeiten, Countdown, Zahlen, Datum und die Ziffern in den Texten. Die Alternative war „Immer 0–9“. Der Prototyp mischt (Uhrzeiten 0–9, Zahlen und Datum über `Intl`). |
| Welcher Kalender in der Datumszeile? | „Wie die Region, Hijri nie doppelt (Empfohlen)“ | Die erste Zeile über dem Bogen, das kurze Datum eines anderen Tages, die Verse und das voraussichtliche Ende im Nachholen nehmen den Kalender der Region – auf Persisch den persischen (Spec § 9.10). Ist er selbst islamisch (z. B. `ar_SA`), bleibt es beim gregorianischen, weil darunter das Hijri-Datum steht. Die Alternative war „Immer gregorianisch“ wie bis Phase 14. |

Die Entscheidungen stehen in der Reihenfolge, in der sie fielen, die neuesten zuerst; die Antwort des Nutzers steht jeweils wörtlich in Anführungszeichen.

### Entschieden mit dem Plan für Phase 14 am 15.11.2026

Der Plan für Phase 14 wurde am 15.11.2026 freigegeben („Freigeben, bauen (Empfohlen)“), über die Auswahl-Fragen:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Welches Widget bekommt den Halbkreis? | „Das rechteckige (Empfohlen)“ | Das rechteckige Sperrbildschirm-Widget zeigt oben den Mini-Bogen (ARCS `acc`), darunter Gebet und Countdown (Spec § 9.11). Das mittlere Listen-Widget bleibt wie bisher. |
| Name des Widgets „Live“ in der Galerie | „„Vaqt“ wie die anderen (Empfohlen)“ | Kein neuer Text: In der Widget-Galerie heißen alle Widgets der App „Vaqt“. Die Alternative war ein eigener Name „Tagesbogen“ in vier Sprachen. |
| Wie oft rückt der Jetzt-Punkt in den Widgets? | „Alle 5 Minuten (Empfohlen)“ | Die Zeitleiste des Widgets „Live“ hat zwischen Fadschr und Ischa alle 5 Minuten einen Eintrag (auf volle 5 Minuten der Uhr), dazu einen an Beginn und Ende jedes Kerahat-Fensters (`WidgetTimeline.arcStep`); ein Tag hat rund 170 Einträge. Das kostet kein Budget von WidgetKit. Das Rechteck bekommt alle 10 Minuten einen Eintrag (`lockScreenArcStep`), die übrigen Größen nur zu den Ereignissen – siehe „Annahmen in Phase 14“. |

**Rechteck im Stil der Live-Aktivität**, Wunsch des Nutzers am 15.11.2026 vor der Abnahme: „Der Mini-Bogen soll mehr in die Mitte und vom Style mehr wie die Live-Aktivität aussehen.“ Umgesetzt im Prototyp (ARCS `acc`), in Spec § 9.11 und in der App: Bogen mittig, Gebete als Kreise mit Symbol, Jetzt-Punkt mit Ring, „Maghrib · 16:27“ und Countdown im Bogen, Kerahat gestreift; keine Uhrzeiten an den Enden (zu klein zum Lesen).

**Name „Vaqt“**, entschieden vom Nutzer am 15.11.2026 abends („Vaqt als Arbeitsname (Empfohlen)“, nach dem Hinweis auf die beiden vorhandenen „Vaqt“-Apps): Unter dem Icon und in der App steht „Vaqt“, in allen Sprachen gleich; der Store-Eintrag heißt „Vaqt – Prayer Time“. Nur der Name ist ersetzt, nicht das Wort („Gebetszeiten. Ruhig und genau.“, `disclaimer` und `noTimes` bleiben). Umgesetzt in Phase 14 (Spec § 9.13). Der endgültige Name ist offen, siehe „Vor dem App Store“.

### Entschieden mit dem Plan für Phase 13 am 15.11.2026

Der Plan für Phase 13 wurde am 15.11.2026 freigegeben („Freigeben, bauen (Empfohlen)“), über die Auswahl-Fragen:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Wo steht der Lizenzhinweis? | „Seite unter „Über“ (Empfohlen)“ | Neue Zeile „Lizenzen“ in Einstellungen › Über, darunter Amiri/Amiri Quran (SIL OFL 1.1) und Adhan Swift (MIT) mit Lizenztext im englischen Original. Die vier neuen Texte stehen in `T` des Prototyps; der Prototyp selbst zeigt die Seite nicht. Die Alternativen waren die iOS-Einstellungen (Settings.bundle) und nur die Lizenzdateien im Paket. |

Mit dem Plan freigegeben sind auch: Amiri 1.003 aus der Release von aliftype/amiri (Google Fonts liefert dieselbe Fassung), der Kommentar `TODO(review)` auch für die älteren Texte der Anleitung und die Referenzbilder `43`–`49`. Die Annahmen stehen unten unter „Annahmen in Phase 13“.

### Entschieden mit dem Plan für Phase 12 am 15.11.2026

Der Plan für Phase 12 wurde am 15.11.2026 freigegeben („Freigeben, bauen (Empfohlen)“), über die Auswahl-Fragen:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Wann gelten die „Manuellen Winkel“? | „Nur in hellen Nächten (Empfohlen)“ | Die Methode rechnet wie bei „Winkelbasiert“. Nur wenn diese Regel Fadschr oder Ischa des Tages bestimmt (Probe gegen „Nachtmitte“ wie bei der Info-Marke), gilt für diese Zeit der eigene Winkel, mit Winkel ÷ 60 der Nacht als Grenze (Adhan: eigene `fajrAngle`/`ishaAngle`, `.twilightAngle`). Im Winter ändert sich nichts; Moonsighting übergeht auch diese Regel. Die Alternative war „Das ganze Jahr“. |
| Was teilt „App weiterempfehlen“? | „App-Store-Link (Empfohlen)“ | Das Teilen-Menü bekommt die Adresse der App im App Store (`APP_STORE_URL`, bis zum Anlegen ein Platzhalter, oben unter „Vor dem App Store“). Ohne Adresse fehlt der Knopf. |

Mit dem Plan freigegeben sind auch seine Annahmen; sie stehen unten unter „Annahmen in Phase 12“.

### Beta-Vorbereitung ohne Konto, entschieden am 14.11.2026

Der Plan für die Beta-Vorbereitung ohne Konto wurde am 14.11.2026 freigegeben („Freigeben, bauen (Empfohlen)“), über die Auswahl-Fragen:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Bundle-ID und App Group | „Mit dem Konto festlegen (Empfohlen)“ | Die Platzhalter bleiben bis zum Konto; die Kennung hängt an dessen Inhaber (Person oder Verein). Sie steht nur noch in `project.yml`; Makefile, Skripte, UI-Hilfsprojekt, Hintergrundaufgabe und Protokoll lesen sie von dort. |
| Adresse der Datenschutzerklärung | „GitHub, beim Quellcode (Empfohlen)“ | Der Text liegt im Repo (`docs/DATENSCHUTZ.md`, `docs/PRIVACY.md`); die Adresse ist die der Dateien auf GitHub, sobald das Repo öffentlich ist – dort, wohin auch „Quellcode“ zeigen soll. |
| Sprachen von Datenschutzerklärung und TestFlight-Texten | „Deutsch und Englisch“ (die Empfehlung war „Deutsch“) | Beide liegen auf Deutsch und Englisch vor; Türkisch und Spanisch folgen vor dem App Store. |

Mit dem Plan freigegeben sind auch seine Annahmen; sie stehen unten unter „Annahmen in der Beta-Vorbereitung“.

### Entschieden mit dem Plan für Phase 11 am 13.11.2026

Der Plan für Phase 11 wurde am 13.11.2026 freigegeben („Freigeben, bauen (Empfohlen)“), über die Auswahl-Fragen:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Punkte 1, 3, 4 und 5 unten | „Ja, Hilfsprojekt ins Repo (Empfohlen)“ | Die Standards von 1, 3 und 4 gelten weiter; das UI-Hilfsprojekt liegt jetzt in `scripts/ui-harness` (`make harness`, `make capture`). |
| Türkische Endung in `notifReminderBody` | „Endung berechnen (Empfohlen)“ | `TurkishClockSuffix` hängt ’da, ’de, ’ta oder ’te nach dem letzten gesprochenen Zahlwort der Uhrzeit an: „12:53’te“, „15:36’da“, „14:00’te“. In `T` fiel dafür nur das feste „’de“ weg. Gilt auch für den Hinweis der Live-Aktivität. |
| Silbentrennung | „Wörterbuch von iOS (Empfohlen)“ | weiche Trennstriche aus dem Trennwörterbuch des Systems (`Hyphenation`) in den Zeilen der Listen und, bei großer Schrift, in Gebetskarte und Stepper-Zeilen; der String Catalog bleibt unverändert. Für Türkisch hat iOS kein Trennwörterbuch. |
| Platzhalter-Icon | eigene Antwort „Ich will als Entwurf die 5 Gebetszeiten im Prinzip das Symbol von den 5 Gebetszeiten möchte ich als Icon haben.“, nach drei Entwürfen „A Tagesbogen (Empfohlen)“ | der Bogen der Zeiten-Seite mit den fünf Markern und ihren Symbolen auf dem Verlauf des App-Zeichens; hell, dunkel und getönt (`scripts/app-icon.swift`). |
| Getönte Fläche in der senkrechten Leiste (Duo) | „Getönte Fläche (Empfohlen)“ – mit der Absprache „Lässt die Leiste des Systems es nicht zu, bleibt es beim Symbol“ | Versucht mit dem hervorgehobenen Glass-Stil und Akzent 17 %. Die Leiste des Systems zeichnet das Symbol darauf immer weiß – auf 17 % Akzent kaum lesbar, auf vollem Akzent im Dunkeln nur etwa 2 : 1; eine Farbe am Symbol übernimmt sie nicht. Deshalb bleibt es wie in Phase 10 beim Symbol in Akzent ohne Fläche. |
| Laufweite −0,41 px | „Laufweite des Systems (Empfohlen)“ | bleibt wie in den Phasen 2 bis 10: die Laufweite des Systems je Größe; kleine Texte sind etwas breiter als im Referenzbild. |
| Widgets bei großer Schrift | „Begrenzt mitwachsen“ (die Empfehlung war „Fest wie Prototyp“) | Die Texte der Widgets wachsen mit der Schriftgröße wie Fließtext, höchstens auf das 1,2-Fache, und nur so weit, wie der Inhalt passt (`WidgetTextScaling`). Die Live-Aktivität bleibt fest. |
| Kontrast auf der Karte des laufenden Gebets | „Schrift dort dunkler (Empfohlen)“ | Hell lag die Schrift dort unter 4,5 : 1 (Akzent 4,2, Kerahat-Text 4,15, Sekundärschrift 4,3). Jetzt ist sie 8 % dunkler (#1D7064, #8E5A11, #636367 – 4,8, 4,7, 4,9 : 1); die Zeiten am Bogen der Live-Aktivität sind voll weiß (5,2 statt 3,9 : 1). |
| Duo aufgeklappt für den Schlussabgleich | „Ohne innen abschließen“ | Die acht Bilder `duo/open-*` sind in Phase 11 nicht abgeglichen; innen lief der Abgleich zuletzt mit Phase 10. Außen (`duo/closed-*`) ist abgeglichen, auch bei AX5. |

Mit dem Plan freigegeben sind auch seine Annahmen; sie stehen unten unter „Annahmen in Phase 11“. Während der Phase lief die interne Platte voll (Auslagerung des Arbeitsspeichers und ein vorbereitetes macOS-Update); auf Wunsch des Nutzers („Duo herunterfahren (Empfohlen)“) wurde der Simulator „iPhone Duo“ heruntergefahren, gelöscht wurde nichts.

### Offene Punkte 1 bis 6

Diese Punkte standen bis Phase 10 unter „Braucht eine Entscheidung“.

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| 1. Umm al-Qura im Ramadan | Standard bestätigt am 13.11.2026 (Plan für Phase 11) | Ischa immer 90 Minuten nach Maghrib (`iMin:90`), wie im Prototyp, auch im Ramadan. In Saudi-Arabien gilt im Ramadan ein Abstand von 120 Minuten; Adhan Swift empfiehlt dafür eine eigene Korrektur von +30 Minuten. Die Antwort vom 10.11.2026 – „So wie es in Europa normal gehandhabt wird“ – ließ das offen. |
| 2. Moonsighting und die Regel für hohe Breiten | „Hinweis zeigen“ am 12.11.2026 (Plan für Phase 7) | Text `hlMoonsighting` unter „Hohe Breitengrade“. |
| 3. Banner „Standortzugriff aus – Stadt manuell gewählt“, solange noch keine Stadt gewählt ist | Standard bestätigt am 13.11.2026 | Das Banner bleibt; die Stadtzeile zeigt „Stadt wählen“, das Stadt-Sheet öffnet sich von selbst. Sobald eine Stadt gewählt ist, stimmt der Text. Der Prototyp kennt den Zustand nicht, `T` hat keinen anderen Text. |
| 4. Bundesländer in der Ortssuche | Standard bestätigt am 13.11.2026 | Städte und Verwaltungsgebiete: Mit „nur Städte“ fehlten Berlin, Hamburg und Wien, die der Dienst als Verwaltungsgebiet führt; dafür erscheinen auch Flächenländer wie „Bayern“, mit den Zeiten für ihre Mitte. |
| 5. Antippen beim Abgleich | „Ja, Hilfsprojekt ins Repo“ am 13.11.2026 | Das UI-Hilfsprojekt (ein UI-Test, der die installierte App startet, antippt, wischt, aufnimmt und den Baum der Bedienungshilfen schreibt) lag seit Phase 3 außerhalb des Repos; seit Phase 11 liegt es in `scripts/ui-harness`, mit Skripten für die Referenzbilder mit Tipp und den Befehlen `pages` und `audit`. |
| 6. Ton zum Sonnenaufgang | „Systemton“ am 12.11.2026 (Abnahme von Phase 8) | Steht die Glocke des Sonnenaufgangs auf „Ton“, spielt die Mitteilung den Systemton, auch beim Klang „Kurzer Adhan“; der Sonnenaufgang ist kein Gebet. |

### Abnahmen

| Phase | Abgenommen | Stand | Was dazukam oder offen blieb |
|---|---|---|---|
| 2 | 11.11.2026 | – | `-debugCatalog` steht auf Wunsch („ja“) auch in `CLAUDE.md` |
| 3 | 11.11.2026, „Abnehmen“ | `8ae0b32` | – |
| 4 | 12.11.2026, „Abnehmen“ | `0b279b7` | Kompass am Gerät |
| 5 | 12.11.2026, „Abnehmen, zusammenführen“ | `a47fbb7` | fachliche Prüfung der Anleitung |
| 6 | 12.11.2026, „Abnehmen“ | `ea6792c` | Spec § 6.12 und § 6.13 wie im Prototyp |
| 7 | 12.11.2026, „Abnehmen“ | `9a8b98f` | Ton am Gerät, Rechte der Aufnahmen |
| 8 | 12.11.2026, „Abnehmen“ | `2ed4a2e` | Ton zum Sonnenaufgang: „Systemton“ |
| 9 | 12.11.2026, „Abnehmen“ | `82d4690` | was nur ein Gerät zeigt (oben unter „Am Gerät prüfen“) |
| 10 | 13.11.2026, „Abnehmen, zusammenführen (Empfohlen)“ | `aaf8ea4` | was nur ein Gerät zeigt; die Breiten des Onboardings innen sind nur gerechnet |
| 11 | 14.11.2026, „Abnehmen“ | `72f865f` | `duo/open-*` nicht abgeglichen („Ohne innen abschließen“); was nur ein Gerät zeigt; für die Beta Konto, Kennungen und App Store Connect |
| 12 | 15.11.2026, „Abnehmen, Phase 13“ | `927a6df` | Duo nicht geprüft; Anleitung und Verse erst nach Phase 13 gegen v0.8; Live-Aktivität und Widgets mit Phase 14; `APP_STORE_URL` ist ein Platzhalter |
| 13 | 15.11.2026, „Abnehmen, Phase 14“ | `3b1a354` | VoiceOver von Hand, Duo und echtes Gerät nicht geprüft; fachliche Prüfung der Anleitung (43 Texte `TODO(review)`) |
| 14 | 15.11.2026, „Abnahme, und Phase 15 go“ | `9c8de98` | Rechteck nach Wunsch mittig im Stil der Live-Aktivität; Rechteck alle 10 statt 5 Minuten (10-MB-Grenze); Mitteilungen (`system/92`), Duo und echtes Gerät nicht geprüft; endgültiger Name vor dem App Store |
| 15 | 16.11.2026, „abgenommen“ | `d11db74` | Nachtrag nach Wunsch: Sonnenaufgang als Punkt im Bogen, gleich groß wie die Gebete, überall mit Bogen (Spec § 9.14); vorher auf Wunsch per Fast-Forward in `main` (`f51d0d5`); Widgets und Live-Aktivität in RTL nur im Katalog; Duo-Referenzen ohne Sonnenaufgang; Muttersprachler für die zwölf neuen Sprachen vor dem App Store |
| 16 | 18.11.2026, „Abgenommen“ | `e270627` | Am iPhone 18 Pro und Duo ausprobiert. Das Widget „Live“ bleibt deckend (iOS lässt Home-Widgets nicht durchscheinen; so abgenommen). Offen: fachliche Prüfung der Verbotszeiten-Erklärung und der Regel für Frauen (Ibrahim), die 13 Sprachen als KI-Entwurf, Phase 17 Wecker. Danach Build 0.1.0 (3). |
| 17 | 19.11.2026, „Abgenommen“ | `14088de` | Am iPhone Duo hat ein Test-Wecker geklingelt (18.11.2026). Offen: Stummmodus und Fokus ausdrücklich, der kurze Adhan als Weckton, die 13 Sprachen der vier neuen Texte als KI-Entwurf. Danach Build 0.1.0 (4). |
| 18 | 25.11.2026, „Abgenommen“ | `50711fb` | Verse, Adhan und Nachtrag (Klang, Stil, Rechtsschule, Onboarding) als ein Stand; am iPhone Duo installiert, Abnahme auf die Frage „Nimmst du Phase 18 nach der Hörprobe ab?“. Offen: Farben, Stile auf echten Hintergrundbildern und Live-Aktivität nach einem Wechsel des Stils am Gerät, Duo im Simulator und VoiceOver von Hand (laut Übergabe nicht geprüft); fachliche Prüfung der Verbotszeiten-Texte (Ibrahim); die 13 Sprachen der neuen Texte als KI-Entwurf; Rechte und Muttersprachler bei Versen und Adhan (siehe „Vor dem App Store“). Danach Build 0.1.0 (5). |
| Hotfix | 26.11.2026, „Abgenommen“ | `ba8782c` | „App weiterempfehlen“ und „Teilen“ beim Vers stürzten ab, sobald eine andere Grundfarbe als Petrol gewählt war: Die Farbe der Fenster (`WindowTint`) gehörte zum Main Actor, das Teilen-Blatt löst sie auf einer Warteschlange des Systems auf. Am iPhone Duo nachgestellt und mit Korrektur geprüft; Test `WindowTintTests`, Ablauf `hotfix-teilen-grundfarbe.txt` im UI-Hilfsprojekt. Danach Build 0.1.0 (6). |
| 19 | 26.11.2026, „Ok so ich möchte das jz alles zusammengeführt wir die nächste Version als 0.9.1 Golden Beta Intern und Extern veröffentlicht wird“, auf den Plan „Ja, starten“ | `3820e60` | Zusammen mit Phase 20 abgenommen und mit dem Hotfix in `main` zusammengeführt (`29b323b`), damit vor dem Release statt im ersten Update. Offen: CarPlay Simulator und StandBy von Hand (in Device Hub ausgegraut), CarPlay im Auto und der Smart Stack einer Apple Watch; wie die Live-Aktivität „klein“ mit dem Bogen im Auto wirkt. Danach Build 0.9.1 (7). |
| 20 | 26.11.2026, wie Phase 19 | `a06d79a` | Zusammen mit Phase 19 abgenommen; vorher als Debug-Build mit dem Hotfix auf dem iPhone Duo installiert. Offen: die Prüfliste am Gerät (`docs/BUILD-PLAN.md`, Phase 20: sechs Darstellungen, Mitteilungen, Spotlight, iOS 26); vor dem App Store die SF Symbols im Icon („Vor dem App Store“). Danach Build 0.9.1 (7). |
| 20, Nachtrag | 26.11.2026, „Ja, Build 8“ (auf die Frage, ob der Zweig nach `main` kommt und Build 8 an „Intern“ hochgeladen wird) | `fdbffd1` | Eigene Symbole „Vertraut“ statt SF Symbols in allen 24 Icons und in `AppMark` (Spec v0.14 § 13.1), per Fast-Forward in `main`. Am iPhone Duo angesehen; das neue Icon kam erst nach einem Neustart, weil iOS Icons zwischenspeichert. Die übrigen Punkte der Prüfliste (`docs/BUILD-PLAN.md`, Phase 20, Nachtrag) hat der Nutzer nicht einzeln bestätigt. Danach Build 0.9.1 (8), bei „Intern“ und für „Extern“ statt Build 7 eingereicht. |
| 21 | 01.12.2026, „Abnehmen“ (nach „Erst ansehen“ im Simulator der Uhr) | `7f1fbb2` | Im Simulator angesehen (Apple Watch Series 12, 46 mm, Live-Ansicht; Blättern mit Wischen). Auf „Ja, nach main“ per Fast-Forward in `main`, mit Phase 24 gepusht; Phase 24 (Unterstützen mit Zahlung) baut parallel und holt sich `main` danach. Offen: am Gerät Kompass, Haptik und der Abgleich im Hintergrund, dazu Always On, Dynamic Type, VoiceOver und von rechts nach links (Phase 23); geografisch oder magnetisch Nord auf der Uhr; die 13 Sprachen der drei neuen Texte als KI-Entwurf. |
| 24 | 01.12.2026, „Abnehmen“ (nach „Erst ansehen“ im Simulator) | `7895d26` | Im Simulator angesehen (iPhone 18 Pro, Live-Ansicht, Mock-Preise: Erinnerung, Kauf, Abo, goldenes Icon). Auf „Ja, nach main“ per Fast-Forward in `main`, auf „Ja, pushen“ mit Phase 21 gepusht. Offen: echte Käufe in der Sandbox am Gerät, Anlegen der Produkte mit dem Skript (API-Schlüssel des Nutzers), Länder der Käufe, Antrag hohe Preispunkte, QuranEnc-Frage zu „…“. |
| 25 | 01.12.2026, „Abnehmen“ (auf die Bilder nebeneinander: Impressum und Einstellungen unten, Arabisch, AX1) | `e984c44` | Impressum nach § 5 DDG (Spec v0.17 § 16) in der App und in `docs/IMPRESSUM.md`. Auf „Ja, nach main“ per Fast-Forward in `main`, auf „Ja, pushen“ gepusht, mit `docs/IMPRESSUM.md`. Offen: am Gerät E-Mail und Telefon antippen, VoiceOver mit deutscher Stimme; mit dem Release Support-URL und Zeile in der Store-Beschreibung eintragen. |
| 26 | 14.12.2026, „Abnehmen“ (nach den Bildern von A bis E und dem Nachtrag zu C) | `c7d4307` | Vaqt 1.0 ohne Käufe: Schalter, Seite „Unterstützen“ ohne Geld mit schlichtem Herzen, Website und Instagram (Logo von Meta), mail@vaqt.online, ohne „Quellcode“, Rechtstexte auf vaqt.online, App-Symbol der Live-Aktivität fest hell. Offen: die drei Seiten auf vaqt.online vor dem Release (404 am 13.12.), Test-Mail an mail@vaqt.online, Adressen in App Store Connect; Rechtstexte erwähnen noch den In-App-Kauf (mit dem Nutzer klären); CarPlay und Uhr am Gerät (Teil E). Per Fast-Forward in `main` am 14.12.2026 („Ja, nach main“) |

### Erste Beta, entschieden am 12.11.2026

Auf die Frage, wann die erste Beta über TestFlight kommen soll: „Erst nach Phase 11“ – die erste Beta enthält alles, nicht schon den Stand nach Phase 8. Zum Apple-Entwicklerkonto hieß es: „Ich kläre das noch.“ Was für den Upload fehlt, steht oben unter „Für die erste Beta“.

### Entschieden mit dem Plan für Phase 10 am 12.11.2026

Der Plan für Phase 10 wurde am 12.11.2026 freigegeben („Freigeben, bauen (Empfohlen)“), über die Auswahl-Fragen:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Duo-Simulator | „Ja, intern (Empfohlen)“, auf Rückfrage zum Runtime „Laden, alten behalten (Empfohlen)“ | Der installierte Runtime iOS 27.2 (Build 24B8117) schließt das Duo aus. Geladen ist zusätzlich iOS 27.2 Build 24B91016s (8,3 GB, eigene Kennung `…iOS-27-2-iPhone19-4`); iPhone 18 Pro und iPhone 17 laufen weiter mit 24B8117. Den Simulator „iPhone Duo“ hat CoreSimulator beim Installieren selbst angelegt. |
| Spec-Frage 17: Hochformat innen, Tischhaltung, Split View | „Alle drei“ | Alle drei laufen; wie sie aussehen, steht unten unter „Annahmen in Phase 10“ – ohne Entwurf und Referenzbild. |
| Stadt-Sheet für `duo/*-85` | „-debugTab city (Empfohlen)“ | Neues Debug-Argument: Das Stadt-Sheet öffnet sich beim Start über der Zeiten-Seite, einmal; so lassen sich auch `iphone/85` ohne Tipp nachstellen. Steht in `CLAUDE.md`, README und PROMPTS. |
| Auf- und Zuklappen | „Ich klappe selbst (Empfohlen)“ | Das Scharnier stellt nur der Schieberegler in Device Hub (`simctl` und XCUITest können es nicht). Die Freigabe der Bildschirmsteuerung für Device Hub kam zweimal als abgelehnt zurück; der Nutzer hat deshalb gedreht, halb geöffnet, Split View eingerichtet und zugeklappt. |

### Entschieden mit dem Plan für Phase 9 am 12.11.2026

Der Plan für Phase 9 wurde am 12.11.2026 freigegeben („Freigeben, -debugLiveActivity“). Zu Spec-Frage 16 und zum Vorlauf hat der Nutzer eigene Antworten gegeben und auf Rückfrage präzisiert.

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Spec-Frage 16: je Gebet oder je Tagesphase, auch Sonnenaufgang? | „30 min vor jedem Gebet und 10 min danach“, auf Rückfrage zum Fußtext „Doch 15 Minuten“ | Je Pflichtgebet eine Live-Aktivität, ohne Sonnenaufgang. Sie beginnt standardmäßig 30 Minuten vorher, zeigt ab Beginn „Jetzt“ und endet 15 Minuten nach Beginn – so wie Spec § 4 und der Fußtext `liveActFooter`. Der Teil zu Systemen vor iOS 26 entfällt: Die App braucht iOS 26. |
| Vorlauf | „30min standart nutzer kann aber auch beliebig einstellen“, dann „Längere Liste“ | Unter Einstellungen › Live-Aktivität stehen Aus, 10, 15, 20, 30, 45, 60, 90 und 120 Minuten vorher, Standard 30 (`NotificationPreferences.liveActivityChoices`). Der Prototyp und `iphone/79` zeigen nur Aus, 30 und 60 (`LIVE_OPTS`); die Texte sind dieselben (`off`, `minBefore`). |
| Ohne Ort oder ohne Zeiten | „Vorhandene Hinweise“ | Ohne Ort zeigen die Widgets „Stadt wählen“ (`citySheetTitle`), ohne Zeiten – etwa in der Polarnacht – den Hinweis der Zeiten-Seite (`noTimes`). Ring und Zeile zeigen dann nur Zeichen bzw. Namen der App. Keine Live-Aktivität. Kein neuer Text. |
| Ab Gebetsbeginn | „„Jetzt“ statt Countdown“ | Auf dem Sperrbildschirm steht „Maghrib · 16:27“ über „Jetzt“, in der Insel „Jetzt“ statt der Zeit, erweitert „Maghrib“ über „Jetzt“; der Bogen zeigt Maghrib als laufend. Es bleibt beim vorhandenen Text `now`. |
| Abgleich von `system/93`–`96` | „Freigeben, -debugLiveActivity“ | Neues Debug-Argument: genau eine Live-Aktivität, die zum nächsten Gebet, ab dem Start der App – auch außerhalb des Vorlaufs und mit Mock-Zeiten. Mit `-debugFixtureTimes` ohne dieses Argument plant die App keine (und beendet, was läuft), damit Aufnahmen keine auslösen. Die Widgets bekommen Mock-Zeiten und Debug-Uhr über die App Group. Neue Abschnitte im Katalog: `-debugCatalog widgets`, `live`. |

Mit dem Plan freigegeben sind auch seine Annahmen:

- **Nächstes Ereignis:** Die Widgets nennen dasselbe wie die Zeiten-Seite, also auch den Sonnenaufgang (`ph.next` im Prototyp). Das mittlere Widget listet die Zeiten des Tages, zu dem das nächste Ereignis gehört: nach Ischa die von morgen, nichts abgeblendet.
- **Ortspfeil** im mittleren Widget und in der Insel nur beim aktuellen Standort, wie auf der Zeiten-Seite.
- **Was von selbst läuft:** Countdown (`Text(timerInterval:)`), Ring, Balken und Minimal-Ring (`ProgressView(timerInterval:)`). Der Bogen der Live-Aktivität steht still, weil iOS Live-Aktivitäten nicht von selbst neu zeichnet: Er zeigt den Stand beim Start der Aktivität, ab Beginn den zum Gebetsbeginn; läuft die App, frischt sie ihn auf.
- **Hinweis beim Start:** iOS verlangt ihn für den geplanten Start. Er hat die Texte der Vorab-Erinnerung („Maghrib in 30 Minuten“ – „Maghrib beginnt um 16:27 Uhr.“) und keinen eigenen Ton.
- **Ende:** ActivityKit kennt kein geplantes Ende. Die App beendet eine Aktivität, sobald sie nach Gebetsbeginn läuft, und lässt sie bis 15 Minuten danach auf dem Sperrbildschirm stehen.
- **Name in der Widget-Galerie:** `appName`, ohne Beschreibung.

### Entschieden mit dem Plan für Phase 8 am 12.11.2026

Der Plan für Phase 8 wurde am 12.11.2026 freigegeben („Freigeben, -debugNotifications“), zu jeder Frage mit der Empfehlung.

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Ton ohne Aufnahme | „Systemton; Fadschr mit Stimme“ | Stimme 3 hat keine Aufnahme; eine Mitteilung mit „Ton“ spielt dann den Systemton. Fadschr spielt die Aufnahme der gewählten Stimme und nimmt die Fadschr-Variante, sobald es für sie eine gibt (`AdhanVoice.clipResource(fajrVariant:)`). |
| Zeitkritische Mitteilungen (Spec § 6.6) | „Nein, wie Prototyp“ | normale Mitteilungen (`interruptionLevel = .active`), kein Entitlement und keine Begründung für die App-Prüfung. Im Fokus kommen sie nur, wenn man die App dort erlaubt. |
| Hintergrundaktualisierung | „BGAppRefreshTask“ | Etwa einmal am Tag weckt iOS die App kurz, und sie plant neu (`BackgroundRefresh`). In der Info.plist stehen „Background fetch“ (`UIBackgroundModes`) und die Kennung `<Bundle-ID>.refresh` (`BGTaskSchedulerPermittedIdentifiers`), beides in `project.yml`. |
| Nach „Später“ im Onboarding | „Bei erster Änderung“ | Hat iOS noch nie gefragt, erscheint der Dialog des Systems einmal, sobald man eine Glocke antippt oder unter Einstellungen › Mitteilungen etwas ändert (Pro Gebet, Erinnerung, Live-Aktivität, Klang; nicht die Stimme im Adhan-Sheet). Damit ändert sich die Annahme aus Phase 7, dass nur das Onboarding fragt. |
| Abgleich von `system/92` | „Freigeben, -debugNotifications“ | Neues Debug-Argument: Mit Mock-Zeiten merkt die App echte Mitteilungen bei iOS vor, gemessen an der Debug-Uhr. Beim Start fragt sie nach der Erlaubnis und räumt zugestellte Mitteilungen ab. |

Mit dem Plan freigegeben sind auch seine Annahmen:

- **Fenster:** die nächsten 64 Mitteilungen in zeitlicher Folge (Spec § 6.4); eine Erinnerung nur zusammen mit ihrer Mitteilung. Mit den Startwerten zehn am Tag, gut sechs Tage; alle sechs mit Erinnerung gut fünf, ohne Erinnerung 10 bis 13 Tage.
- **Erinnerung:** spielt nie den Adhan. Bei der Glocke „Ton“ kommt sie mit dem Systemton, beim Klang „Lautlos“ und bei der Glocke „Lautlos“ ohne Ton, bei „Aus“ gar nicht.
- **Offene App:** Die Mitteilung erscheint als Banner mit Ton. Antippen öffnet die App dort, wo sie war.
- **Ort ohne Namen** (ohne Netz bestimmt): Im Text steht „Aktueller Standort“, wie auf der Zeiten-Seite.
- **Zeitangaben:** „jetzt“ und „vor 10 Min.“ zeichnet iOS selbst, in der Sprache des Geräts. `notifNow` und `notifAgo` aus `T` bleiben ungenutzt.

### Entschieden mit dem Plan für Phase 7 am 12.11.2026

Der Plan für Phase 7 wurde am 12.11.2026 freigegeben („Freigeben, Debug-Argumente“). Zum Adhan fragte der Nutzer zurück: „Gibt es nicht lizenzfreien Adhan, den du dir aus dem Internet beziehen kannst?“ – und wählte dann unter den gefundenen Aufnahmen „Beide laden“.

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Adhan-Aufnahmen | „Beide laden“ | Zwei freie Aufnahmen von Wikimedia Commons sind Platzhalter: Stimme 1 · Makkah spielt die ersten 27 s von „Beautiful adhan.ogg“ (CC0 1.0, hochgeladen 2022 von Adam-synagda, Herkunft unbekannt), Stimme 2 · Madinah „Oración Al-Azzan.ogg“ (gemeinfrei, hochgeladen von B9, aufgenommen 2005 in Medina, 30 s). Stimme 3 und die Fadschr-Variante laufen stumm wie im Prototyp; eine freie Fadschr-Aufnahme gibt es nicht. Die Lizenzangaben stammen von den Hochladenden und sind vor dem App Store zu prüfen (Spec § 6.5 bleibt offen). |
| Sprachwahl | „Eigene Wahl in der App“ | Seite „Sprache“ mit Deutsch, Türkçe, English und Español wie im Prototyp; die Wahl wirkt sofort. Texte des Systems – die Dialoge für Standort und Mitteilungen, das Teilen-Menü, „Abbrechen“ im Suchfeld – bleiben in der Sprache des Geräts. Die Sprachwahl in den iOS-Einstellungen bietet iOS nur an, wenn auf dem Gerät mehr als eine Sprache eingerichtet ist. |
| Moonsighting und hohe Breiten | „Hinweis zeigen“ | Ist Moonsighting gewählt, steht unter der Seite „Hohe Breitengrade“ zusätzlich: „Bei Moonsighting gilt diese Regel nicht – die Methode legt Fadschr und Ischa je nach Jahreszeit selbst fest.“ Neuer Text `hlMoonsighting` in `T` (DE, TR, EN, ES). |
| Aufruf für den Abgleich | „Debug-Argumente“ | `-debugTab` kennt zusätzlich die Seiten der Einstellungen (`method`, `asr`, `hl`, `adjust`, `perPrayer`, `reminder`, `live`, `sound`, `appearance`, `language`, `privacy`) und das Adhan-Sheet (`adhan`); neu ist `-debugOnboarding 1|2|3`. |

Mit dem Plan freigegeben sind auch seine Annahmen:

- **Liste:** Die Einstellungen sind die `List` des Systems, eingestellt wie das Stadt-Sheet (Zeilen 44 pt, 32 pt zwischen den Gruppen), mit `Toggle`, großem Titel und Zurück-Knopf des Systems.
- **„Pro Gebet“:** der eigene Segment-Baustein aus Phase 5 mit den drei Glocken, wie im Referenzbild und in der Anleitung.
- **Standort-Schalter:** an → aktueller Standort (fragt, falls noch nie gefragt); aus → die aktuelle Stadt bleibt als gewählte (`S.city = S.deviceCity`); verweigert → gesperrt, dazu „iOS-Einstellungen öffnen“.
- **Nach „Überspringen“:** Die Zeiten-Seite fragt beim ersten Erscheinen selbst nach dem Standort, weil sie ohne Ort nichts zeigen kann.
- **Mitteilungen:** Die Erlaubnis wird nur im Onboarding erfragt; verweigert, steht der Fußtext unter „Mitteilungen“. Erinnerung, Live-Aktivität und Klang werden nur gespeichert (Phase 8 und 9).
- **Stimme:** Die gewählte Stimme wird gespeichert; die Fadschr-Variante ist nur eine Vorschau im Player.
- **Methode in den Bildern:** Mit `-debugFixtureTimes` gilt die Automatik der Fixture-Stadt (Berlin → MWL); echt rechnet die App in Deutschland mit Diyanet.
- **Quellcode und Version:** Für „Quellcode“ gibt es noch keine Adresse (kein Remote); bis dahin ein Platzhalter in `project.yml` wie die Bundle-ID. Die Version kommt aus dem Bundle („0.1.0 (1)“; das Referenzbild zeigt „1.0 (1)“).
- **App-Zeichen** in Onboarding und Tagline: die Platzhalter-Zeichnung des Prototyps (`appGlyph`), bis Phase 11 das Icon bringt. Seit Phase 11 hat die App ein eigenes Platzhalter-Icon (Tagesbogen); das Zeichen in Onboarding und Tagline bleibt die Mondsichel der Referenzbilder.

### Entschieden mit dem Plan für Phase 6 am 12.11.2026

Der Plan für Phase 6 wurde am 12.11.2026 freigegeben („Freigeben, bauen“), mit den drei empfohlenen Antworten:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Speicher des Nachholens | „UserDefaults“ | Der Stand (`QadaLedger`) liegt als ein JSON-Eintrag in den UserDefaults der App, nicht in SwiftData – es ist ein einziger kleiner Datensatz. `CLAUDE.md` ist angepasst. |
| Nachholen ohne Einträge | „Ohne Zusammenfassung“ | Solange nichts eingetragen ist, fehlen Prozentkarte und Plan; Einleitung, „Nach Gebet“ und der Rechner stehen da. Ein neuer Text ist nicht nötig. Der Prototyp zeigte in diesem Fall „0 %“ und „Alles nachgeholt.“ |
| Texte der Verse | „String Catalog“ | `scripts/import-strings` liest neben `T` auch `VERSES` und `SURAH`. Übersetzungen und Surennamen stehen als Platzhalter im Katalog, jeder Eintrag mit dem Kommentar `TODO(placeholder)`. Der arabische Text und die Stellen (Sure, Vers) stehen in `PrayerCore`, weil sie in allen Sprachen gleich sind. |

Mit dem Plan freigegeben sind auch seine Annahmen. Die offenen Fragen der Spec § 6.12 und § 6.13 bleiben wie im Prototyp: sechs Platzhalter-Verse, ein Jahr zählt 365 Tage, Witr ist aus, keine Erinnerung, der Bereich lässt sich nicht ausblenden.

### Entschieden mit dem Plan für Phase 5 am 12.11.2026

Der Plan für Phase 5 wurde am 12.11.2026 freigegeben („Freigeben, bauen“), mit den drei empfohlenen Antworten:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Auswahl der Gebete | „Eigener Baustein“ | `SegmentedControl` sieht aus wie im Referenzbild: graue Spur, weißer Daumen, Punkt unter dem aktuellen Gebet. Der Segment-Picker des Systems kann den Punkt nicht zeigen, den die Spec verlangt (§ 3, „Prayer guide“). |
| VoiceOver beim Punkt | „Ja, ansagen“ | Das Segment des aktuellen Gebets sagt zusätzlich „Jetzt“, zwischen Sonnenaufgang und Dhuhr „Als Nächstes“ (die vorhandenen Texte `now` und `guideNext`). Im Prototyp ist der Punkt für Screenreader ausgeblendet. |
| Symbole unter „Vorher“ | „SF Symbols“ | `drop`, `sparkles`, `safari` (wie der Chip Qibla), `heart`; die gestrichelte Karte trägt `clock.arrow.circlepath` (wie der Tab Nachholen). Der Prototyp zeichnet eigene Linien. |

Mit dem Plan freigegeben sind auch: die Haltungsfiguren als SwiftUI-Shapes mit der Geometrie von `POSE` (Spec § 6.14 bleibt offen); ohne Zeiten zeigt die Anleitung Fadschr ohne Punkt, Status und Zeitfenster; der Daumen der Auswahl blendet in 0,2 s über, statt zu gleiten; die Katalog-Abschnitte `guide` und `steps`. Neue Texte brauchte die Phase nicht.

### Entschieden mit dem Plan für Phase 4 am 11.11.2026

Der Plan für Phase 4 wurde am 11.11.2026 freigegeben („Freigeben“). Damit gelten die drei empfohlenen Antworten und die Annahmen des Plans:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Standort verweigert und keine Stadt gewählt | Skala ohne Nadel, an der Stelle der Info-Zeile ein Textknopf „Stadt wählen“ | Der Knopf öffnet das Stadt-Sheet. Der Text ist `citySheetTitle`; ein neuer Text war nicht nötig. Die Titelzeile heißt dann nur „Qibla“. |
| Gerät ohne Kompass (Simulator, iPhone-App auf dem Mac) | Skala fest mit Norden oben, die Nadel zeigt die Richtung auf der Skala; Kursanzeige und Peilmarke entfallen, die Info-Zeile bleibt | Neuer Text `noCompass` in `T`, in der Statuszeile: „Kein Kompass verfügbar“ · „Pusula kullanılamıyor“ · „No compass available“ · „Brújula no disponible“. Das Aussehen des Prototyps ist unverändert. Der String Catalog hat damit 262 Einträge. |
| Standort verweigert, Stadt gewählt | magnetisch Nord | iOS liefert geografisch Nord nur zusammen mit dem Standort des Geräts. Ohne Freigabe weicht der Kurs um die örtliche Missweisung ab – in Mitteleuropa wenige Grad, anderswo mehr. |
| Ort | eigenes Modell `PlaceModel` statt `TodayModel` durchzureichen | Zeiten- und Qibla-Seite teilen sich das Modell. `TodayModel` behält seine Schnittstelle. |
| Kalibrierungskarte | bei ungültigem Kurs oder mehr als 25° Abweichung (`Heading.poorAccuracy`) | Apple nennt keine Schwelle; der Wert ist eine Annahme und am Gerät zu prüfen (siehe oben). |
| Debug-Argument `-debugQiblaAccuracy` | neu | Die Referenzbilder zeigen die Karte immer, die App nur bei ungenauem Kompass. Mit `-debugQiblaAccuracy 40` lässt sie sich nachstellen. |
| `-debugFixtureTimes` ohne `-debugQiblaHeading` | Kurs 99°, der Startwert von `S.qibla.heading` | wie die übrigen Startwerte von `S`. Für den Abgleich gelten die Werte der Bilder: 98° (`iphone/30`), 137° (`31`), 138° (`32`). |
| Entfernung unter 10 km | auf ganze Kilometer | Mit der Rundung auf 10 km stünde 1 bis 5 km vor der Kaaba „0 km“. Ab 10 km gilt die entschiedene Rundung auf 10 km. |
| Standort noch nicht bestimmt | „Qibla · Aktueller Standort“, Skala ohne Nadel | bis der Ort da ist |

### Entschieden mit dem Plan für Phase 3 am 11.11.2026

Der Plan für Phase 3 wurde am 11.11.2026 mit vier Vorschlägen freigegeben („Freigeben“). Damit gilt:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Symbol für den Chip „Anleitung“ | die Zeichnung des Prototyps: ein Gebetsteppich mit Mihrab-Bogen (`pray`) | Die Design Spec nennt für diesen Chip kein SF Symbol, und in den SF Symbols gibt es keines für Gebet oder Moschee; es gilt deshalb das Referenzbild. `GlassSymbol.prayerRug` zeichnet die Linien des Prototyps in einem Feld von 22 pt. „Zeiten“ zeigt `clock`, „Qibla“ `safari`. |
| Orte ohne Sonnenauf- oder -untergang | neuer Text `noTimes` in `T` (DE, TR, EN, ES), gezeigt an der Stelle von Bogen und Karten | „Für diesen Ort lassen sich heute keine Gebetszeiten berechnen, weil die Sonne nicht auf- oder untergeht.“ Der Prototyp hat dafür einen neuen Schlüssel bekommen, sein Aussehen ist unverändert. Der String Catalog hat damit 261 Einträge. |
| Gespeicherte Städte | Die Liste startet leer. Jede über die Suche gewählte Stadt wird gemerkt und ist dann auch ohne Netz wählbar. Löschen mit der Wischgeste der Liste. | Die fünf Städte aus `iphone/85` stehen nur mit `-debugFixtureTimes` da. Das Löschen geht über die Spec hinaus. Die Stadt, die gerade gilt, lässt sich nicht löschen. |
| Teilung der Phase | zwei Abschnitte in einem Durchgang | 3a: Leiste, Pager, Zeiten-Seite, Glocke, Toast, Abgleich `iphone/10` bis `22`. 3b: Stadt-Sheet, Standort, Ortssuche, `iphone/85`. |

Mit dem Plan freigegeben sind auch seine Annahmen; sie stehen unten unter „Annahmen in Phase 3“.

### Entschieden mit dem Plan für Phase 2 am 10.11.2026

Der Plan für Phase 2 wurde am 10.11.2026 mit vier Vorschlägen freigegeben („Freigeben“). Damit gilt:

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Aufnahmeweg für den Abgleich | neues Debug-Argument `-debugCatalog arc\|rows\|glass\|cards\|all`, nur in DEBUG | Die App zeigt den Katalog der Bausteine statt der Tabs. Bogen und Gebetskarten stehen im Zustand der übrigen Debug-Argumente. Dunkel und RTL kommen ohne eigenes Argument aus (`xcrun simctl ui … appearance dark`, `-AppleTextDirection YES -NSForceRightToLeftWritingDirection YES`). |
| Ring bei eng liegenden Markern | 1,5 pt sichtbar, wie im Referenzbild `iphone/22` | Die Spec nennt 3 pt. Der Prototyp zeichnet eine 3 pt breite Kontur, deren innere Hälfte unter der Füllung liegt (`paint-order: stroke`). |
| Stepper | eigener Baustein `StepperPill` wie in `iphone/60` | 94 × 32 pt, Radius 8, zwei Tasten mit eigenen VoiceOver-Texten (`qadaMinus`, `qadaPlus`, `stepLess`, `stepMore`). Der `Stepper` des Systems sieht in iOS 26 anders aus und kennt nur einen gemeinsamen Text. |
| `BellState` | liegt in `PrayerCore` | Ton, Lautlos, Aus mit der Reihenfolge der Glocke und der Voreinstellung des Prototyps. Phase 8 braucht den Stand ohne UI. |

### Entschieden am 10.11.2026

Die Entscheidung steht jeweils wörtlich in Anführungszeichen.

#### Automatische Methode je Land

- **Deutschland:** „Diyanet“ – statt MWL wie im Prototyp und im Vorschlag der Spec (§ 5, § 6.1).
- **Österreich:** „Ja, auch Österreich“ – ebenfalls Diyanet. Begründung: Die Zeiten von Diyanet sind in Deutschland und Österreich sehr verbreitet (DITIB).
- **Weitere Länder:** „Eigene Methode je Land“.

| Land | Methode |
|---|---|
| DE, AT, TR | Diyanet |
| ES | MWL |
| SA | Umm al-Qura |
| ID | Kemenag |
| US, CA | ISNA |
| EG | Egyptian |
| PK, IN, BD, AF | Karachi |
| MY | JAKIM |
| SG | Singapore |
| IR | Tehran |
| alle übrigen Länder und ohne Land | MWL |

Moonsighting gilt in keinem Land von selbst; die Methode lässt sich nur wählen. Die Zuordnung steht in `CalculationMethod.automatic(forCountryCode:)`.

- **Folge für die Referenzbilder:** `iphone/70` und `iphone/73` zeigen für Berlin „Automatisch · MWL“ (im Prototyp `CITIES.berlin.auto`). Die Fixture-Daten bleiben wie der Prototyp. Annahme für Phase 7: Mit `-debugFixtureTimes` gilt die Automatik der Fixture-Stadt (`FixtureTimes.City.automaticMethodID`), damit sich die Bilder nachstellen lassen; ohne das Argument gilt Diyanet.
- **Folge für die Zeiten:** Ohne eigene Wahl rechnet die App in Deutschland und Österreich mit Diyanet – siehe „Mock-Zeiten für Berlin“.

#### „In Mekka“

„Unter 1 km“ – statt der vorgeschlagenen 5 km (`Qibla.meccaRadiusKm`). Näher an der Kaaba zeigt die Qibla-Seite die Meldung statt der Nadel.

- **Folge für die Referenzbilder:** keine. Die Fixture-Stadt Mekka liegt an der Kaaba; `iphone/32` lässt sich weiter nachstellen.

#### Anleitung: Ende des Zeitfensters von Ischa

„Fadschr von morgen“ – statt Fadschr von heute wie im Prototyp (`ph.t[NEXT_OF[p]]`). Das Fenster liefert `Guide.window(of:in:at:)`.

- **Folge für die Referenzbilder:** keine. Mit den Mock-Zeiten bleibt es bei „18:17–05:16“, weil dort jeder Tag dieselben Uhrzeiten hat.

#### Simulator für Tests und Abgleich

„Iphone 18 pro“ – der Simulator „iPhone 18 Pro“ (iOS 27.2). `make` nimmt ihn als Standard; ein anderer lässt sich mit `SIM='…'` wählen.

- **Folge für die Referenzbilder:** Das iPhone 18 Pro hat wie das iPhone 17 402 × 874 pt (1206 × 2622 px bei 3x). Die Referenzbilder sind 390 × 844 pt groß – der Bildschirm ist 12 pt breiter und 30 pt höher. Ein Vergleich Pixel auf Pixel geht damit weiterhin nicht: Verglichen werden Abstände, Größen, Farben und Texte der Bausteine, nicht die Lage im ganzen Bild.

#### Mock-Zeiten für Berlin

„Ja, so lassen“ – die Mock-Zeiten bleiben unverändert. Sie sind die Zahlen der Referenz-Screenshots.

Der Prototyp zeigt für Berlin 05:16 · 07:14 · 11:52 · 14:00 · 16:27 · 18:17 und nennt MWL als Methode. Für den 10.11.2026 rechnet die App:

| Methode | Fadschr | Sonnenaufgang | Dhuhr | Asr | Maghrib | Ischa | größte Abweichung vom Mock |
|---|---|---|---|---|---|---|---|
| MWL, die Methode des Prototyps | 05:21 | 07:19 | 11:51 | 13:55 | 16:21 | 18:13 | 6 Minuten (Maghrib) |
| Diyanet, die Automatik der App | 05:21 | 07:12 | 11:55 | 13:59 | 16:28 | 18:13 | 5 Minuten (Fadschr) |

Die Berliner Mock-Zeiten passen eher zum 6./7. November. Die übrigen vier Städte liegen höchstens 4 Minuten neben der Rechnung. Der Test `FixturePlausibilityTests` erlaubt ±5 Minuten: mit der Methode des Prototyps und Berlin-Maghrib als benannter Ausnahme, mit der Automatik der App ohne Ausnahme.

- **Folge für die Referenzbilder:** Ohne `-debugFixtureTimes` zeigt die App für Berlin am 10.11.2026 andere Zahlen als die Screenshots, z. B. Sonnenaufgang 07:12 statt 07:14 und Maghrib 16:28 statt 16:27.

#### Bestätigt, wie es war

| Punkt | Entscheidung | Was das heißt |
|---|---|---|
| Regel für hohe Breiten | „Winkelbasiert“ | wie im Prototyp (`hlRule:'angle'`) und im Vorschlag der Spec § 6.2. Adhan Swift würde oberhalb von 48° das Siebtel der Nacht empfehlen. |
| Hijri-Datum | „Um Mitternacht“ | Das Datum wechselt zusammen mit dem gregorianischen, nicht bei Maghrib. Zur Korrektur um ±1 Tag siehe Spec § 6.7. |
| Name der App | „Überall ‚Gebetszeiten‘“ | Unter dem App-Symbol steht in jeder Sprache „Gebetszeiten“, auch wenn `T` vier Namen enthält (Spec § 6.9). **Überholt am 15.11.2026:** „Vaqt“ in allen Sprachen (Spec § 9.13, oben unter „Entschieden mit dem Plan für Phase 14“). |
| Tableiste | „Systemverhalten“ | Die System-`TabView` bleibt. Sie weicht von den Referenzbildern ab: 274 pt breit und mittig statt 346 pt, gefüllte Symbole statt Umrissen, 21 pt statt 22 pt Abstand zum unteren Rand (gemessen auf dem iPhone 17, iOS 27.2). Die Höhe stimmt mit 62 pt. |
| Entfernung zur Kaaba | „Ja, so lassen“ | Die Anzeige rundet auf 10 km, wie die Werte des Prototyps (4130, 2410, 4600, 7920 km). `PrayerCore` liefert die Entfernung ungerundet, für Berlin 4130,2 km. |
| Ausrichtung | „Ja, so lassen“ | nur Hochformat. Phase 10: Die Info.plist bleibt so; auf dem inneren Display des iPhone Duo zeigt iOS die App trotzdem quer und hoch (siehe „Annahmen in Phase 10“). |
| Nachholen | „Ja, so lassen“ | Die App startet leer: kein Zeitraum, nichts offen, 5 Gebete pro Tag, ohne Witr. `iphone/60` und `61` zeigen die Beispielzahlen des Prototyps; die gibt es nur in DEBUG (`QadaLedger.prototypeSample`). Annahme für Phase 6: Mit `-debugFixtureTimes` zeigt die Seite sie. |
| JAKIM und Kemenag | „Ja, so lassen“ | reine Winkel 20°/18°. Vor der Veröffentlichung gegen offizielle Tabellen zu prüfen, siehe oben. |

## Annahmen beim Release 1.0 (9), 14.12.2026

- **Länder:** alle außer China (Festland), weil dort eine ICP-Nummer fehlt (174 Länder, künftige automatisch). Malaysia und Indonesien sind dabei – Option A aus der Recherche vom 01.12.2026 (`docs/vorschlaege/2026-11-27/korantext-malaysia-indonesien.md`, nicht im Repo): bei einer Beanstandung die Verse im betroffenen Store ausblenden oder das Land abwählen. Dem Nutzer vor dem Einreichen genannt.
- **Kategorie:** Lifestyle, zweite Kategorie Reference. Dem Nutzer in der Liste vor dem Einreichen genannt.
- **Hauptsprache English (U.S.)** statt Deutsch (Auswahl des Nutzers „Englisch Haupt, plus Deutsch“): Länder ohne passende Sprachfassung zeigen Englisch.
- **Bildschirmfotos:** die Store-Bilder des Nutzers vom 30.11.2026, für die Pflichtgröße 6,1″/6,3″ von 1320 × 2868 auf 1206 × 2622 verkleinert; die Bilder zeigen noch nicht das schlichte Herz aus Phase 26. Uhr-Bilder aus dem Simulator („Heute“ und „Qibla“, ohne „Jetzt“, weil sich die Uhrzeit des Uhr-Simulators nicht festlegen lässt).
- **Mac mit Apple-Chip:** aus (Auswahl des Nutzers „Mac aus“), weil auf dem Mac nicht getestet.

## Annahmen in Phase 26

Gebaut am 08.12.2026 auf `claude/eager-euclid-0f6029` (ab `main` = `475f141`), Spec v0.18 § 15.6. Abgleich im Simulator (iPhone 18 Pro, iOS 27.2) in `docs/REFERENCE-CHECK.md`.

### Was mit den Referenzbildern übereinstimmt
- **Onboarding Schritt 5** (`iphone/06-onboarding-5-free`): der Text ohne den Satz zu Einstellungen › Unterstützen; Herz, Titel, Chips und Knopf wie bisher.
- **Einstellungen** (`70`, `71-settings-middle`, `72-settings-bottom`): Nach „Mitteilungen“ folgt direkt „Über“; die Gruppe „Vaqt unterstützen“ fehlt, auch im Baum der Bedienungshilfen.
- **Stil** (`87-settings-style`) ohne den Schalter „Goldenes App-Icon“, **Zeiten-Seite** (`10`) ohne Erinnerung und Herz.
- **Gegenprobe:** Mit `-debugSupport` sind Erinnerung (`28`), Herz, Zeile und der Text mit dem Verweis wieder da; die Bilder von Phase 24 bleiben damit prüfbar.
- **Zeile „Website“** (Teil B, `72-settings-bottom`): erste Zeile unter „Über“ mit `vaqt.online` und Pfeil; Antippen öffnet die Seite in Safari, auf Arabisch gespiegelt.
- **Teil C** (`72-settings-bottom`, `89-settings-imprint`): „Instagram“ mit `@vaqt.online` nach „Website“, keine Zeile „Quellcode“; Antippen öffnet instagram.com in Safari (im Simulator gibt es die Instagram-App nicht). Im Impressum mail@vaqt.online, bei AX5 in einer Zeile.

### Was abweicht und bleibt
- **Umbruch in Schritt 5:** Die App bricht nach „es –“ um, das Bild nach „vollständig“ – SF Pro läuft breiter als die Schrift der Referenzbilder, wie in allen Phasen.
- **Lizenzen:** Zwischen „Impressum“ und „Version“ steht in der App weiter „Lizenzen“ (seit Phase 13 nur in der App).

### Annahmen in der Umsetzung
- **Der Schalter** ist eine Konstante im Paket Features (`SupportAvailability.isOffered`), keine Build-Einstellung (Auswahl des Nutzers). Er gilt für Release und DEBUG gleich; nur `-debugSupport` und `-debugTab support` schalten die Unterstützung in DEBUG trotzdem ein. `-debugTab support` ohne Mock-Zeiten nimmt wie vorher den App Store, damit der Test mit `App/Support.storekit` in Xcode bleibt.
- **Was am Store hängt:** Die App fragt nicht die Konstante an vielen Stellen, sondern ob es einen `SupportStore` gibt. Zeile, Seite, Erinnerung, Herz, Abzeichen, Schalter „Goldenes App-Icon“ und der Text von Schritt 5 folgen ihm; deshalb zeigt ein DEBUG-Build mit `-debugSupport` auch wieder `ob4Body`.
- **Goldenes Icon:** Ohne Store schaltet die App ein gespeichertes `supporterIcon` beim Start aus. Das gibt es nur aus Entwicklungs-Builds von Phase 24; keine ausgelieferte Version hatte Käufe.
- **Erinnerung:** Ohne Store merkt sich die App keinen ersten Start. Kommt die Unterstützung mit einer späteren Version, zählen die 10 Tage ab deren erstem Start (Spec § 15.4: „first launch of a version with this feature“).
- **Was im Paket bleibt:** der Code von Phase 24 mit Tests, das goldene Icon `AppIcon-supporter` (eins der 24 alternativen Icons, unsichtbar ohne Abo), die Texte der Unterstützung im Katalog und `scripts/asc-support-products`. `App/Support.storekit` gehört nur zum Schema in Xcode, nicht ins Paket der App.
- **„App weiterempfehlen“** fällt mit der Seite weg (Auswahl des Nutzers); `APP_STORE_URL` bleibt in `project.yml`, für später.
- **Lizenzhinweis der Vers-Übersetzungen:** „including with voluntary purchases“ bleibt; er beschreibt die Zusage der Rechteinhaber, nicht die App.
- **Teil D (Spec § 15.6):** Ob es eine Seite „Unterstützen“ ohne Geld gibt, hängt wie alles andere am `SupportStore`: ohne ihn `SupportFreePage` und das schlichte Herz, mit ihm Phase 24 (goldenes Herz nur mit Abo). Die Seite ohne Geld hat kein eigenes Startargument; man erreicht sie über das Herz oder die Zeile in den Einstellungen (`-debugTab support` schaltet die Käufe ein). Das Herz ist schlicht wie gewünscht; damit es auf hellem und dunklem Grund auffindbar bleibt, hat es einen leichten Schatten (hell) bzw. Schein (dunkel) – kein Kreis, kein Rand. In der senkrechten Leiste des iPhone Duo zeichnet das System die Knöpfe der Leiste selbst. „Mehr von Vaqt“ steht mit Käufen unter „App weiterempfehlen“; das ändert das untere Ende der Bilder von Phase 24. Der Instagram-Glyph ist die Datei aus Metas Markenressourcen (schwarz hell, weiß dunkel, als Vektor); der Prototyp zeichnet ihn nach (`IG_GLYPH`).
- **Zeile „Instagram“ (Teil C, Spec § 17):** nach „Website“, Untertitel „@“ und der Name des Kanals aus der URL (`@vaqt.online`, nicht übersetzt); der Titel `instagram` ist der Markenname, in allen 16 Sprachen „Instagram“ wie `appName`. Nur ein Link: kein SDK, keine Einbettung, kein Logo. Die Zeile „Quellcode“ entfällt samt `SOURCE_CODE_URL`; `scripts/check-archive` prüft jetzt `WebsiteURL` und `InstagramURL` und meldet ein übrig gebliebenes `SourceCodeURL` als Fehler. Der Debug-Katalog zeigt die Website statt des Quellcodes.
- **mail@vaqt.online (Teil C):** in Impressum (App, Prototyp, `docs/IMPRESSUM.md`), Datenschutzerklärung (deutsch und englisch, „Stand“ 12.12.2026) und Spec. Unverändert: die Adresse der Commits in Git, die historische Notiz dazu oben und `docs/vorschlaege/`.
- **Zeile „Website“ (Teil B, Spec § 17):** erste Zeile unter „Über“, Untertitel die Adresse ohne Protokoll (`vaqt.online`, aus der URL, nicht übersetzt); der Titel `website` in 16 Sprachen, ab Französisch Entwurf. Die App öffnet die Seite im Browser und sendet selbst nichts; „Keine Daten erfasst“ und die Datenschutzerklärung bleiben unverändert.
- **Texte:** `ob4BodyNoSupport` auf Deutsch, Türkisch, Englisch und Spanisch geschrieben, die zwölf Sprachen ab Französisch als Entwurf („Needs Review“), gebaut aus dem ersten und letzten Teil der bisherigen Übersetzung von `ob4Body`.

### Was sich im Simulator nicht prüfen lässt
- App Store Connect: dass für 1.0 keine Käufe angelegt sind und der Händlerstatus „kein Händler“ gilt – das trägt der Nutzer ein.
- Ob „Instagram“ am Gerät die Instagram-App öffnet (wenn sie installiert ist) und ob mail@vaqt.online Mails empfängt.

## Annahmen in Phase 25

Gebaut am 01.12.2026 auf `claude/intelligent-mcnulty-440f78` (ab `main` = `fc37785`), Spec v0.17 § 16. Abgleich im Simulator (iPhone 18 Pro, iOS 27.2) in `docs/REFERENCE-CHECK.md`.

### Was mit den Referenzbildern übereinstimmt
- **Seite „Impressum“** (`iphone/89-settings-imprint`, hell und dunkel): Köpfe „Angaben gemäß § 5 DDG“ und „Kontakt“, Name und Anschrift in vier Zeilen, „E-Mail“ und „Telefon“ mit dem Wert in der Grundfarbe; die Gruppen liegen wie auf den übrigen Unterseiten 17 pt tiefer (Leiste des Systems), sonst auf 1–2 pt.
- **Einstellungen unten** (`72-settings-bottom`): die Zeile „Impressum“ unter „Datenschutz“; Antippen öffnet die Seite (UI-Skript `phase-25-imprint.txt`). Von jedem Tab sind es damit zwei Schritte.
- **Arabisch:** Die Seite spiegelt sich; „77855 Achern“, E-Mail und Telefon behalten ihre Reihenfolge.

### Was abweicht und bleibt
- **Lizenzen:** Zwischen „Impressum“ und „Version“ steht in der App „Lizenzen“, die es seit Phase 13 nur in der App gibt.
- **Trennlinie** zwischen E-Mail und Telefon: Sie endet wie in allen Listen der App 16 pt vor dem rechten Rand; im Prototyp reicht sie bis an den Rand.
- **Schrift:** SF Pro gegen die Schrift der Referenzbilder, wie in allen Phasen.

### Annahmen in der Umsetzung
- **Deutsch in jeder Sprache:** auch die Köpfe und „E-Mail“, „Telefon“; übersetzt ist nur der Titel `imprint`, wie bei den Lizenztexten auf Englisch. Für VoiceOver sind die Texte als Deutsch markiert (`AttributedString.languageIdentifier`).
- **Der Titel in 15 Sprachen** ist ein Entwurf (TR „Künye“, EN „Legal Notice“, ES „Aviso legal“, FR „Mentions légales“, RU „Выходные данные“ …); die zwölf ab FR stehen als „Needs Review“ im Katalog.
- **Von rechts nach links** isoliert die App jede Zeile der Anschrift (U+2066 … U+2069), sonst stünde dort „Achern 77855“. Das tut sie nur dann, damit eine kopierte Anschrift sonst keine unsichtbaren Zeichen enthält; E-Mail und Telefon sind immer isoliert.
- **Große Schrift:** Ab den AX-Größen stehen Titel und Wert der beiden Kontaktzeilen untereinander und der Wert bleibt in einer Zeile. Ohne das brach iOS bei AX1 die Adresse als „vaqt@m-yil- / maz.com“ um, mit einem Trennstrich, der wie ein Teil der Adresse aussieht. Bei AX5 wird die Adresse auf rund 70 % verkleinert und ist dann noch größer als bei AX1; Spec § 16.2 und der Prototyp („Große Schrift“) sind nachgezogen.
- **Prüfung der Bedienungshilfen:** Xcode meldet für „Telefon“ und die Nummer „Dynamic Type font sizes are partially unsupported“; beide wachsen mit der Schrift (Aufnahmen bei AX1, AX3 und AX5). Als Hinweis gewertet wie die Meldungen dieser Art seit Phase 11.
- **Telefon** als `tel:+491705913978`: iOS fragt vor dem Anruf. **E-Mail** öffnet Mail.
- **`docs/IMPRESSUM.md`** hat unter den Angaben einen kurzen Absatz „Legal notice“ auf Englisch für die englische Store-Seite und Links zur Datenschutzerklärung; die Telefonnummer steht dort als Text.
- **Kaltstart im Simulator:** Unter hoher Last des Macs (Lastmittel über 100 durch andere Sitzungen) brauchte die App 8–17 s bis zum ersten Bild, mit „Datenschutz“ ebenso; Aufnahmen deshalb mit `WAIT=20`.

### Was sich im Simulator nicht prüfen lässt
- Antippen von E-Mail und Telefon: Der Simulator hat weder Mail noch Telefon. Am Gerät: Mail öffnet sich mit der Adresse, beim Telefon fragt iOS, ob es anrufen soll.
- VoiceOver mit deutscher Stimme, wenn die App in einer anderen Sprache läuft.

## Annahmen in Phase 24

Gebaut am 01.12.2026 auf `claude/phase-24-unterstuetzen-f2635d` (ab `main` = `0f5c455`, nach Phase 21 per Rebase), Spec v0.16 § 15. `make test` grün: auf dem iPhone-Simulator 1210 (PrayerCore 523, DesignSystem 300, Features 387; vorher 1161), auf dem Simulator der Uhr 13 und PrayerCore noch einmal (523). `make check-strings` und `make check-icons` in Ordnung (24 Grundfarben und das goldene Icon), `make build` ohne Warnungen.

### Was mit den Referenzbildern übereinstimmt
- **Seite „Unterstützen“** (`iphone/83-settings-support`, `-amounts`, `-low`, `-thanks`, `-sub`, `-sub-ending`): Kopf mit Abzeichen, „Wofür“, Hinweiskarte, „Einmalig“ mit Minus, Plus und Preis-Knopf, „Monatlich“ mit Fußzeile und Links, „Käufe wiederherstellen“, „App weiterempfehlen“, Fußnote – Aufbau, Texte und Abstände wie im Prototyp (Aufnahmen im Simulator daneben gelegt, `docs/REFERENCE-CHECK.md`).
- **Zeiten-Seite:** das goldene Herz links in der Leiste (`29-home-supporter`), die Erinnerung unter dem Datum (`28-home-support-reminder`); X blendet sie aus.
- **Einstellungen:** Abzeichen hinter „Vaqt unterstützen“, das goldene Zeichen über der Tagline (`72-settings-bottom-supporter`); Stil mit dem Schalter „Goldenes App-Icon“ und dem gesperrten Schalter der Grundfarbe (`87-settings-style-supporter`).
- **Im System** (UI-Hilfsprojekt): Herz öffnet „Unterstützen“, dreimal Plus ergibt 5,99 € bei gleich breitem Knopf, Kauf mit Mock-Preis zeigt den Dank; der Schalter unter Stil wechselt beim Verlassen der Seite das Icon (Hinweis von iOS mit dem goldenen Icon), und nach dem Ende des Abos stellt die App beim nächsten Öffnen das Icon der Grundfarbe wieder her.

### Was abweicht und bleibt
- **Kaufen:** Das Kauf-Fenster zeichnet iOS (im Prototyp ein Platzhalter, `83-settings-support-buying`). Im Preis-Knopf dreht sich die Anzeige des Systems (`ProgressView`) statt des Kreises aus CSS.
- **Schrift des Abzeichens:** hell `#7F5800` statt `#8A6000`, 8 % dunkler wie die Schrift auf der getönten Gebetskarte (Phase 11: „Schrift dort dunkler“). Mit dem Wert des Prototyps erreicht sie auf dem Seitengrund (Kopf der Seite) nur 4,4 : 1, jetzt 5,0 : 1; in der Zeile 5,5 statt 4,8 : 1.
- **Goldenes Herz:** `#B8860B` hell, wie abgenommen. Auf Weiß 3,3 : 1, auf dem Seitengrund `#F2F2F7` 2,9 : 1 – knapp unter 3 : 1 für Symbole. Es steht im Glass-Kreis, der heller ist als die Seite, und hat einen VoiceOver-Text; geändert ist nichts.
- **Links unter „Monatlich“** in normaler Schrift wie im Referenzbild (die Regel `.inline-link` setzt im Prototyp nur die Farbe durch, nicht die Stärke).
- **Breite des Preis-Knopfs:** so breit wie der breiteste Preis der Stufen, mindestens 7,4 em – in Euro gleich wie im Prototyp, in anderen Währungen breiter.
- **Scrollen der Debug-Zustände:** Die Seite springt zu Abschnitten (Hinweis, „Einmalig“, Ende) statt um feste Pixel wie der Prototyp (240, 420, 9999). Die Lage im Bild weicht deshalb ab; verglichen sind die Inhalte.

### Annahmen in der Umsetzung
- **Kaufen** über `@Environment(\.purchase)`, damit iOS das Kauf-Fenster über der richtigen Szene zeigt. Geprüft wird die Transaktion auf dem Gerät (`VerificationResult`), dann abgeschlossen; eine, die die Prüfung nicht besteht, bleibt offen und zählt als „Nicht abgeschlossen“.
- **Abo läuft** bei den Zuständen „abonniert“ und „Kulanzfrist“ (Spec § 15.3). Ohne geladene Produkte (ohne Netz) gilt, was `Transaction.currentEntitlements` weiß – dann ohne „endet am“.
- **Goldenes Icon:** geht erst aus, wenn der Stand des Abos gelesen ist und kein Abo läuft – geprüft jedes Mal, wenn die App nach vorn kommt (nicht auf der Seite Stil). So schaltet ein langsamer Start ohne Netz das Icon nicht versehentlich aus.
- **Dank und „Nicht abgeschlossen“** stehen, bis man die Seite verlässt; „Wartet auf Bestätigung“ bleibt, bis der App Store die Freigabe meldet (dann der Dank). Eine Verlängerung des Abos, die während der App eintrifft, zeigt keinen Dank.
- **Erinnerung:** Der erste Start zählt ab der ersten Version mit der Erinnerung; was sie sich merkt, liegt in den UserDefaults der App, nicht in der App Group – jedes Gerät für sich (Spec § 15.4). Sie erscheint erst, wenn der Stand des Abos gelesen ist, damit sie nicht kurz bei Unterstützern aufblitzt. Die letzte Zahlung des Abos kommt aus `Transaction.latest`.
- **Mit `-debugFixtureTimes`** gelten immer Mock-Preise ohne Abo und ohne fällige Erinnerung – so bleiben die übrigen Referenzbilder gleich; `-debugSupport` stellt die Zustände von Phase 24 her.
- **Datenschutzerklärung beim Abo:** die deutsche auf GitHub, wenn die App deutsch spricht, sonst die englische; die Nutzungsbedingungen sind Apples Standard-EULA.
- **`App/Support.storekit`** gehört nur zum Schema (beim Ausführen aus Xcode); im Paket der App liegt sie nicht. Namen und Beschreibungen dort auf Deutsch, Englisch und Türkisch; die Texte für App Store Connect stehen im Skript (dazu neun weitere Sprachen als KI-Entwurf).
- **Barrierefreiheit:** Die Prüfung von Xcode (UI-Hilfsprojekt, `audit`) meldet auf der Seite dieselben Arten von Hinweisen wie auf den übrigen Seiten seit Phase 11 (Schrift mit eigener Zeilenhöhe „teilweise ohne Dynamic Type“, mögliches Abschneiden bei sehr großer Schrift); Neues zur Seite kam nicht dazu. Herz, X und Preis-Knöpfe haben 44 pt Tippziel und VoiceOver-Texte; Dank und Hinweise werden angesagt.

### Was sich im Simulator nicht prüfen lässt
- **Echte Käufe:** Kauf-Fenster, Sandbox, „Kaufen mit Erlaubnis der Eltern“, Verlängern, Kündigen, Erstatten, Wiederherstellen. Ein Versuch mit `SKTestSession` in den Tests der Pakete lieferte keine Produkte (die Tests laufen ohne Host-App); dafür bräuchte es ein eigenes Test-Target mit der App als Host – nicht gebaut. Geprüft ist der Weg über StoreKit deshalb erst beim Ausführen aus Xcode mit `App/Support.storekit` und am Gerät in der Sandbox (Prüfliste in `docs/BUILD-PLAN.md`, Phase 24).
- **Skript für App Store Connect:** nur der Plan ohne Netz; `status` und `create` brauchen den Schlüssel des Nutzers.

Stichproben außerdem: iPhone Duo zugeklappt (das Herz in der senkrechten Leiste direkt unter dem Einstellungskreis), dunkel (Herz und Abzeichen in `#F2C14E`), Arabisch (die Leiste gespiegelt, das Herz rechts, der Einstellungskreis links) und große Schrift (AX1: „Einmalig“ mit dem Titel allein in der ersten Zeile, Minus, Plus und Preis darunter am Ende; „Monatlich“ bleibt nebeneinander, der Titel bricht mit Silbentrennung um).

## Annahmen in Phase 21

Gebaut am 01.12.2026 auf `claude/phase-21-watch-1dec56` (ab `main` = `59e08b7`), Spec v0.15 § 14. Tests grün: auf dem iPhone-Simulator 1161 (PrayerCore 505, DesignSystem 287, Features 369; vorher 1144), auf dem Simulator der Uhr 13 (`GebetszeitenWatchTests`) und PrayerCore noch einmal (505). `make check-strings` und `make check-icons` in Ordnung, `make build` ohne Warnungen. Simulator der Uhr: Apple Watch Series 12 (46 mm), watchOS 27.2, gekoppelt mit dem iPhone 18 Pro.

### Was mit den Referenzbildern übereinstimmt
- **Alle 13 Zustände** (`make compare-watch`, `watch/w-10`–`w-40`): Lage von Titel, Bogen, Countdown, Verbotszeit, Datum, Zeilen der Liste, Kompass, Status und Hinweisen stimmt auf 1–2 pt; 5–12 % der Pixel weichen ab. Das sind die Schrift (die Uhr schreibt SF Compact, der Prototyp im Browser SF Pro), die Symbole (SF Symbols statt der Zeichnungen des Prototyps) und die Uhrzeit oben rechts (siehe unten).
- **Abgleich mit dem iPhone** (beide Simulatoren gekoppelt): Das iPhone schickt den Stand nach dem Start, sobald die Verbindung steht („Stand an die Uhr geschickt (514 Bytes)“ im Protokoll, Kategorie `watch`). Die Uhr ohne eigene Argumente zeigt ihn: Ozean, Maliki (kein Fenster vor Dhuhr, 20 Minuten nach Sonnenaufgang und vor Maghrib), die Mock-Zeiten und die Debug-Uhr des iPhones. Mit der App auf der Uhr im Vordergrund das iPhone neu gestartet mit Türkisch, Orange, Hanafi und 16:05: Die Uhr zeigt nach wenigen Sekunden Türkisch, den Titel in Orange, die Verbotszeit violett und „Kerahat · bitiş 16:27“.
- **Übrige Referenzbilder:** Alle Zustände aus dem Prototyp von `main` und aus dem neuen aufgenommen und Pixel für Pixel verglichen (`docs/REFERENCE-CHECK.md`); gleich bis auf das bekannte Rauschen.

### Was abweicht und bleibt
- **Kopf:** Titel, Uhrzeit und Punkte der Seiten zeichnet watchOS. Der Prototyp zeigt sie jetzt so, wie watchOS 27.2 sie im Simulator zeichnet: Uhrzeit oben rechts, Titel darunter links, drei Punkte zu 6 pt oben rechts; der Inhalt beginnt 43,5 pt unter der Oberkante, die Liste bei 64 pt und 11 statt 9 pt vom Rand (watchOS rückt scrollbare Inhalte 2 pt ein). Der Vorschlag vom 24.11.2026 hatte Titel und Uhrzeit in einer Zeile und die Punkte mittig.
- **Uhrzeit im Simulator:** Der Simulator der Uhr kennt kein `status_bar override` („Operation not supported“); oben rechts steht die Zeit des Macs statt 14:25.
- **Countdown:** läuft ab dem Start; die Aufnahme kommt einige Sekunden nach 14:25 (2:01:56 statt 2:01:59).
- **„Sonnenaufgang“** passt auf der Uhr ganz in die Zeile (SF Compact ist schmaler); der Prototyp kürzt es zu „Sonnenaufg…“.
- **Symbol ohne Stand:** das SF Symbol `iphone` statt der Umrisszeichnung des Prototyps.

### Annahmen in der Umsetzung
- **Titel als Eintrag der Werkzeugleiste** (`topBarLeading`) statt `navigationTitle`: Der Titel des Systems nimmt auf der Uhr immer die Farbe des Assets `AccentColor` (gemessen `#1F7A6D`, das helle Petrol – auch mit `tint`, `foregroundStyle` und einer anderen Grundfarbe) und steht rechts unter der Uhrzeit. Die Grundfarbe aus „Stil“ gilt laut Entscheidung auch auf der Uhr; der Eintrag zeigt sie, links wie im Vorschlag, und trägt für VoiceOver die Eigenschaft Überschrift. Mit einem eigenen `NavigationStack` je Seite käme ein großer Titel, der die Seite „Jetzt“ zu weit nach unten schiebt.
- **Ein `NavigationStack` um den `TabView`** mit `.verticalPage`: Die Krone blättert; in der Liste rollt sie erst die Liste und blättert an ihrem Ende weiter.
- **App Group der Uhr mit derselben Kennung** wie auf dem iPhone (`group.de.mehmetyilmaz.gebetszeiten`): App Groups gelten je Gerät, der Speicher ist getrennt. Beim ersten signierten Build für eine echte Uhr muss das Profil der Uhr-App die App Group tragen (automatische Signierung legt das an).
- **Icon der Uhr:** das Icon des iPhones in Petrol (`App/AppIcon.icon`, Icon Composer zeichnet es rund). Alternative Icons gibt es auf watchOS nicht; die Grundfarbe gilt dort nicht fürs Icon.
- **Kompass mit magnetisch Nord:** Die Uhr fragt nicht nach dem Standort (Bauplan: der Ort kommt vom iPhone). Ohne Standort kennt Core Location nur magnetisch Nord; die Richtung weicht dann um die örtliche Missweisung ab (Berlin etwa 5° Ost, in Nordamerika bis 15–20°). Der Toleranzbereich (±40°) fängt das auf, „Du blickst Richtung Qibla“ (±3°) nicht immer. Für Phase 23 zu klären: so lassen, eine Standortfreigabe nur für den Kompass, oder die Missweisung am Ort des iPhones selbst rechnen.
- **Ein Stand ohne Ort** gilt wie keiner: Die Uhr zeigt „Öffne Vaqt einmal auf dem iPhone.“ – dort fragt die App nach Standort oder Stadt. Lassen sich am Ort keine Zeiten rechnen (Polartag), steht die Stadt mit `noTimes` da (Spec § 14.5).
- **Takt:** Die Seiten bauen sich zu jeder vollen Minute der App-Uhr neu auf (`AppMinuteSchedule`); Gebets- und Verbotszeiten liegen auf vollen Minuten. Den Countdown zählt das System (`Text(timerInterval:)`), auch im Always On.
- **Sprache:** die des iPhones (`WidgetState.language`), mit der Region der Uhr, wenn sie dieselbe Sprache spricht, sonst der aus `LOC` (wie in den Widgets).
- **Debug-Stand vom iPhone:** Startet das iPhone mit `-debugFixtureTimes` oder `-debugTime`, übernimmt die Uhr Mock-Zeiten und Uhr (nur DEBUG); so zeigen gekoppelte Simulatoren dieselben Zahlen.
- **Uhr-App im Simulator:** `simctl install` der iPhone-App bringt die App nicht auf die gekoppelte Uhr; `make run-watch` und `make compare-watch` installieren sie direkt. Am Gerät übernimmt das die Watch-App des iPhones.
- **`DesignSystem` auf watchOS:** Statt eines eigenen Pakets `DesignCore` baut das ganze Paket auch für watchOS; ausgeklammert sind ActivityKit, die Systemfarben von UIKit (auf der Uhr feste dunkle Werte aus `[data-theme="dark"]`), Leiste und Falz des Duo sowie vier Modifikatoren (`PlatformModifiers.swift`). Die Seiten des iPhones liegen damit ungenutzt in der Uhr-App: Debug-Build 37 MB samt Schriften, `AppMark` und Texten; die Größe im Release-Archiv misst Phase 23.
- **Datenschutz:** Die Uhr erfasst nichts Neues; der Ort geht nur vom iPhone zur eigenen Uhr (WatchConnectivity verschlüsselt). Eigenes Manifest `Watch/PrivacyInfo.xcprivacy` (UserDefaults der App Group, 1C8F.1) und `ITSAppUsesNonExemptEncryption` wie in der App.

### Was sich im Simulator nicht prüfen lässt
- Kompass und Haptik (der Simulator hat keinen Kompass; die Seite „Qibla“ erscheint dort nur mit `-debugQiblaHeading` oder Mock-Zeiten), welche Uhren `headingAvailable()` melden.
- Der Abgleich, wenn die App auf iPhone oder Uhr nicht läuft, und nach dem Wechsel auf eine andere Uhr.
- Always On, Dynamic Type der Uhr, VoiceOver, von rechts nach links: Phase 23.
- Die Live-Aktivität „klein“ im Smart Stack der Uhr (aus Phase 19) und die weitergeleiteten Mitteilungen: Phase 23 am Gerät.

## Annahmen in Phase 20

Gebaut am 26.11.2026 auf `claude/phase-20` (ab `claude/phase-19` = `3820e60`), Spec v0.13 § 13. 1143 Tests grün (PrayerCore 505, DesignSystem 274, Features 364; vorher 1126). `make check-strings` und `make check-icons` in Ordnung, `make archive` mit `scripts/check-archive` in Ordnung (auch die 23 alternativen Icons).

### Was mit den Referenzbildern übereinstimmt
- **Einstellungen und Onboarding** (`make compare-settings STATES='01 72 87'`, `72` mit dem UI-Hilfsprojekt `iphone-71-72-settings.txt`): Icon im Onboarding und über der Tagline wie im Prototyp (weiß, Glas-Linse, Bogen in Petrol); unter Stil die neue Gruppe an derselben Stelle, 4,7–13 % der Pixel (Schrift). Abweichungen wie bisher: der Simulator ist 12 pt breiter (Fußnoten brechen anders um), die Tableiste des Systems verdeckt die Kacheln der Live-Aktivität anders, „Lizenzen“ gibt es nur in der App.
- **Widgets und Live-Aktivität** (`make compare-system`, alle Zustände): das neue Icon im Kopf von Live-Aktivität, Widget „Live“ und Live-Aktivität „klein“; die Abweichungen sind die bekannten (Hintergrund des Katalogs statt Hintergrundbild, Schrift, Symbole). `90`, `91`, `93`, `97ai`, `99` zeigten im ersten Lauf ein leeres Bild – der Katalog war beim Aufnehmen noch nicht da; mit `WAIT=5` stimmen sie.
- **Kopf der Live-Aktivität dunkel** (`system/96`): Der Prototyp zeigt dort jetzt das schwarze Icon, die App wie bisher das helle (unten, „Kopf der Live-Aktivität“).
- **Im System** (UI-Hilfsprojekt `phase-20-icon.txt`, `phase-20-icon-background.txt`, Protokoll `#ChangeIconWithAlert` von `lsd`): Farben antippen wechselt nichts; beim Verlassen von Stil genau ein Wechsel mit dem Hinweis von iOS („You have changed the icon for “Vaqt”.“ mit dem neuen Icon); von Stil über Home verlassen kein Versuch, beim nächsten Öffnen ein Wechsel mit Hinweis; zurück zu Petrol ebenso. Das Icon auf dem Home-Bildschirm zeigt die gewählte Farbe.

### Annahmen in der Umsetzung
- **Schalter in eigener Gruppe** direkt unter der Grundfarbe, ohne Überschrift, mit eigener Fußnote – „unter dem Farbraster“ im Bauplan; die Fußnote der Grundfarbe bleibt, wie sie ist. „Standard wiederherstellen“ schaltet ihn wieder an und erscheint auch, wenn nur er aus ist.
- **Der Schalter gehört zum Stil** (`AppStyle.tintsAppIcon`, gespeichert mit `settings.style`; früher gespeicherte Stile lesen sich mit „an“). So tragen App Group und Inhalt der Live-Aktivität ihn ohne eigenen Weg mit; Widgets und Live-Aktivität setzen `AccentStore.iconAccent` und zeigen `AppMark` in derselben Farbe wie der Home-Bildschirm.
- **Wann das Icon wechselt:** beim Verschwinden der Seite Stil (`onDisappear`) und – entschieden am 26.11.2026, „Beim nächsten Öffnen“ – sobald die App vorn ist und Stil nicht offen (`AppIconPlanning`, `onChange(of: scenePhase, initial: true)`, also auch beim Start). Im Hintergrund lehnt iOS ab: Im Simulator meldete `setAlternateIconName` für `inactive` und `background` „Der Vorgang wurde abgebrochen“; die App versucht es dort deshalb nicht. Gerufen wird nur, wenn sich der Name gegenüber `alternateIconName` (oder einem laufenden Wechsel) ändert; der Logger `appIcon` meldet Wechsel und Ablehnungen.
- **Mit `-debugFixtureTimes`** wechselt das Icon nur im Speicher (`AppIconTarget.memory`): Aufnahmen und Abgleich ändern das Icon des Simulators nicht, und kein Hinweis von iOS stört die Bilder. Ohne Mock-Zeiten geht es wie in der App ans System.
- **Ohne alternative Icons** (`supportsAlternateIcons` falsch) fehlt der Schalter; `AppMark` folgt dann weiter dem Stil. Bei dieser App kommt das nicht vor, weil die Info.plist die Icons nennt.
- **`AppMark` je Grundfarbe:** 48 Bilder zu 360 px, zusammen 2,2 MB, je einmal in der App und in der Widget-Erweiterung (das Paket DesignSystem liegt in beiden). Petrol heißt weiter `AppMark`, die übrigen `AppMark-<id>`. `ictool` rendert nicht ganz bitgleich; ein neuer Lauf von `scripts/app-mark` kann deshalb Bilder ändern, die gleich aussehen.
- **Bilder im Prototyp:** `APP_ICON` hat je Grundfarbe ein helles und ein dunkles Bild zu 240 px (wie bisher), der Prototyp wächst damit von 0,8 auf 2,3 MB.
- **Kopf der Live-Aktivität:** bleibt wie in Phase 14 die helle Fassung (oben „App-Symbol im Kopf immer hell“: iOS zeichnet den Sperrbildschirm auch im hellen System dunkel, die Erweiterung kennt das Erscheinungsbild des Systems dort nicht); im Stil „Schwarz-weiß“ grau. Der Prototyp nimmt dort das Erscheinungsbild des Systems und zeigt in `system/96` das schwarze Icon.
- **`scripts/app-icon.swift` entfällt:** Es zeichnete nur das grüne Platzhalter-Icon; der Rückfall auf PNGs war nicht nötig. Der Vorschlag liest es weiter aus dem Commit `6f5910a`.
- **`make check-icons`** (`scripts/app-mark --check`, vor `make test`): zu jeder Grundfarbe eine `.icon`-Datei und ein Bildsatz hell und dunkel mit 360 px, `project.yml` nennt die 23 Namen in der Reihenfolge von `AccentColorID`. `scripts/check-archive` prüft dazu `CFBundleAlternateIcons` und die Icons in `Assets.car`.
- **Paketgröße:** Release-Archiv vorher 9,2 MB (gezippt 4,5 MB), nachher 96 MB (gezippt 93 MB); `Assets.car` 85 MB, `DesignSystem_DesignSystem.bundle` 2,7 statt 1,3 MB in App und Erweiterung. Auf dem iPhone kommt nach dem Ausdünnen durch den App Store etwa die Hälfte der Icon-Bilder an (nur `phone`, nicht `pad`), rund 55 MB. Entschieden am 26.11.2026: alle 24 behalten.

### Was sich im Simulator nicht prüfen lässt
- Die sechs Darstellungen des Home-Bildschirms (Klar und Getönt zeigt der Simulator nicht), das Icon in Mitteilungen und Spotlight und der Wechsel am Gerät: nach der Prüfliste in `docs/BUILD-PLAN.md` (Phase 20).
- **SF Symbols im Icon:** erledigt im Nachtrag unten.

### Nachtrag: eigene Symbole statt SF Symbols (26.11.2026)
Gebaut am 26.11.2026 auf `claude/icon-eigene-symbole-a31f4c` (ab `main` = `2ea2f7c`), Spec v0.14 § 13.1. 1144 Tests grün (PrayerCore 505, DesignSystem 274, Features 365, wie vorher). `make check-strings`, `make check-icons`, `make archive` mit `scripts/check-archive` in Ordnung; Abgleich in `docs/REFERENCE-CHECK.md`.
- **Dateien wie gewählt:** `App/AppIcon.icon` und `App/AlternateIcons/` sind mit `diff -r` bitgleich mit `docs/vorschlaege/2026-11-25/icons/Eigene-Symbole-Vertraut/`; die Formen stammen aus `eigene_symbole.py` und sind nicht nachgearbeitet. Keine PNG-Masken mehr in den Icons.
- **`AppMark`:** mit `scripts/app-mark` neu gerendert (48 Bilder, 2,4 statt 2,3 MB). `ictool` rendert nicht ganz bitgleich; einzelne Bilder schwanken in der Größe (`AppMark-forest` dunkel 69 statt 47 KB); angesehen und in Ordnung.
- **Prototyp:** nur die 24 Bildpaare in `APP_ICON` neu; der Prototyp wird damit um 34 KB kleiner (2,27 → 2,23 MB).
- **Keine neuen Texte**, keine Änderung am Code: Namen der Icons, `project.yml`, Schalter und Wechsel bleiben wie in Phase 20. Version weiter 0.9.1 (7); die Build-Nummer 8 setzt erst der Schritt zum Upload, nur mit Go des Nutzers.
- **Klein kaum zu erkennen:** Auf dem Home-Bildschirm sind die vier kleinen Symbole wie bisher nur als Form zu sehen, lesbar ist das Symbol unter der Linse. Groß (Onboarding, App Store) sieht man alle.
- **Restrisiko** (aus dem Vorschlag): Eine Sonne mit Strahlen bleibt Apples Zeichen näher als die Fassung „Schlicht“; nachgezeichnet ist nichts.
- **Nicht geprüft:** Gerät (Prüfliste in `docs/BUILD-PLAN.md`, Phase 20, Nachtrag), iOS 26.

## Annahmen in Phase 19

Gebaut am 25.11.2026 auf `claude/phase-19` (ab `main` = `6f5910a`), Spec v0.12 § 12. 1126 Tests grün (PrayerCore 503, DesignSystem 268, Features 355; vorher 1104). Nach dem ersten Test am iPhone Duo geändert: Der „Tagesbogen“ zeigt ohne Hintergrund die Anordnung von „Nächstes Gebet“ (Entscheidung oben unter „CarPlay und Apple Watch“). Neue Referenzbilder: `design/screenshots/carplay/` (34 Bilder aus der Ansicht „CarPlay“ des Prototyps).

### Was mit den Referenzbildern übereinstimmt
- **Live-Aktivität „klein“** (`carplay/cp-40`–`cp-43`, `scripts/compare-system cp40 …` im Katalog `-debugCatalog live`): die vier Größen 240 × 100 mit Kopf, 240 × 78, 170 × 78 und 194 × 80,5; in der Verbotszeit orange mit „Verbotszeit bis 16:27“ im Kopf bzw. im Bogen; die Stile Nur Bogen (Warnfarbe `#F8B877`), Schwarz-weiß (gestreift, App-Symbol grau), invertiert, Ozean und warm (violett). Nach dem Wechsel (`-debugCatalog carplay`): zwei Zeilen, um 14:25 „Verbotszeit ab 15:42“, um 16:05 orange mit „hat begonnen“.
- **Kleine Widgets** (`cp-50`–`cp-52`, Katalog `-debugCatalog carplay`): „Nächstes Gebet“ mit Hintergrund wie bisher, ohne Hintergrund mit Symbol und Name, Uhrzeit 46 pt, „in …“ und „Verbotszeit bis …“; „Tagesbogen“ mit Hintergrund mit dem Bogen, ohne Hintergrund genau wie „Nächstes Gebet“; hell und dunkel, in der Verbotszeit, Ozean und warm. Abweichungen nur in Schrift (Browser statt SF Pro, auch der Doppelpunkt von SF Pro Rounded) und in den Symbolen (SF Symbols statt der Zeichnungen des Prototyps), wie in den früheren Phasen.
- **Im System** (UI-Hilfsprojekt, `scripts/ui-harness/scripts/phase-19-system.txt`): Das Widget „Tagesbogen“ steht in der Galerie von „Vaqt“ als vierte Seite mit seiner Beschreibung (englisches System: „The day arc with the next prayer and the makruh times.“) und läuft auf dem Home-Bildschirm, um 16:05 mit „Verbotszeit bis 16:27“. Nach der Prüfung wieder entfernt.
- **Arabisch und dunkel** (Stichprobe im Katalog): gespiegelt – Fadschr rechts, Kopf der Live-Aktivität gespiegelt, Widget ohne Hintergrund rechtsbündig.

### Was abweicht und bleibt
- **Katalog:** Die Abschnitte `widgets` und `live` sind voll. Die Live-Aktivität „klein“ in vier Größen steht unten in `live`; die kleinen Widgets mit und ohne Hintergrund und „klein“ nach dem Wechsel stehen im neuen Abschnitt `carplay`.
- **Rahmen im Prototyp:** Bildschirm im Auto, Dashboard, Anordnung der Widgets im Auto und StandBy sind angenähert (Ansicht „CarPlay“); verglichen werden nur die Tafeln in Originalgröße.

### Annahmen in der Umsetzung
- **Ohne Hintergrund** heißt `showsWidgetContainerBackground == false` – das gilt in StandBy und CarPlay gleichermaßen; beide lassen sich im Widget nicht unterscheiden. Der Hintergrund bleibt entfernbar (`containerBackgroundRemovable(true)`, der Standard, hier ausdrücklich).
- **Ring um eng liegende Gebete** im „Tagesbogen“: in der Farbe der Widget-Fläche (`backgroundCell`); den Bogen gibt es nur mit Hintergrund.
- **„Tagesbogen“ in StandBy und CarPlay:** ohne Hintergrund die Anordnung von „Nächstes Gebet“ (`SmallArcPrayerWidget(content:showsBackground:)`), in der Galerie dort hinter „Nächstes Gebet“ (`disfavoredLocations([.standBy, .carPlay], for: [.systemSmall])`). Wer beide Widgets in StandBy oder CarPlay hinzufügt, sieht zweimal dasselbe – so entschieden.
- **Pfeil vor dem Ort** im „Tagesbogen“ nur beim aktuellen Standort, wie im mittleren Widget. Der Prototyp zeigt ihn immer.
- **Dynamic Type:** Das kleine Widget ohne Hintergrund wächst wie mit Hintergrund begrenzt mit (bis 1,2-fach, `WidgetTextScaling`); der „Tagesbogen“ nicht – sein Text steht im Bogen wie im Rechteck des Sperrbildschirms.
- **Zeitleiste:** `WidgetTimeline.Surface` ordnet jedem Widget zu, was es braucht. Das kleine Widget bekommt Einträge zu Beginn und Ende jeder Verbotszeit (sonst erschiene „Verbotszeit bis …“ erst beim nächsten Gebet), der „Tagesbogen“ zusätzlich alle 10 Minuten zwischen Fadschr und Ischa wie das Rechteck – höchstens rund 100 Einträge je Tag, wegen der 10-MB-Grenze des Archivs (Phase 14).
- **Galerie:** Das neue Widget heißt wie die anderen „Vaqt“; die Beschreibung (`wArcDesc`) unterscheidet es. Die übrigen Widgets haben weiter keine Beschreibung (Bauplan: nur das neue).
- **Live-Aktivität „klein“:** Die Ansicht zeichnet ihren Verlauf selbst (volle Deckkraft); `activityBackgroundTint` bleibt `.clear` wie auf dem Sperrbildschirm. Die Kopfzeile steht ab 90 pt Höhe – also in 240 × 100, nicht in 240 × 78 und nicht im Smart Stack (80,5 pt). Nach dem Wechsel stehen zwei Zeilen statt der schmalen Zeile des Sperrbildschirms, weil die in 170 pt nicht passt; das ist im Prototyp ergänzt.
- **App-Symbol im Kopf** der Live-Aktivität „klein“: 14 pt mit Radius 3,5 (`.ai-las`), immer die helle Fassung mit Kachel wie im Kopf der Live-Aktivität. Im Vorschlag war es die dunkle.
- **Neuer Text** `wArcDesc`: Deutsch, Türkisch und Englisch entworfen, die 13 übrigen Sprachen als KI-Entwurf (Spanisch im Katalog „translated“, die zwölf ab FR „Needs Review“).

### Was sich im Simulator nicht prüfen lässt
- **CarPlay Simulator und StandBy:** Device Hub (Xcode 27.2) hat unter „Device“ die Punkte „CarPlay Simulator“ und „Show Standby“. Für das iPhone 18 Pro (iOS 27.2) waren beide ausgegraut, als ich sie über die Bedienungshilfen ansteuerte; den CarPlay-Bildschirm des Simulators („Wireless“, Typ CarPlay) lässt `simctl io … screenConfig --display=3 power on` zwar an, er bleibt aber schwarz – CarPlay startet dort nicht. Offen bleibt deshalb: wie CarPlay die Fläche hinter dem Widget zeichnet, ob die Familie „small“ ihre Fläche selbst zeichnen darf, wie die Live-Aktivität beim Start als Hinweis erscheint, wie groß StandBy die Widgets zeichnet und wie der rote Nachtmodus sie färbt. Von Hand in Device Hub oder im Auto prüfen.
- **Smart Stack der Apple Watch:** ohne gekoppelte Uhr nicht geprüft.
- **Antippen im Auto:** Vaqt ist keine CarPlay-App; ein Tipp auf das Widget öffnet dort nichts (laut Apple).

## Annahmen im Nachtrag zu Phase 18

Gebaut am 24./25.11.2026 auf `claude/phase-18`, auf den drei Commits von Phase 18 (`57c9eda` bis `aebb18c`). Spec v0.11 § 11.3–11.7. 1104 Tests grün (PrayerCore 498, DesignSystem 251, Features 355; vorher 1059). Neue Referenzbilder aus dem Prototyp: siehe `design/screenshots/INDEX.md` („Spec v0.11“).

### Was mit den Referenzbildern übereinstimmt
- **Onboarding** (`iphone/01`–`06`, `make compare-settings 01 02 03 05 06`): fünf Punkte, Seite „Deine Rechtsschule“ mit Kapsel und Doppelpfeil, Menü mit den vier Schulen und Haken (UI-Hilfsprojekt), hell und dunkel. Wischen vor und zurück, federnd am Anfang und Ende, auf Arabisch gespiegelt (`scripts/ui-harness/scripts/nachtrag-18-onboarding-stil.txt`).
- **Einstellungen** (`iphone/70`): „Darstellung“ unter „Standort“, Zeilen „Stil“ (Petrol) und „Rechtsschule“ (Hanafi). Seite „Rechtsschule“ (`88`, auch dunkel mit Schafii), „Klang“ mit Systemton (`80-settings-sound-system`).
- **Stil** (`87`, `87-dark`, `87-open`): Vorschau, Grundfarben zugeklappt und aufgeklappt, Ring und Haken, kleiner Punkt neben dem Pfeil, Kacheln mit Zeichen und Radioknopf, „Invertiert“. Auf- und Zuklappen und die Wahl einer weiteren Farbe im UI-Hilfsprojekt geprüft (das Raster bleibt offen).
- **Zeiten-Seite** (`25`, `26`): Ozean; Orange um 07:30 mit violetter Verbotszeit, hell und dunkel; Maliki ohne Fenster vor Dhuhr (07:14–07:34, 16:07–16:27); Schafii am Freitag ohne Fenster vor Dhuhr (25 Minuten).
- **Blatt „Was sind Verbotszeiten?“** (`27`, `27-maliki`): Einleitung je Schule, zwei oder drei Fenster, „Asr noch nicht gebetet?“ nur hanafitisch, die drei neuen Abschnitte.
- **Live-Aktivität und Widgets** (`make compare-system`, Katalog): alle sechs Stile (`97`), in der Verbotszeit (`98`) auch warm, Insel erweitert warm und schwarz-weiß, Widget „Live“ invertiert und Ozean (`99`). Im System selbst (`nachtrag-18-system.txt`): Widgets in Ozean auf dem Home-Bildschirm, Live-Aktivität und Insel in der Verbotszeit mit Orange violett, schwarz-weiß auf dem Sperrbildschirm.
- **Arabisch und große Schrift** (Stichproben): Stil, Rechtsschule, Einstellungen und Blatt gespiegelt; bei AX XL brechen die Texte um, das Onboarding scrollt wie bisher.

### Was abweicht und bleibt
- **Abstände im Blatt:** Die Überschriften der Abschnitte haben jetzt die Abstände des CSS (18 pt darüber, 6 pt darunter); vorher stand der Abschnitt „Asr noch nicht gebetet?“ mit 12 pt. Zwischen der Gruppe „Heute“ und der ersten Überschrift ist der Abstand etwas kleiner als im Prototyp (Abstand der Liste).
- **Vorschau der Stil-Seite:** Den Weichzeichner des Prototyps (`backdrop-filter: blur(18px) saturate(1.4)`) ersetzt ein dünnes Material; das neutrale Hintergrundbild ist aus drei Verläufen nachgebaut. Die Fläche wirkt dadurch etwas dunkler.
- **Vergangene Verbotszeiten an einem anderen Tag** (`26-home-shafii-friday`): Der Prototyp blendet sie nach der heutigen Uhrzeit ab, die App zeigt alle gleich kräftig – wie bei `23` (Spec § 9.4).
- **Kontrast der Grundfarben** ist geprüft wie im Bauskript (4,5 : 1). Wie die Farben auf dem Display wirken, zeigt erst das Gerät.

### Annahmen in der Umsetzung
- **Rechtsschule in den Rechen-Einstellungen:** `Madhab` steht in `CalculationSettings` und an `DayTimes`. So gilt sie überall, wo Zeiten gerechnet werden – Zeiten-Seite, Widgets (über die App Group) und Live-Aktivität (der Inhalt trägt die Zeiten) –, ohne dass jede Stelle sie eigens bekommt. Sie ändert keine Gebetszeit (Test). Gespeicherte Einstellungen und Inhalte ohne Schule lesen sich als Hanafi.
- **Freitag** ist der Wochentag des Kalendertags, zu dem die Zeiten gehören, in der Zeitzone des Ortes – wie `getDay()` des angezeigten Tages im Prototyp.
- **Anleitung:** Der Hinweis zum Farḍ von Asr steht jetzt nur, wenn die App Verbotszeiten zeigt und die Schule Hanafi ist – wie `S.kerahat && S.madhab === 'hanafi'` im Prototyp. Bisher stand er auch bei ausgeschalteten Verbotszeiten.
- **Menü der Rechtsschule im Onboarding:** ein `Menu` mit einer Kapsel als Etikett und einem `Picker` darin (Haken bei der gewählten Schule). Ein `Picker` mit `.pickerStyle(.menu)` allein zeigt nur Text in Akzentfarbe ohne die Kapsel des Prototyps; das Verhalten ist dasselbe.
- **Wischen im Onboarding:** die Seiten als `TabView` im Seitenstil, wie es der Prototyp für die App vorschlägt. Die Knöpfe wechseln die Seite mit Feder; bei „Bewegung reduzieren“ ohne Bewegung (vorher Überblenden).
- **Grundfarbe:** ein beobachtbarer Speicher (`AccentStore`) statt des Assets `AccentColor`. Jede Farbe, die vom Akzent abhängt, liest ihn beim Aufbau; ein Wechsel baut die betroffenen Ansichten neu auf, ohne die Navigation zurückzusetzen. Das Asset bleibt Petrol für den Start. Bedienelemente nehmen die Farbe über `.tint`, Dialoge des Systems über die Farbe des Fensters (nach dem ersten Bild gesetzt). Der Wecker (AlarmKit) bekommt die Farbe beim Planen.
- **Widgets** lesen den Stil aus der App Group und setzen die Grundfarbe vor dem Zeichnen; das Widget „Live“ zeichnet im Stil der Live-Aktivität (in der Verbotszeit unverändert, wie `.w-la` im Prototyp).
- **Live-Aktivität:** Der Stil steht im Inhalt der Aktivität. Ändert er sich, bekommen laufende Aktivitäten den neuen Inhalt, geplante werden beendet und neu angemeldet (`LiveActivityLifecycle`, Test). Inhalte ohne Stil (Build 4) zeichnen sich im Stil der App Group.
- **Zeiten am Bogen der Live-Aktivität:** Wo der Prototyp Weiß zu 80 % nimmt, bleibt volles Weiß (Entscheidung mit dem Plan für Phase 11); in den invertierten Stilen gilt die Zweitschrift des Stils.
- **Marken unter dem Balken der Insel** sind bei warmen Grundfarben violett. Im Vorschlag blieben sie orange; beim Übernehmen in `design/` ergänzt (siehe oben).
- **Spanisch:** Die neuen Texte sind wie die übrigen 12 Sprachen ein KI-Entwurf, im Katalog aber wie bisher „translated“ (`draftLanguages` unverändert, wie in Phase 16).
- **Abgleich:** Der Ausschnitt des Sperrbildschirms in `scripts/compare-system` stand seit Phase 16 rund 45 pt zu tief (unter der Aktivität steht seitdem die schmale Zeile der abgelaufenen); jetzt 532 pt, in der Verbotszeit 486 pt. Der Katalog zeichnete die Fläche in der Verbotszeit nicht orange; behoben.

### Was sich im Simulator nicht prüfen lässt
- **Hintergrundbild:** Wie lesbar die sechs Stile bei 30 % auf dem eigenen Hintergrundbild sind (normal auf dunklen, invertiert auf hellen Bildern), zeigt nur das Gerät.
- **Mehrere Live-Aktivitäten nach einem Wechsel des Stils:** Im Simulator mit der Debug-Uhr bleibt eine schon gestartete Aktivität mit ihrem alten Zeitpunkt stehen (sie bekommt nur den neuen Stil). Am Gerät mit echter Zeit plant die App beim nächsten Start neu.

## Annahmen in Phase 18

Gebaut am 24.11.2026 auf `claude/phase-18` (ab `3733033`). Neue Referenzbilder aus dem Prototyp: `iphone/50` und `51` (Verse), `iphone/86` und `86-dark` (Adhan-Fenster).

### Was mit den Referenzbildern übereinstimmt
- **Vers-Seite** (`iphone/50`, `51`): Karte, Zeile zur Übersetzung und „Letzte Tage“ mit den neuen Texten, hell und dunkel, im Simulator neben die Referenz gelegt (`make compare-verses`). Die Zeilen brechen wie im Prototyp um.
- **Andere Sprachen:** Auf Urdu steht „…“ am richtigen Ende der Zeile, auf Arabisch steht unter der Karte die Quelle des Verstexts und keine Übersetzung. Türkisch angesehen. Die übrigen Sprachen sind im Simulator nicht einzeln angesehen.
- **Adhan-Fenster** (`iphone/86`): Titel, Untertitel, „0:00“ und „−0:29“ und die Zeile unter der Karte; „CC BY“ bleibt zusammen (`scripts/compare-settings 86`). Dunkel nicht eigens verglichen.
- **Lizenzseite** (nur in der App, ohne Referenzbild): fünf Gruppen, die drei neuen sehen aus wie die bisherigen.

### Annahmen in der Umsetzung
- **Auslassungspunkte:** Der Nutzer wollte „kurze Ausschnitte wie bisher“. Damit ein Ausschnitt als solcher zu erkennen ist und am Wortlaut nichts geändert werden muss, steht „…“ für jeden ausgelassenen Teil des Verses. Großschreibung und Satzzeichen bleiben wie in der Übersetzung. Ein Ausschnitt kann deshalb klein beginnen („… und verrichte das Gebet zu Meinem Gedenken.“) oder ohne Punkt enden.
- **Satzende:** Das Repo schneidet es ab; es stammt aus der Quelle, die das Repo nennt. Ein Komma, Semikolon, Doppelpunkt, Gedankenstrich oder Anführungszeichen direkt am Schnitt fällt weg.
- **Niederländisch:** Leemhuis statt Siregar, weil dessen Text in der Quelle Tippfehler hat (`docs/THIRD-PARTY.md`).
- **Status im Katalog:** Die Verse der zwölf Sprachen ab FR tragen wie alle Texte dieser Sprachen „Needs Review“, obwohl sie keine KI-Entwürfe sind. Der Kommentar am Eintrag sagt, dass sie nicht umformuliert werden.
- **Namen der Suren** gibt es weiter nur in DE/TR/EN/ES; die übrigen Sprachen zeigen den englischen Namen.
- **Zeile unter der Vers-Karte:** Sie nennt nur die Übersetzung der Sprache. Die ganze Quellenangabe steht auf der Lizenzseite.
- **Adhan-Fenster:** Die Gruppe „Stimme“ entfällt, weil es nichts zu wählen gibt. Der Name steht als Titel im Player, darunter die Zeile zu Quelle und Lizenz. Das Fenster bleibt in voller Höhe.
- **Länge:** Der Ausschnitt ist 29,5 Sekunden lang. Der Player zeigt „0:29“, abgerundet wie `fmtDur()` im Prototyp.
- **Gespeicherte Stimme:** Die Einstellung `voice` entfällt. Ein gespeicherter Wert aus Build 4 wird beim Lesen übergangen.
- **Wer Stimme 3 gewählt hatte,** bekam als „kurzen Adhan“ bisher den Systemton. Jetzt spielt auch dort die Aufnahme.
- **Vorgemerkte Mitteilungen und Wecker aus Build 4** nennen noch `adhan-voice1.caf` oder `adhan-voice2.caf`. Bis die neue Fassung einmal gestartet wurde oder im Hintergrund neu plant, spielt iOS dafür voraussichtlich seinen Standardton. Das ist nicht getestet.
- **Lizenzseite:** drei neue Einträge (Aufnahme, arabischer Text, Übersetzungen), je mit einem Hinweis im englischen Original. Dazu drei neue Texte in 16 Sprachen, die 13 ab ES als KI-Entwurf. Die Fußzeile der Seite nennt jetzt auch die Aufnahme und die Texte.
- **Abstand unter dem Player:** `AdhanPlayerMetrics.marginBottom` ist 10 statt 30 pt, wie `.player` im Prototyp. Im Katalog (`-debugCatalog adhan`) stehen die beiden Beispielkarten deshalb enger.

### Was sich im Simulator nicht prüfen lässt
- **Ton:** Der Simulator hat hier kein Ausgabegerät. Wie der Ausschnitt klingt, wo er endet und wie laut er als Mitteilung und als Wecker ist, zeigt nur das Gerät.

## Annahmen in Phase 17

Gebaut am 18.11.2026 auf `claude/phase-17` (ab `7d15612`). Neue Referenzbilder aus dem Prototyp: `iphone/24` (Chip) und `iphone/84` (Seite in fünf Zuständen).

### Was mit den Referenzbildern übereinstimmt
- **Seite „Wecker zu Fadschr“** (`iphone/84`, `-fixed`, `-denied`, `-off`): Texte, Gruppen, Häkchen, Stepper und Fußtexte im Simulator geprüft.
- **Chip in der Fadschr-Zeile** (`iphone/24`): Uhr und Weckzeit 06:29, graue Füllung.
- **Stepper:** Die Zeile ist wie auf den übrigen Seiten etwas höher als im Prototyp (Systemabstände, seit Phase 7 so).

### Annahmen in der Umsetzung
- **Wecker für 14 Tage:**
  - AlarmKit kennt nur feste Uhrzeiten mit Wiederholung je Wochentag oder einzelne Zeitpunkte. Die Weckzeit wandert aber mit dem Sonnenaufgang.
  - Deshalb meldet die App je Tag einen einzelnen Wecker an, für die nächsten 14 Tage. Neu geplant wird beim Start, wenn die App nach vorn kommt, nach jeder Änderung und bei der Hintergrundaktualisierung.
  - Öffnet man die App zwei Wochen nicht und weckt iOS sie auch nicht im Hintergrund, endet der Wecker.
- **Feste Kennungen:** Gleiche Zeit, gleicher Klang und gleiche Sprache ergeben dieselbe Kennung. So meldet die App beim Neuplanen nur Geändertes ab und an. Ein Wecker, der gerade klingelt, bleibt.
- **Weckanzeige:** Titel „Wecker zu Fadschr“, Akzentfarbe Grün. Ab iOS 26.1 stellt iOS den Knopf zum Beenden selbst, „Stopp“ (`alarmStop`) gilt nur unter iOS 26.0.
- **Kurzer Adhan als Weckton:** die Aufnahme der Stimme aus dem Adhan-Sheet, wie bei den Mitteilungen. Stimme 3 hat noch keine Aufnahme, dann klingelt der Systemton. Ob iOS den 30-Sekunden-Ausschnitt wiederholt, bis man beendet, zeigt erst das Gerät.
- **„Klingelt heute um …“ und der Wert der Zeile** zeigen wie im Prototyp die Weckzeit von heute, auch wenn sie schon vorbei ist. Der Chip zeigt die Weckzeit des gezeigten Tages.
- **Erlaubnis später entzogen:** Die Wahl bleibt gespeichert, die Seite zeigt den gesperrten Schalter, Zeile und Chip zeigen „Aus“ bzw. nichts. Erlaubt man wieder, klingelt der Wecker wieder.
- **Texte:** vier neue Schlüssel (`alarmSoundFooter`, `alarmDeniedFooter`, `alarmStop`, `alAlarmBody` für `NSAlarmKitUsageDescription`); die 13 Sprachen ab ES sind KI-Entwürfe.
- **`-debugAlarmIn`:** ein echter Wecker zum Test am Gerät, ohne bis vor Sonnenaufgang zu warten.

### Am Gerät geprüft
- **18.11.2026, iPhone Duo (iOS 27.2.1):** Den Schalter eingeschaltet und die Erlaubnis gegeben; der Test-Wecker (`-debugAlarmIn 4`, Systemton) hat geklingelt. Noch offen: Stummmodus und Fokus ausdrücklich, der kurze Adhan als Weckton und ob iOS ihn wiederholt, das iPhone 18 Pro.

### Was sich im Simulator nicht prüfen lässt
- **Erlaubnis für Wecker:** Im Simulator (iOS 27.2) lehnt iOS jede Anfrage ohne Dialog ab. Im Protokoll von SpringBoard steht, dass dem Dienst `mobiletimerd` die Berechtigung „com.apple.springboard.CFUserNotification“ für den Dialog fehlt. Klingeln, Ton, Stummmodus und Fokus deshalb nur am Gerät prüfen.

## Annahmen in Phase 16

Gebaut am 18.11.2026 auf `claude/phase-16` (ab der Spec-Fassung `c17a65e`). Die Referenzbilder sind neu aus dem Prototyp v0.9 aufgenommen (53 Dateien: `iphone/01`–`04`, `10`–`23`, `30`–`34`, `40`–`50`, `60`, `61`, `70`–`75`, `system/90`–`96`), wo sich Texte oder Aussehen geändert haben.

### Was mit den Referenzbildern übereinstimmt
- **Zeiten-Seite** (`iphone/10`): Verbotszeit-Zeilen mit Infopunkt; die Abschnitte im Bogen sind länger, auch der vor Dhuhr ist neben dem Punkt zu sehen.
- **Weitere Seiten:** das Sheet „Was sind Verbotszeiten?“, der Hinweis bei Asr in der Anleitung, Onboarding-Seite 3 mit dem Hinweis auf die Live-Aktivität und der Rechner mit „Für wen?“ und „Alles zurücksetzen“, alle im Simulator geprüft.
- **Live-Aktivität im Simulator:**
  - In der Verbotszeit orange, oben „Verbotszeit bis 16:27“, Deckkraft 30 %.
  - Nach dem Wechsel die schmale Zeile „Maghrib · 16:27 · hat begonnen“.

### Was abweicht und bleibt
- **Widget „Live“ deckend statt 30 % (Spec § 10.4):**
  - Grund: iOS lässt bei Home-Widgets das Hintergrundbild nicht durchscheinen, sondern legt eine eigene helle bzw. dunkle Fläche darunter. Mit 30 % wurde das Widget blass, und die weiße Schrift war schwer lesbar (Simulator, 18.11.2026).
  - Deshalb `LiveActivityMetrics.liveWidgetBackgroundOpacity = 1`.
  - Entscheidung des Nutzers offen: so lassen oder doch 30 %.
- **Schmale Zeile kommt mit Verzögerung:** iOS zeichnet eine Aktivität erst einige Zeit nach ihrem `staleDate` neu. Im Simulator dauerte das gut eine bis zwei Minuten; bis dahin stand „0:00“. Wie es am Gerät ist, muss sich noch zeigen.
- **Kein Zusatz in der Asr-Zeile:** Der Hinweis auf das Farḍ steht nur in der Erklärung und in der Anleitung (entschieden am 18.11.2026).

### Annahmen in der Umsetzung
- **Zurücksetzen:** „Alles zurücksetzen“ leert Zähler, Summen, Plan (5 pro Tag) und Rechner; die Wahl Mann oder Frau bleibt.
- **Abzug bei Frauen:** Regeltage je Monat = Zeitraum ÷ 30 × Tage, gerundet; dazu das Wochenbett; höchstens der Zeitraum. Ältere gespeicherte Stände gelten als „Mann“.
- **Hinweis in der Anleitung:** Er steht bei Asr immer, auch wenn „Verbotszeiten zeigen“ aus ist (`GuideHeaderCard`).
- **Ohne „Verbotszeiten zeigen“** gibt es kein Orange und keinen zweiten Teil; die Live-Aktivität bleibt grün.
- **Live-Aktivität:**
  - Ältere Inhalte aus Build 2 ohne `segment` gelten als grün bis zum Gebet.
  - Die App beendet gewechselte Aktivitäten sofort, statt sie 15 Minuten stehen zu lassen.
- **`-debugLiveActivity`** plant um 14:25 jetzt zwei Teile für Maghrib: grün ab dem Start, orange ab 15:42.
- **Texte:** 37 neue Schlüssel; dazu `ob2Title`, `ob2Body`, `alLocBody`, `locFooter` und `privacyBody2` neu in allen Sprachen. Die 13 Sprachen ab ES sind KI-Entwürfe. Unsichere Begriffe:
  - Name von Apple Karten auf Urdu, Persisch und Bengalisch: als „Apple Maps“ gelassen.
  - Wörter für Wochenbett (nifas).
  - „Fokus“ in den Weckertexten (Phase 17).
- **Datenschutz:** Die Erklärung nennt jetzt die Rundung auf etwa 1 km und den gerundeten Standort als Region bei der Stadtsuche. Auch die Stadtsuche rundet ihn.

## Annahmen in Phase 15

Geprüft am 15.11.2026 auf dem iPhone 18 Pro mit iOS 27.2 gegen den Prototyp in derselben Sprache (`make compare-language`: AR, AR mit Region Saudi-Arabien, RU, FR, BN; dazu die Wahl in der App) und mit `make capture` in allen 16 Sprachen. `make test`: 1016 Tests grün (PrayerCore 456, DesignSystem 232, Features 328). Die Übersicht steht in `docs/REFERENCE-CHECK.md` unter „Phase 15“.

### Was mit dem Prototyp übereinstimmt

- **Rechts nach links** (AR, UR, FA): Leiste (Kreis links, Chips rechts), Pfeile am Datum, Bogen (Fadschr rechts) und Zeilen, Tabs, Rakʿa-Folge von rechts, Durchlauf (Kreis rechts, Fortschritt von rechts, „Zurück“ rechts, Pfeile gespiegelt), Balken im Nachholen, Einstellungen mit Zurück rechts, Widgets und Live-Aktivität (Bogen gespiegelt). Kompass und Haltungsfiguren bleiben ungespiegelt wie im Prototyp.
- **Mehrzahl:** die Formen aus `PLURAL` (z. B. „Зухр · 4 ракаата“, arabisch „ركعتا فرض“ bei zwei Rakʿas).
- **Datum und Hijri** je Sprache wie `Intl` im Prototyp, auf Persisch im persischen Kalender.

### Was abweicht und bleibt

- **Ziffern** (entschieden mit dem Plan): Die App schreibt Uhrzeiten, Countdown und die Ziffern in Texten wie das System der Region – auf Persisch ۰–۹, in Saudi-Arabien und Ägypten ٠–٩. Der Prototyp schreibt Uhrzeiten immer mit 0–9 und Zahlen über `Intl` (in Chromium ist Bengali dort ০–৯, unter iOS 0–9).
- **Kalender der Datumszeile** (entschieden mit dem Plan): Ist der Kalender der Region islamisch (`ar_SA`), steht in der ersten Zeile das gregorianische Datum; der Prototyp kennt nur `ar` ohne Region.
- **Kurzes Datum eines anderen Tages:** iOS schreibt den kurzen Wochentag („أربعاء، 11 نوفمبر“); im Prototyp gibt `Intl` auf Arabisch die lange Form, die dort über die Zeiten am Rand läuft. Wie seit Phase 12 im Deutschen folgt die App iOS.
- **Russische Texte mit Zahl:** Die Entwürfe umgingen die Mehrzahl („Дней: {d} · намазов: {n}“, „нужно восполнить“). Mit `PLURAL` stehen natürliche Formen („21 день × 5 намазов“, „намазов к восполнению“); geändert im Prototyp, also kein Unterschied zum Prototyp.

### Annahmen in der Umsetzung

- **Status „Needs Review“:** Die zwölf Sprachen ab FR stehen im String Catalog mit `needs_review`; iOS zeigt die Texte wie übersetzte. Ein eigener Kommentar je Text wäre doppelt.
- **Mehrzahl nur, wo sich die Form ändert:** `PLURAL` hat Einträge für 15 Texte und nur in den Sprachen, deren Zählwort sich ändert (DE, EN, ES, FR, NL, BS, SQ, AR, UR, RU, IT). Türkisch, Indonesisch, Malaiisch, Bengali und Persisch behalten die Einzahl nach Zahlen. Texte, deren Zahlen nie eine andere Form verlangen (Rakʿas 2–4 im Deutschen), bleiben wie in `T`. Ohne Zahl im Text (`qcResultUnit`, `qadaOpen`, `rakFard`) bekommt der Text die Zahl trotzdem, damit die Einheit unter der großen Zahl passt.
- **Formatieren mit der Locale der Textsprache:** Nur so wählt iOS die Mehrzahl der Sprache und nicht die des Geräts. `String(format:locale:)` setzt dabei Argumente in Texten von rechts nach links in Isolierzeichen (U+2068 … U+2069); unsichtbar und für die Leserichtung richtig.
- **Zeitspannen von rechts nach links:** Im Isolat eines Arguments stand „07:14–07:59“ von links nach rechts, mit dem Beginn links. `L10n.timeRange` setzt davor eine Markierung der Richtung (U+200F); so beginnt die Spanne rechts wie im Prototyp, wo der Browser Ziffern und Strich im Absatz von rechts nach links ordnet.
- **Leserichtung aus der App:** Wählt man in der App eine Sprache, die nicht die des Geräts ist, folgt die Leserichtung der App (`L10n.layoutDirection` in `RootView`, Widgets, Live-Aktivität); SwiftUI spiegelt dann auch Navigationsleiste und Tab-Leiste. Die Plätze der Dynamic Island (links/rechts) bestimmt iOS nach der Sprache des Geräts; nur ihr Inhalt folgt der App.
- **Arabisch ohne Region:** Wird Arabisch in der App gewählt und spricht das Gerät eine andere Sprache, gilt `ar` ohne Region wie `LOC` – also 0–9 und gregorianisch. Mit einem arabischen Gerät gilt dessen Region (z. B. `ar_SA`: ٠–٩).
- **Verse ohne Übersetzung:** In den zwölf Sprachen steht der englische Platzhalter und der englische Name der Sure; auf Arabisch keine Übersetzung – die Zeile entfällt in Karte, Liste und beim Teilen.
- **Textlängen** (`make capture`, Standardgröße): In keiner der zwölf neuen Sprachen wird etwas abgeschnitten – gesucht mit Texterkennung nach „…“ (`scripts/find-ellipsis.swift`; die einzigen Funde sind die Auslassungspunkte der Formel „At-taḥiyyātu li-llāh …“ selbst) und für AR, UR, FA, BN von Auge in den Kontaktbögen. Die Prüfung von Xcode meldet dieselben Arten wie im Deutschen; mehr Hinweise gibt es auf Arabisch und Urdu bei `contrast` (die gedimmten Namen vergangener Gebete: Die Striche der arabischen Schrift sind dünner, die Farben sind in allen Sprachen dieselben) und auf Urdu bei `textClipped` (62 statt 5–15): iOS setzt Urdu in Nastaliq mit sehr hohen Zeilen; das ist ein Hinweis für größere Schrift, bei Standardgröße ist nichts abgeschnitten. Stichprobe Urdu in xxxL (Zeiten, Einstellungen, Onboarding, Anleitung, Nachholen): Die Zeilen wachsen mit, nichts abgeschnitten. Von DE/TR/EN/ES sind nur die Bildschirme der Phasen 12–14 neu aufgenommen (Onboarding 4, anderer Tag, Durchlauf, Unterstützen, Lizenzen, Widgets, Live-Aktivität); die übrigen hat Phase 11 geprüft.
- **Widgets und Live-Aktivität in RTL** sind im Katalog (`-debugCatalog widgets|live`) gegen den Prototyp geprüft, nicht im System auf Home- und Sperrbildschirm.
- **Nicht geprüft:** iPhone Duo (Simulator aus), echtes Gerät, VoiceOver von Hand in RTL.

## Annahmen in Phase 14

Geprüft am 15.11.2026 auf dem iPhone 18 Pro mit iOS 27.2 gegen die Referenzbilder aus dem Prototyp v0.8: `system/90`, `91`, `93`–`96` im Katalog (`make compare-system`) und im System (UI-Hilfsprojekt); nach dem Änderungswunsch zum Rechteck `90`, `93` und `96` neu aufgenommen und noch einmal abgeglichen. `make test`: 1007 Tests grün (PrayerCore 456, DesignSystem 223, Features 328). Die Übersicht steht in `docs/REFERENCE-CHECK.md` unter „Phase 14“.

### Was mit den Referenzbildern übereinstimmt

- Live-Aktivität hell und dunkel (`93`, `96`): Kerahat golden (`#F3C979`) auf der Spur, 7 pt, eckige Enden; vorbei blasser; App-Symbol 16 pt mit Radius 4 vor „Vaqt“.
- Widget „Live“ (`91`): Akzentverlauf, Kopf wie in der Live-Aktivität, Bogen 314 × 116 (ARCS `wla`) mit Zeiten, „Maghrib · 16:27“ und Countdown 30 pt; die Punkte liegen auf 0,5 pt wie im Prototyp.
- Rechteck (`90`, im Stil der Live-Aktivität): Bogen 160 × 72 (ARCS `acc`) mittig, Spur 5 pt mit gefülltem Fortschritt, Gebete 13 pt mit Symbol, das laufende 15 pt mit Schein, Knopf 3,6 pt mit weißem Ring, Kerahat gestreift; im Bogen „Maghrib · 16:27“ (11 pt) und der Countdown (17 pt gerundet). Die Gebete liegen auf 0,5 pt wie im Prototyp.

### Was abweicht und bleibt

- **Rechteck einfarbig:** Der Sperrbildschirm zeigt nur eine Farbe; abgestuft wird über die Deckkraft. Dunkle Teile – Symbole auf begonnenen Gebeten, die Mitte des Knopfes, der Ring um eng liegende Gebete, der Grund unter den Kerahat-Strichen – zeigt iOS durchsichtig, also wie ausgestanzt. Kerahat ist gestreift (dunkler Grund, weiße Striche 1,6/1,4) statt golden, damit es auf dem gefüllten wie auf dem offenen Teil der Spur zu sehen ist; vorbei 0,5, laufend 1. Uhrzeiten an den Enden fehlen: bei 72 pt Höhe wären sie unter 9 pt groß. Die Schrift im Bogen wächst wie in der Live-Aktivität nicht mit Dynamic Type.
- **Rechteck alle 10 Minuten:** Mit Einträgen alle 5 Minuten wurde das Archiv der Zeitleiste des Rechtecks 10,5 MB groß, und iOS lehnte sie ab („too large timeline archive“, die Grenze liegt bei 10 MiB); auf dem Sperrbildschirm stand dann nur der Platzhalter. Mit 10 Minuten ist es 5,4 MB groß, und der Knopf rückt auf dem kleineren Bogen um dieselben gut 2 pt wie im Widget „Live“ alle 5 Minuten (3,7 MB). Klein, mittel, Ring und Zeile zeigen keinen Bogen und bekommen nur Einträge zu den Ereignissen (0,1 MB). `KerahatWindow.Kind` ist dafür `Codable` – SwiftUI meldete in den Widgets „ID type is not Encodable“.
- **App-Symbol im Kopf immer hell:** Spec § 9.1 nennt hell und dunkel. iOS zeichnet die Live-Aktivität auf dem Sperrbildschirm aber auch im hellen System dunkel, und die dunkle Fassung von `AppIcon` ist durchsichtig – auf dem Akzentverlauf, der in beiden Erscheinungsbildern gleich ist, blieb nur ein blasser Bogen. Live-Aktivität und Widget „Live“ zeigen deshalb immer die helle Fassung mit Kachel. `96` zeigt im Prototyp die dunkle.
- **Laufendes Kerahat in der Live-Aktivität:** Deckkraft 1 wie in Spec § 9.3; im CSS gewinnt durch die Reihenfolge der Regeln 0,95 (`.arc-la .arc-k.on-track`).
- **Sperrbildschirm im System:** iOS 27 stellt Ring und Rechteck unten auf den Sperrbildschirm und das Rechteck vor den Ring; der Prototyp zeigt sie unter der Uhr, den Ring zuerst. Hintergrund, Uhr und Insel zeichnet iOS.
- **Countdown der Widgets mit Debug-Uhr:** Nach einem Start mit `-debugTime` zeigen Widgets einige Sekunden lang die Debug-Uhr des vorigen Laufs, bis WidgetKit neu geladen hat. Die Skripte des UI-Hilfsprojekts warten deshalb länger (12 bzw. 27 s). Ohne Debug-Uhr betrifft das nichts.

### Annahmen in der Umsetzung

- **Widget „Live“:** ein eigenes Widget (`PrayerLiveWidget`, Kennung `PrayerLive`) nur in der Größe mittel, weil es von jeder Größe nur eine Ansicht je Widget gibt; dieselbe Zeitleiste wie die übrigen. Auf dem Gerät ist es größer als 338 × 158 (iPhone 18 Pro); Kopf oben über die ganze Breite, der Bogen behält seine feste Größe und steht mittig darunter, der Rest bleibt unten frei. Die Schrift wächst wie in der Live-Aktivität nicht mit Dynamic Type, weil der Text im Bogen steht.
- **Ohne Ort oder Zeiten** (der Prototyp zeigt es nicht): Das Widget „Live“ zeigt den Kopf und mittig „Stadt wählen“ bzw. den Hinweis `noTimes`; das Rechteck wie bisher Name der App und Hinweis; der Ring das App-Symbol (24 pt, Radius 22,4 %) statt der Mondsichel – iOS zeigt es auf dem Sperrbildschirm einfarbig. `AppGlyph` gibt es nicht mehr.
- **Rechteck ohne dritte Zeile:** „Ischa 18:17“ (das Gebet danach) entfällt wie im Prototyp; „Sonnenaufgang · 07:14“ wird kleiner, wenn es nicht zwischen die Gebete an den Enden passt (höchstens 124 pt breit).
- **Jetzt-Punkt:** Im Widget „Live“ rückt er alle 5 Minuten (entschieden mit dem Plan), im Rechteck alle 10 Minuten (oben). In der Live-Aktivität steht der Bogen wie seit Phase 9 bis zum Gebetsbeginn im Stand beim Start; iOS zeichnet sie nicht von selbst neu.
- **Mitteilungen:** Die App ändert nichts; iOS zeigt in Mitteilungen das App-Symbol selbst (Spec § 9.1). `system/92` ist nur als Referenz neu.
- **Name im System:** `CFBundleDisplayName` ist „Vaqt“ in allen Sprachen, ohne Übersetzung in `InfoPlist.xcstrings`. Die Dialoge zu Standort und Mitteilungen zeichnet iOS mit diesem Namen; `alLocTitle`/`alNotTitle` stehen nur im nachgebauten Dialog des Prototyps. Nach der Umbenennung fragte iOS im Simulator noch einmal „Allow Live Activities from Vaqt?“ und später „Always Allow“.
- **Simulator:** Der alte Platzhalter-Build `com.example.gebetszeiten` („Gebetszeiten“) ist noch installiert; seine Widgets sind von Home- und Sperrbildschirm entfernt. Die Widgets von „Vaqt“ liegen auf der Seite links neben der des Hilfsprojekts.

## Annahmen in Phase 13

Geprüft am 15.11.2026 auf dem iPhone 18 Pro mit iOS 27.2 gegen die Referenzbilder aus dem Prototyp v0.8: neu `iphone/43`–`49` (Durchlauf, `make compare-walk`), dazu `40`–`42` (`make compare-guide`, 41/42 mit dem UI-Hilfsprojekt), `50`/`51` (`make compare-verses`) und `72`. Ohne Referenzbild: der Ablauf mit Tippen (`iphone-43-49-walk-flow.txt`), RTL, xxL bis AX5, die Seite „Lizenzen“. `make test`: 996 Tests grün (PrayerCore 451, DesignSystem 217, Features 328). Die Übersicht steht in `docs/REFERENCE-CHECK.md` unter „Phase 13“.

### Was mit den Referenzbildern übereinstimmt

- Durchlauf hell und dunkel (`43`–`49`): Kopf mit Kreis, Gebet und Schrittzeile, Fortschritt 4 pt, Kachel 172 pt mit Haltung 126 pt, Marke „Rezitation: laut/leise“, Titel, Anweisung, Formelkarte mit Amiri 27 pt, Rakʿa-Punkte auf der Startseite, Haken am Ende, Knöpfe 1 : 1,6, auf der Startseite „Beginnen“, am Ende „Fertig“.
- Knopf „Gebet Schritt für Schritt“ mit Zeile darunter (`40`–`42`), Formeln in Amiri 23 pt (`41`), Verse in Amiri Quran 31 pt (`50`, `51`). Die Grundlinie des Arabischen liegt auf 0,1–1 pt wie im Prototyp.

### Was abweicht und bleibt

- **Lage im Bildschirm:** Der Durchlauf beginnt am sicheren Bereich (62 pt), im Prototyp bei 54 pt; die Knöpfe stehen 12 pt über dem Home-Indikator. Die Seite dazwischen ist in der App 22 pt höher und steht mittig darin.
- **Breite der Texte:** wie bisher die Laufweite des Systems (entschieden in Phase 11). Schrittzeile, Anweisungen und die Titel der Knöpfe laufen etwas breiter; in `47` bricht „Stirn, Nase, …“ ein Wort früher um, in `48` hat „Lies at-Tahiyyāt …“ eine Zeile mehr (die Seite steht dort 12 pt höher).
- **Knöpfe:** 1 : 1,6 der 12 pt breiteren App, 132 und 212 pt statt 128 und 204 pt.
- **Kreis zum Schließen:** echtes Liquid Glass (`.buttonStyle(.glass)`) statt der Nachbildung im CSS; dunkel heller als im Prototyp.
- **Symbole:** SF Symbols statt der Zeichnungen des Prototyps – Symbol des Gebets auf der Startseite, Haken am Ende (`checkmark` ist höher als `check`), Pfeile und Abspielen in den Knöpfen (in Größe und Abstand angeglichen).
- **Kopfkarte bei 402 pt** (`40`): „Sitzen · Salām“ passt noch in die erste Zeile der Rakʿa-Folge; im Prototyp (390 pt) bricht es um. Alles darunter steht in der App 35,7 pt höher. In Referenzbreite (Katalog `guide`) stimmt es.
- **Umbrochene Verse:** Amiri Quran ist höher (2,449-fach) als die Zeile im CSS (2,15-fach). Eine Zeile steht genau wie im Prototyp; bricht ein Vers um – nur bei großer Schrift, alle sechs Verse passen bei Standardgröße in eine Zeile –, haben seine Zeilen den Abstand der Schrift, 14 % mehr als im CSS. `lineHeight(.exact)` (iOS 26) träfe den Abstand, setzt die Grundlinie aber fast 20 pt zu hoch (gemessen).
- **Einblenden:** Das Vollbild erscheint wie jedes `fullScreenCover` des Systems von unten, nicht mit `walkUp` des Prototyps (30 pt, 0,4 s).
- **Reduce Motion:** Spec § 9.6 sagt „nur überblenden“, der Prototyp schaltet dann alle Animationen ab. Die App folgt der Spec (Spec > HTML).
- **`72`:** zusätzlich die Zeile „Lizenzen“ unter „Über“ (Spec § 9.7); der Prototyp hat sie nicht.

### Annahmen in der Umsetzung

- **Welches Gebet:** das, das die Anleitung gerade zeigt (`guideState().p`: die Wahl, sonst das aktuelle); ohne Zeiten Fadschr. Wechselt währenddessen das aktuelle Gebet, bleibt der Durchlauf bei seinem.
- **Zustand:** wird nicht gespeichert; Schließen verwirft ihn, wie `S.walk` im Prototyp. Im Hintergrund bleibt er erhalten, solange iOS die App nicht beendet.
- **VoiceOver:** Die Schrittzeile wird bei jedem Schritt angesagt (Ansage mit hoher Priorität, `aria-live`). Der Fokus bleibt auf „Weiter“, nach „Zurück“ auf „Zurück“, auf der Startseite auf „Beginnen“ (`focusNext`). Das Vollbild heißt „Gebet Schritt für Schritt: Dhuhr“, der Titel ist Überschrift, der Fortschritt eine Fortschrittsanzeige des Systems; Haltung, Symbole und Rakʿa-Punkte sind ausgeblendet, die Formel ist ein Element (Arabisch als Arabisch markiert). Zwei-Finger-Z und Esc auf der Tastatur schließen. Geprüft ist der Baum der Bedienungshilfen, nicht VoiceOver von Hand; dass der Fokus nach dem Schließen auf den Knopf zurückkehrt, übernimmt das System.
- **Große Schrift:** Der Kopf wächst bis AX1 wie die obere Leiste; die Seite scrollt, wenn sie nicht passt. Die Knöpfe stehen nebeneinander, solange beide Titel in eine Zeile passen (bei Standardgröße), sonst untereinander mit „Weiter“ oben (ab xxL). Kachel, Figur und Formelkarte haben feste Größen wie im CSS; die Schrift darin wächst.
- **Duo:** Knöpfe innen höchstens 420 pt breit (`.walk-actions` im Prototyp), die Seite mittig. Duo-Simulator aus, ungeprüft.
- **Schrift:** Amiri und Amiri Quran 1.003, unverändert aus der Release von aliftype/amiri (Prüfsumme des Archivs wie auf GitHub; `docs/THIRD-PARTY.md`). Google Fonts – damit zeichnet der Prototyp – liefert dieselbe Fassung. Nur der Schnitt Regular; registriert beim ersten Gebrauch für den Prozess, ohne Eintrag in der Info.plist. Widgets und Live-Aktivität brauchen sie nicht.
- **Lizenzseite:** je fremdem Teil eine Gruppe mit Name, Lizenz und Zweck; der Lizenztext klappt auf, im englischen Original und für VoiceOver als Englisch markiert. Die vier neuen Texte stehen in `T` in allen 16 Sprachen; importiert sind DE/TR/EN/ES, die zwölf übrigen sind KI-Entwürfe wie die anderen und kommen mit Phase 15.
- **Ungeprüfte Texte:** Kennzeichnung im String Catalog (`TODO(review)`), in der App selbst kein Hinweis – wie im Prototyp.
- **Referenzbild `42`:** neu aufgenommen. `capture-prototype` setzte den Bildlauf zwischen den Zuständen nicht zurück, und `42` stand seit Phase 12 so weit unten wie `41`.

## Annahmen in Phase 12

Geprüft am 15.11.2026 auf dem iPhone 18 Pro mit iOS 27.2 gegen die Referenzbilder aus dem Prototyp v0.8 (`scripts/capture-prototype`, `design/screenshots/INDEX.md`): `make compare-today`, `-qibla`, `-guide`, `-verses`, `-qada`, `-settings` mit den neuen Zuständen, dazu die dunklen Fassungen von `01`, `05`, `61`, `72`, `82`, `83` einzeln. `make test`: 960 Tests grün. Die Übersicht steht in `docs/REFERENCE-CHECK.md` unter „Phase 12“.

### Was mit den Referenzbildern übereinstimmt

- Obere Leiste mittig mit dem Kreis rechts (`10`–`23`, `30`–`34`, `40`–`42`; Verse und Nachholen nur der Kreis), auch in RTL.
- Kerahat auf der Spur in allen drei Zuständen (`10`, `14`, `15`), Tage-Navigation, Textlink und der andere Tag (`23`), der Keil und die Statuszeilen der Qibla (`30`, `33`, `34`; Kompass 1,5 % Abweichung), der Rechner als Karte (`61`), Onboarding-Seite 4 (`05`), „Unterstützen“ (`83`), „Manuelle Winkel“ (`82`), Zeile und Symbol unten in den Einstellungen (`72`).

### Was abweicht und bleibt

- **Kerahat an einem anderen Tag** (`23`): Der Prototyp blendet die Abschnitte nach der Uhrzeit von heute ab („vorbei“); die App folgt der Spec (§ 9.4: kein „jetzt“, kein „vorbei“) und zeichnet alle drei gleich kräftig.
- **Kurzes Datum im Bogen** (`23`): Die App nimmt das Format des Systems – auf Deutsch „Mi. 11. Nov.“, der Prototyp (Chromium) „Mi., 11. Nov.“. Wie bei allen Daten der App gilt das Format von iOS.
- **Leiste, wenn die Chips nicht ganz passen** (`19`, `40`–`42` auf Deutsch): Im Prototyp laufen die Chips dann unter den Kreis; die App lässt sie mittig, so weit es geht, und hält 8 pt Abstand zum Kreis. Auf der Anleitung stehen die Chips deshalb rund 8 pt weiter links als im Prototyp.
- **Anleitung und Verse** (`40`–`42`, `50`, `51`): Der Prototyp v0.8 zeigt schon den Knopf „Gebet Schritt für Schritt“ und die Amiri-Schrift; beides kommt mit Phase 13. Bis dahin weichen dort Kopfkarte, Ablauf und Vers ab; die Leiste stimmt.
- **Breitere Fläche:** Die Einleitung der Rechner-Karte, die Legende der Qibla und die Zusätze der Regeln für hohe Breiten brechen in der 12 pt breiteren App anders um (eine Zeile weniger), wie bisher bei Fließtexten.

### Annahmen in der Umsetzung

- **Gewählter Tag:** wird nicht gespeichert; er bleibt, solange die App läuft, auch beim Wechsel der Tabs, und rückt um Mitternacht mit (der Abstand zu heute bleibt). Countdown, Anleitung, Mitteilungen, Widgets und Live-Aktivität bleiben bei heute. Gibt es an dem Tag keine Zeiten (Mitternachtssonne), steht der Hinweis „keine Zeiten“ statt Bogen und Karten.
- **Mock-Zeiten für andere Tage und „Manuelle Winkel“:** Mit `-debugFixtureTimes` rechnet die App wie der Prototyp – Mock-Zeiten von heute plus die Verschiebung aus dessen Sonnenmodell (`dayTimes()`, `manualHL()`; `FixtureSunModel`, nur DEBUG). Die Werte stimmen mit den im Prototyp gerechneten überein (Tests). Echt rechnet immer Adhan Swift für das Datum.
- **Textlink „Zurück zu heute“:** steht im Prototyp auf einer Textzeile des Kopfes – 5 pt unter dem Datum, der Bogen rückt um 22,1 pt (im Browser gemessen); die App übernimmt diese Maße.
- **Live-Aktivität:** zeichnet Kerahat bis Phase 14 weiter als dünne Striche innerhalb des Bogens und zeigt im Kopf noch die Mondsichel (Bauplan, Phase 14).
- **Neue Texte:** Der Import liest die Nachträge vom 15.11.2026 hinter `T` (DE/TR/EN/ES, 333 Einträge); die Texte von „Schritt für Schritt“ sind schon im Katalog, gebraucht werden sie in Phase 13. Die zwölf weiteren Sprachen übergeht der Import bis Phase 15; die Sprachauswahl hat bis dahin vier Sprachen.
- **„Überspringen“:** steht wie im Prototyp v0.8 auf den Schritten 1 bis 3 und führt zu Seite 4; erst „Los geht’s“ schließt das Onboarding ab.
- **Duo:** Die Bilder `duo/*` sind von v0.7 und nicht neu aufgenommen; der Duo-Simulator ist aus (Platte). Die senkrechte Leiste ist unverändert; die neuen Elemente (Pfeile, Keil, Karte, Seite 4) stehen innen nach Spec § 8 in der linken bzw. rechten Spalte, ungeprüft.

## Annahmen in der Beta-Vorbereitung

Ohne Konto am 14.11.2026, auf dem Stand von Phase 11. Geprüft: `make archive` mit `scripts/check-archive` (in Ordnung bis auf die Platzhalter), `make build` ohne Warnung, `make test` mit 928 Tests, die App im iPhone 18 Pro im Zustand von `iphone/10` (wie das Referenzbild) und ein Lauf des UI-Hilfsprojekts.

- **Nur iPhone:** `TARGETED_DEVICE_FAMILY` steht jetzt mit „1“ an beiden Targets. XcodeGen setzte dort „1,2“ und überschrieb damit das „1“ des Projekts; App und Extension waren bisher als iPhone- und iPad-App gebaut. Als iPad-App mit nur Hochformat hätte Apple den Upload abgelehnt; es war auch die einzige Warnung im Release-Build. Auf dem iPhone ändert sich nichts, auf dem Duo innen ist es nicht geprüft (oben unter „Am Gerät prüfen“).
- **Debug in Release:** Die Startargumente wertet nur `LaunchOptions` aus, hinter `#if DEBUG`; in Release startet die App mit `.live`. `DebugClock` steht jetzt ebenfalls hinter `#if DEBUG`. `WidgetState.Debug` bleibt in Release, weil App und Widget dasselbe Format lesen; es ist dort immer leer. `scripts/check-archive` sucht in den Binärdateien nach Debug-Startargumenten und Debug-Typen.
- **Protokoll:** Das Subsystem ist die Bundle-ID der App (`AppInfo.bundleIdentifier`) statt des festen „com.example.gebetszeiten“; die Befehle im README lesen sie über `scripts/bundle-id`.
- **Seite „Datenschutz“ und Begründung der Standortabfrage:** bleiben wie im Prototyp (oben unter „Vor dem App Store“).
- **Link „Quellcode“:** bleibt ein Platzhalter, bis das Repo öffentlich ist; „Was testen“ nennt ihn als bekannt.
- **Testinstallation auf dem iPhone:** bleibt bei den vorläufigen Kennungen des persönlichen Teams, nichts davon im Repo. Die echte Bundle-ID nicht mit einem persönlichen Team verwenden, sonst registriert Xcode sie dort (README, „Bundle-ID und App Group“).

## Annahmen in Phase 11

Geprüft ist auf dem iPhone 18 Pro mit iOS 27.2, mit `make capture`: jeder der 26 Bildschirme ganz durchgescrollt, in Deutsch, Türkisch, Englisch und Spanisch, bei AX5, dunkel und in RTL, dazu je Bildschirm die Prüfung der Bedienungshilfen von Xcode (`performAccessibilityAudit`) und der Baum der Bedienungshilfen. Auf dem iPhone Duo zugeklappt: `duo/closed-*` und AX5; aufgeklappt nicht (siehe „Entschieden mit dem Plan für Phase 11“). Die Übersicht aller Referenzbilder steht in `docs/REFERENCE-CHECK.md`.

### Sprachen

- **Textlängen:** Bei Standardgröße wird in keiner Sprache etwas abgeschnitten; gesucht mit Texterkennung nach „…“ in allen Aufnahmen. Die einzigen Auslassungspunkte stehen in der Formel selbst („At-taḥiyyātu li-llāh …“, wie in `FORMULA`). Widgets und Live-Aktivität passen auch auf Türkisch („1:10:48 sonra“, „İkindi vaktine kalan“).
- **Türkische Endung:** berechnet (oben unter „Entschieden mit dem Plan für Phase 11“).
- **Name in der Widget-Galerie:** bleibt `appName` in der Sprache des Geräts (Phase 9).

### Große Schrift

- **Ab den AX-Größen** (`dynamicTypeSize.isAccessibilitySize`) stellen sich enge Zeilen um. Bei AX5 brachen sonst Uhrzeiten und Zahlen mitten in der Zahl um („05:1 / 6“, „50 / 1“) und Namen mitten im Wort („Dhuh / r“):
  - Gebetskarte: Die Uhrzeit steht unter dem Namen, die Kerahat-Zeile darunter, alle über die Breite der Karte; Symbol und Glocke bleiben.
  - Fakten-Kacheln der Anleitung: untereinander, jede über die ganze Breite.
  - Zeilen mit Stepper (Nachholen, Rechner, Minutenkorrektur): Name, darunter Zahl, darunter der Stepper.
- **Begrenzt:** Die Zeile über dem Countdown im Bogen wächst höchstens bis „xxxLarge“, die größte Stufe des Prototyps (`iphone/19`), und wird schmaler, wo sie die Marker berührte; der Countdown selbst wie bisher höchstens ×1,05. Der Titel des gewählten Chips darf ab AX1 auf 80 % schrumpfen, statt mit „…“ zu enden („Anleitung“).
- **Silbentrennung:** iOS 27.2 trennt in SwiftUI selbst (bei AX5 gesehen: „Stand-ortzu-griff“, Fußzeilen der Listen). Die weichen Trennstriche von `Hyphenation` stehen dort, wo der Prototyp trennt, und sichern das für iOS 26 ab. Bei Standardgröße ändern sie nichts.
- **Seiten scrollen:** Qibla, Onboarding, Einstellungen und die Seiten der Tabs scrollen bei AX5, wie in den Phasen 4 und 7 angenommen; abgeschnitten wird nichts.
- **Widgets:** wachsen begrenzt mit (oben). Die Live-Aktivität bleibt bei den Größen des Prototyps: Ihre Höhe auf dem Sperrbildschirm ist begrenzt, die Insel hat feste Maße.

### Barrierefreiheit

- **VoiceOver** (Baum der Bedienungshilfen): Alle Symbolknöpfe haben einen Text – Einstellungskreis, Chips, Glocke („Mitteilung für Fadschr: Ton. Tippen zum Ändern.“, Spec Z. 94), Stepper („Fadschr eine Minute früher“, „Ein Asr nachgeholt“), Teilen, Kopieren, „Abspielen“, Segmente mit „ausgewählt“. Der gewählte Chip ist jetzt ein Element („Zeiten, ausgewählt“); vorher zeigte der Baum Symbol und Titel als eigene Teile. In der Dynamic Island nennen kompakt links und die Minimal-Ansicht den Namen des Gebets, damit der Countdown nicht ohne Bezug vorgelesen wird. Auf dem Duo heißen die Einträge der senkrechten Leiste wie die Seiten, die gewählte mit „ausgewählt“.
- **Tippziele:** mindestens 44 pt. Kleiner sind nur Bedienelemente des Systems in den Sheets (Schließen-Kreis 36 pt, „Abbrechen“ 36 pt hoch, der Griff).
- **Bewegung reduzieren:** im Code durchgesehen – Pager, Chips, Onboarding, Toast, Glocke, Balken beim Nachholen, Puls des Kompasses, Wellenform und Druck auf Play folgen der Einstellung; übrig bleiben Überblendungen.
- **Farbe nie allein:** laufendes Gebet mit Chip „Jetzt“, Kerahat mit Text „Kerahat bis …“, Qibla ausgerichtet mit Haken und Text, gewählte Einträge mit „ausgewählt“. Vergangene Gebete sind nur abgeblendet (Spec-Frage 8, offen in der Spec); ihre Uhrzeit sagt, dass sie vorbei sind.
- **Kontrast** (`ContrastTests`, nach WCAG 2): Die Werte der Spec stimmen (Akzent auf Weiß 5,2 : 1, dunkler Akzent auf #1C1C1E 7,8 : 1, Sekundärschrift 4,7 und 5,2 : 1, Schrift auf Akzent ≥ 5 : 1). Die Karte des laufenden Gebets und die Zeiten der Live-Aktivität sind angepasst (oben). Unter 4,5 : 1 bleiben: der Titel des gewählten Chips (Akzent auf getöntem Glas, etwa 3,9 : 1 – das Glas des Systems ist durchscheinend und ändert sich mit dem Inhalt darunter), Symbole vergangener Gebete und die ausgeschaltete Glocke in `label-3` des Systems (1,7 : 1, die Uhrzeit bzw. der Text für VoiceOver tragen die Angabe) und der Kerahat-Punkt (Zierde). Die Prüfung von Xcode meldet daneben Texte unter der schwebenden Tableiste, Texte mit dem Kerahat-Punkt im Rahmen und bewusst abgeblendete vergangene Zeilen der Widgets – das sind keine Befunde an den Farben.
- **Rechts nach links** (Pseudosprache „Right-to-Left“, alle 26 Bildschirme, Widgets und Live-Aktivität im Katalog): gespiegelte Anordnung; der Bogen läuft von rechts, Fadschr steht rechts; Ziffern, Kompass, Symbole am Bogen und das Arabische werden nicht gespiegelt (Spec Z. 145). Chevrons, Stepper, Segmente, Fakten-Kacheln und Rakʿa-Folge folgen der Leserichtung. Neu ist nichts aufgefallen.

### Darstellung

- **Dunkel** (alle 26 Bildschirme, Widgets und Live-Aktivität im Katalog): Farben aus den dunklen Tokens, Karten, Listen und Sheets des Systems; nichts mit heller Fläche oder fehlendem Kontrast. Die Live-Aktivität bleibt auch dunkel auf dem hellen Akzent (Phase 9).
- **Große Schrift auf dem Duo:** außen (382 pt neben der senkrechten Leiste) bei AX5 geprüft – dieselben Anpassungen greifen, nichts wird abgeschnitten. Innen nicht geprüft, weil das Aufklappen den Nutzer braucht.

### Leistung

Gemessen im Simulator: die CPU-Zeit des App-Prozesses je 60 Sekunden (`ps`), dazu 15 Sekunden Time Profiler (`xctrace`) auf der Zeiten-Seite. Akku, Wärme und Hintergrundläufe gehen nur am Gerät (oben unter „Am Gerät prüfen“).

| Zustand | vorher | nachher |
|---|---|---|
| Zeiten (Countdown läuft) | 0,95 % | 0,93 % |
| Qibla (fester Kurs) | 0,92 % | 0,25 % |
| Anleitung | 0,90 % | 0,23 % |
| Verse, Nachholen, Einstellungen | 0,22–0,23 % | 0,22–0,25 % |
| Hintergrund, nach dem Übergang | – | 0,07–0,09 s je 30 s |

- **Sekundentakt:** Er lief weiter, solange im Pager Qibla oder die Anleitung zu sehen waren. Die waagerechte `ScrollView` hält alle drei Seiten am Leben, und SwiftUI hält die `TimelineView` dort nicht an, anders als bei einem anderen Tab oder offenen Einstellungen. Jetzt ruht er, solange die Seite nicht zu sehen oder die App nicht aktiv ist (`CountdownSchedule`, `isPagerPageVisible`), und läuft beim ersten sichtbaren Streifen wieder an.
- **Neuzeichnen:** Auf der Zeiten-Seite kostet ein Takt rund 8 ms. Davon sind 0,6 ms eigener Code (Tagesphase, Bogen, Countdown), der Rest ist das Zeichnen in SwiftUI und Core Animation. Die Karten bauen sich nur beim Wechsel der Phase neu auf (Phase 3).
- **Hintergrund:** Die Hintergrundaktualisierung rechnet nur und bestimmt keinen Standort; der Standort kommt einmalig mit 3 km Genauigkeit, der Kompass läuft nur bei sichtbarer Qibla-Seite. Den Takt des Players gibt es nur beim Abspielen.
- **Kalter Start:** nicht gemessen; am Gerät mit Instruments (App Launch) zu prüfen.

### Annahmen in der Umsetzung

- **Werkzeug:** `scripts/ui-harness` (UI-Hilfsprojekt), `scripts/capture-matrix` (Varianten, Prüfung, Baum, Kontaktbogen), `scripts/contact-sheet.swift`, `scripts/app-icon.swift`. Große Aufnahmen liegen auf der externen Platte, wenn sie angesteckt ist.
- **Icon:** Asset-Katalog mit einem Bild von 1024 px je Erscheinungsbild (hell ohne Alphakanal, dunkel und getönt auf durchsichtigem Grund); iOS 26 legt sein Glas selbst darüber. Ein Icon aus Icon Composer (`.icon`) kann das endgültige Icon werden.
- **Datenschutz-Manifeste:** `App/PrivacyInfo.xcprivacy` (UserDefaults: `CA92.1`, `1C8F.1`), `Widgets/PrivacyInfo.xcprivacy` (`1C8F.1`); die Angaben für App Store Connect in `docs/APP-STORE.md`.

## Annahmen in Phase 10

Geprüft ist auf dem Simulator „iPhone Duo“ (iOS 27.2, Build 24B91016s) mit `make compare-duo` und Aufnahmen über `simctl`; auf dem iPhone 18 Pro sind alle Aufnahmen von 17 Zuständen pixelgleich mit `main` – bis auf die laufenden Sekunden des Countdowns und den Home-Indikator, den iOS in den Aufnahmen mal zeichnet und mal nicht.

### Was mit den Referenzbildern übereinstimmt

- **Innen quer** (`open-*`):
  - Die Spalten treffen sich am Falz, den das System meldet: ein 40 pt breiter Streifen um 475,5 pt, wie `--fold`. Links 475,5 pt, rechts bis zur senkrechten Leiste.
  - Zeiten und Qibla stehen senkrecht mittig: die Stadt bei 201 statt 202,5 pt, die Karten ab 147 statt 150 pt; Qibla-Titel bei 114 statt 112,5 pt, Richtung und Entfernung bei 262 statt 261,5 pt, Kalibrierungskarte bis 382 pt wie in der Referenz.
  - Einstellungskreis und die drei Seiten stehen als einzelne Glass-Kreise in der senkrechten Leiste, die gewählte Seite in Akzent; in Verse und Nachholen nur der Kreis; in den Einstellungen der Zurück-Knopf oben in der Leiste.
  - Einstellungen: Die Gruppen stehen in der mittigen 600-pt-Spalte. Stadt- und Adhan-Sheet sind mittige Karten, 600 pt breit (176–776 pt wie die Referenz).
  - Im Vergleich weichen die Spalten im Mittel um 2 bis 9 von 255 ab; mehr nur dort, wo unten eine Abweichung steht (rechte Spalte der Verse 19, linke der Einstellungen 14, das Sheet mit der Abdunklung des Systems bis 32). Die Leiste weicht um 14 bis 26 ab.
- **Außen** (`closed-*`): die Seiten wie auf dem iPhone neben der senkrechten Leiste mit Status, Kreis, Chips und Tabs; im Mittel 7 bis 15 von 255, die Einstellungen links 26 (Titel und Ränder des Systems).
- **RTL innen:** Die Spalten tauschen und treffen sich weiter am Falz (die erste rechts von 475,5 bis 867 pt); die Leiste bleibt rechts. Das System meldet den Falz in RTL gespiegelt.
- **Dunkel:** `open-11` und `closed-11` wie die Referenz.

### Was abweicht und bleibt

Das zeichnet iOS selbst; geprüft wird es, nachgebaut nicht.

- **Senkrechte Leiste:** 84 statt 76 pt breit, Tabs nur mit Symbol, oben Uhrzeit und Netz als Ring. Deshalb ist der Inhalt außen 382 statt 390 pt breit und die rechte Spalte innen 391,5 statt 399,5 pt. Folgen:
  - Anleitung außen: Die Rakʿa-Folge bricht um, „Sitzen · Salām“ steht in einer zweiten Zeile; was darunter steht, rückt etwa 30 pt tiefer.
  - Verse innen: „Und verrichte das Gebet zu Meinem Gedenken.“ bricht um; die Einträge darunter rücken tiefer.
- **Sicherer Bereich oben:** außen und innen 24 pt. Oben ausgerichtete Seiten (Anleitung, Verse, Nachholen, Einstellungen) beginnen dort, 10 pt tiefer als die 14 pt des Prototyps.
- **Titel der Einstellungen:** Den großen Titel und auf Unterseiten Titel und Suchfeld setzt das System an den linken Rand (21 pt), nicht in die 600-pt-Spalte; außen stehen Titel und Gruppen 20 statt 16 pt vom Rand.
- **Sheets:** innen 617 statt 597 pt hoch (26–643 statt 36–633 pt) mit Ecken von etwa 38 statt 24 pt, abgedunkelt vom System. Außen legt iOS das Sheet über die ganze Breite unter die senkrechte Leiste, statt vor ihr zu enden; den Schließen-Knopf des Adhan-Sheets legt es dort in die senkrechte Leiste.
- **Falz:** Den Schatten des Prototyps (`.crease`) gibt es nicht; das ist der Falz des Geräts.

### Annahmen in der Umsetzung

- **Unterscheidung:** Spalten nach `horizontalSizeClass` (regular), die Leisten nach der senkrechten Leiste des Systems (`toolbarVerticalEdge`), Lage und Haltung nach dem Falz (`ReservedRegion` `.division`) – keine festen Breiten außer den 600 pt der Spec für Einstellungen und Sheets. Eine Spalte wird nicht schmaler als 300 pt; ohne Falz teilt die Mitte. Alles Duo-Eigene steht hinter `#available(iOS 27.1, *)`.
- **Falz flach:** Flach aufgeklappt meldet das System den Falz als inaktiv; die Spalten treffen sich trotzdem dort. Halb aufgeklappt quer (wie ein Buch) bleiben es dieselben Spalten.
- **Hochformat innen** (Frage 17): Die Leisten stehen waagerecht wie auf dem iPhone, die Seiten untereinander in voller Breite (669 pt). iOS meldet auch hochkant regular; Einstellungen stehen deshalb auch hier als 600-pt-Spalte, Sheets als Karte.
- **Tischhaltung** (Frage 17, eigener Entwurf): Halb aufgeklappt und hochkant meldet das System den waagerechten Falz als aktiv. Dann steht der erste Teil jeder Seite über dem Falz und der zweite darunter, jeder für sich scrollbar und ohne den 40-pt-Streifen: Stadt und Bogen über den Karten, Auswahl, Kopfkarte und „Vorher“ über dem „Ablauf“, die Karte des Verses über „Letzte Tage“, Zusammenfassung und Plan über „Nach Gebet“ und dem Rechner. Die Qibla-Seite bleibt untereinander: Der Kompass passt nicht über den Falz und zeigt in der stehenden Hälfte nicht sinnvoll. Ist eine Hälfte niedriger als 160 pt, steht alles untereinander.
- **Split View** (Frage 17): compact, die Seiten wie auf dem iPhone; die senkrechte Leiste legt iOS an den Rand der App, links, wenn die App links steht.
- **Ausrichtung:** Die Info.plist bleibt bei Hochformat. iOS zeigt die App auf dem inneren Display trotzdem quer und hoch; eigener Code war dafür nicht nötig.
- **Leiste:** Einstellungskreis und Seiten sind Einträge der Leiste des Systems (`axisBehavior(.verticalPreferred)`), getrennt durch `ToolbarSpacer`, damit jeder ein eigener Kreis ist; der Gebetsteppich ist dafür ein Bild (`GlassSymbol.barImage`). Die gewählte Seite ist in Akzent getönt – eine getönte Fläche wie beim Chip bietet die Leiste nicht.
- **Pager:** Neben der senkrechten Leiste endet er an ihr; sonst schaute die nächste Seite hinter der Leiste hervor.
- **Toast:** Mit senkrechter Leiste 28 pt über dem Rand und mittig über dem Inhalt (`.toast` beim Duo). Außen geprüft mit dem UI-Hilfsprojekt (`s57-duo-toast.txt`): 29 pt über dem Rand, Mitte bei 191 pt.
- **Onboarding innen:** Text höchstens 575 pt und Knöpfe höchstens 455 pt breit, mittig – die Breiten, die das HTML innen quer neben 875 pt lässt (`.onb-page`: 150 pt, `.onb-actions`: 210 pt Rand). Als feste Ränder blieben hochkant (669 pt, ebenfalls regular) für die Knöpfe nur 249 pt, weniger als auf dem iPhone. Oben 10 pt über den Knöpfen wie im HTML, unten gilt der sichere Bereich (34 pt) statt 26 pt. Ein Referenzbild gibt es dafür nicht.
- **Protokoll:** In DEBUG nennt die App Platz, Falz und Größenklasse (Kategorie `duo`).
- **Widgets und Live-Aktivität:** unverändert (Spec § 8: „Live Activities need no changes“).

## Annahmen in Phase 9

Geprüft ist auf dem iPhone 18 Pro mit iOS 27.2. Die Bausteine in den Maßen des Prototyps zeigt der Katalog (`make compare-system`); die Aufnahmen im System – Widgets auf Home- und Sperrbildschirm, Live-Aktivität, Insel – liefen mit dem UI-Hilfsprojekt (`s41`–`s55`). Die Systemsprache des Simulators blieb Englisch.

### Was mit den Referenzbildern übereinstimmt

- **Inhalt:**
  - `91`: „Berlin“ mit Pfeil, „NÄCHSTES“, „Maghrib“, „16:27“, „in 2:01:…“, die sechs Zeiten mit Maghrib hervorgehoben und Fadschr bis Asr abgeblendet; das kleine Widget mit Stadt und Symbol.
  - `90`: Ring mit Symbol und 16:27, Rechteck „Maghrib / 16:27 · in 2:01:… / Ischa 18:17“, Zeile „Maghrib 16:27“.
  - `93`, `94`, `95`: Live-Aktivität mit Zeichen, „Gebetszeiten“, „Berlin“, Bogen mit laufendem Asr und Kerahat-Marken, „Maghrib · 16:27“ und Countdown; Insel kompakt mit Symbol und Countdown, erweitert mit „16:27“, „Berlin“, „Maghrib in“, Countdown, Balken mit Kerahat-Linie und „Asr 14:00“ – „Maghrib 16:27“.
  - `96` um 16:35: Maghrib läuft, die Aktivität zählt auf Ischa; Rechteck „Ischa / 18:17 · in 1:4… / Fadschr 05:16“. Der Hintergrund der Aktivität bleibt im dunklen System der helle Akzent.
- **Maße:** Im Katalog decken sich mittleres und kleines Widget, Rechteck, Ring, Live-Aktivität und Insel auf 1–2 pt mit der Referenz; Schriftgrößen und Farben wie im CSS.
- **Fälle:**
  - Vorlauf 30: Maghrib um 15:57 geplant, Ischa, Fadschr, Dhuhr und Asr danach. Auf 60 umgestellt: Maghrib startet sofort, die übrigen sind ersetzt. „Aus“: alle beendet (Protokoll der App).
  - Ab Gebetsbeginn: Insel kompakt „Jetzt“, erweitert „Maghrib / Jetzt“ mit vollem Balken, Sperrbildschirm „Maghrib · 16:27 / Jetzt“ mit Maghrib als laufendem Gebet.
  - Ende: Ist die App zum Gebetsbeginn vorn, beendet sie die Aktivität; „Jetzt“ steht sofort auf dem Sperrbildschirm, und die Aktivität verschwindet 15 Minuten nach Beginn.
  - Die Widgets springen zu jedem Ereignis weiter (um 16:27 auf Ischa) und laden nach einer Änderung von Minutenkorrektur, Sprache, Stadt und Methode neu.
  - Mit Mock-Zeiten ohne `-debugLiveActivity` endet eine noch laufende Aktivität (`90`).

### Was abweicht und bleibt

Das zeichnet iOS selbst; verglichen werden Inhalt, Schrift und Farben.

- **Sperrbildschirm:** iOS 27 setzt Ring und Rechteck unten auf den Sperrbildschirm statt unter die Uhr; Uhr, Datum („Thu 12“ im englischen System), „Carrier“ oben links und der Hintergrund des Simulators statt `.wall` kommen vom System.
- **Größen:** Auf dem iPhone 18 Pro sind die Widgets größer als im Prototyp – klein 164 statt 154 pt, mittel 350 × 164 statt 338 × 154, das Rechteck 162 statt 170 pt breit –, die Live-Aktivität 374 statt 366 pt breit, die erweiterte Insel 374 × 160 statt 372 × 156. Der Inhalt hält die Abstände des Prototyps; was mehr ist, bleibt Rand.
- **Enden unter dem Balken der Insel (16.11.2026, „Ja, korrigieren“):** iOS schneidet den Inhalt der erweiterten Insel unten an den runden Ecken ab, auf Höhe von „Asr 13:59 … Maghrib 16:28“ gut 25 pt vom Rand. Bündig mit dem Balken (24 pt) fehlten dem „A“ und der letzten Ziffer ein Stück. Die Zeile rückt deshalb je Seite 8 pt weiter ein (`LiveActivityMetrics.endsInset`), auch im Katalog; gegenüber `system/95` stehen die Enden so 8 pt weiter innen.
- **Balken der Insel:** iOS zeichnet die `ProgressView` mit Zeitspanne dünner (etwa 4 pt) und mit eigener Spur statt 6 pt mit Weiß zu 18 %; eine eigene Zeichnung liefe nicht von selbst weiter.
- **„0:00“ vor „Jetzt“:** Läuft die App zum Gebetsbeginn nicht, setzt iOS die Aktivität auf `stale`, zeichnet sie aber erst etwas später neu; im Simulator stand bis zu gut zwei Minuten „0:00“. Am Gerät zu prüfen (oben unter „Vor dem App Store“).
- **Fadschr-Symbol im Bogen:** das SF Symbol `sun.horizon` wie seit Phase 2, nicht die Zeichnung des Prototyps.
- **Zeile über der Uhr:** Schrift, Größe und Abstand des Symbols bestimmt iOS; der Katalog ahmt die Zeile nur nach. Im Vergleich weicht beim Zubehör von `90` vor allem der Hintergrund ab (Verlauf statt `.wall`).
- **Name in der Widget-Galerie:** In einem englischen System heißt das Widget „Prayer Times“ (`appName` in der Sprache des Geräts).
- **Einstellungsseite `iphone/79`:** zeigt jetzt neun Zeilen (Aus bis 120 Minuten) statt drei (entschieden mit dem Plan).

### Annahmen in der Umsetzung

- **Stand in der App Group:** ein JSON-Wert `widgets.state` (`WidgetState`) mit der Sprache, in der die App ihre Texte zeigt, auch ohne eigene Wahl – die Extension läuft sonst in der Sprache des Geräts. Er wird nur geschrieben und die Widgets nur neu geladen, wenn er sich geändert hat.
- **Zeitleiste:** ein Eintrag für jetzt und einer zu jedem Ereignis der nächsten 24 Stunden; die nächste Zeitleiste holt das Widget beim letzten Eintrag, ohne Zeiten um Mitternacht. Fehlen die Zeiten eines der drei Tage um einen Zeitpunkt, zeigt das Widget wie die Zeiten-Seite den Hinweis.
- **Live-Aktivität:** Eine Aktivität beginnt frühestens, wenn die des vorigen Gebets endet (bei langem Vorlauf oder Maghrib und Ischa dicht beieinander), außer die beiden Gebete liegen weniger als 15 Minuten auseinander. Höchstens fünf kommende (Grenze von iOS); eine, deren Gebet begonnen hat, zählt nicht mit. Was schon läuft, bleibt bei einer Änderung des Vorlaufs stehen; ersetzt werden die geplanten. Läuft die App, frischt sie den Bogen einer laufenden Aktivität auf.
- **Ende ohne laufende App:** Die App bittet um die nächste Hintergrundaktualisierung zum Ende der nächsten Aktivität, sonst in zwölf Stunden; wann iOS weckt, entscheidet iOS.
- **Debug-Uhr:** Inhalte stehen in der Zeit der App, Countdown, Ring und Balken laufen in Gerätezeit (`clockOffset`). Mit Mock-Zeiten bekommen die Widgets Mock-Zeiten und Debug-Uhr über die App Group.
- **Schrift:** Die Widgets haben die Schriftgrößen des Prototyps; seit Phase 11 wachsen sie bei großer Schrift begrenzt mit (`WidgetTextScaling`).
- **Stiller Hinweis:** `App/Sounds/live-activity-silence.caf` (0,5 s Stille, IMA4) als Ton des Hinweises beim geplanten Start; ohne eigene Datei spielte iOS seinen Ton.
- **Fläche auf dem Sperrbildschirm:** Ring und Rechteck tragen `AccessoryWidgetBackground` im Inhalt, das Rechteck mit Radius 18 wie `.acc-rect`; als Hintergrund des Containers ließe iOS 27 sie weg.

## Annahmen in Phase 8

Geprüft ist auf dem iPhone 18 Pro mit iOS 27.2. Für `system/92` wurden die Systemsprache des Simulators auf Deutsch und die Statusleiste auf 11:52 gestellt, danach wieder zurück. Die Abläufe liefen mit dem UI-Hilfsprojekt (`s36`–`s40`). Was iOS vormerkt, steht im Protokoll der App.

### Was mit dem Referenzbild übereinstimmt

- **Inhalt:** oben „Dhuhr · 11:52“ – „Zeit für Dhuhr in Berlin.“ – „jetzt“, darunter „Dhuhr in 10 Minuten“ – „Dhuhr beginnt um 11:52 Uhr.“. Die Erinnerung kam zehn Minuten vor der Mitteilung. Die neuere steht oben, wie im Referenzbild. Die große Uhr zeigt 11:52.
- **Maße:** Jede Karte ist 66 pt hoch, zwischen ihnen liegen 8 pt – wie `.notif` und `.n-stack` im Prototyp.
- **Fälle:**
  - Ischa („Lautlos“) kommt ohne Ton, der Sonnenaufgang („Aus“) gar nicht. Maghrib auf „Lautlos“ getippt: neu geplant, ohne Ton. Auf „Aus“: Maghrib fehlt.
  - Stadt Istanbul: neu geplant mit „Zeit für Ischa in Istanbul.“ um 19:23.
  - Asr „Hanafi“: Asr um 14:36. Methode Diyanet: neu geplant; mit Mock-Zeiten bleiben die Uhrzeiten gleich.
  - Mitteilungen in den iOS-Einstellungen aus: „0 geplant, 0 ausstehend“, unter „Mitteilungen“ steht „Mitteilungen sind in den iOS-Einstellungen deaktiviert.“, die Glocken bleiben einstellbar.
  - Vor der Erlaubnis plant die App nichts, danach 64.

### Was abweicht und bleibt

Das alles zeichnet iOS selbst; verglichen werden Titel, Text, App-Name und Zeitangabe, nicht die Form.

- **Stapel:** iOS stapelt die beiden Mitteilungen der App, oben die neuere, mit der Zahl 2 am Symbol. Aufgeklappt steht darüber „Gebetszeiten“ mit „Weniger“ und ✕. Das Referenzbild zeigt zwei einzelne Karten ohne Kopf.
- **Zeitangabe:** „Vor 10 Min.“ mit großem V; das Referenzbild schreibt „vor 10 Min.“ (`notifAgo`).
- **Symbol:** das leere Platzhalter-Symbol von iOS statt des Halbmonds auf Grün – die App hat noch kein Icon (Phase 11).
- **Karten:** dunkles Glas über dem Hintergrund des Simulators mit weißer Schrift statt der hellen Karte (`rgba(250,250,250,.74)`) mit schwarzer Schrift.
- **Datum und Statusleiste:** Das Datum bleibt „Sa. 1. Jan.“ statt „Dienstag, 10. November“, weil die Überschreibung der Statusleiste nur die Uhrzeit setzt. Oben links steht der Name des Netzes („Carrier“) statt der Uhrzeit, wie auf jedem Sperrbildschirm.
- **Ton:** Ob eine Mitteilung einen Ton hat, ist geprüft. Zu hören ist im Simulator auf diesem Mac nichts (kein Ausgabegerät); das bleibt am Gerät zu prüfen.

### Annahmen in der Umsetzung

- **Auslöser:** Jede Mitteilung bekommt einen Auslöser nach Zeitabstand (`UNTimeIntervalNotificationTrigger`), gerechnet von der Uhr der App. Sie kommt zum Zeitpunkt am Ort, auch wenn das Gerät in einer anderen Zeitzone steht oder reist; mit `-debugTime` läuft sie mit der Debug-Uhr. Was weniger als eine Sekunde entfernt liegt, geht nicht mehr an iOS.
- **Ersetzen:** Jedes Planen löscht alle ausstehenden Mitteilungen der App und merkt die neuen vor. Schon zugestellte bleiben stehen. Die Kennung bleibt für dieselbe Mitteilung gleich (`prayer.2026-11-10.dhuhr`, `reminder.2026-11-10.dhuhr`).
- **Wann neu geplant wird:** Der unsichtbare Begleiter `NotificationPlanning` an der Wurzel plant, wenn die App nach vorn kommt, und nach jeder Änderung an dem, was eingeht. Änderungen innerhalb von 0,3 s fasst er zusammen, etwa am Stepper. Die Live-Aktivität zählt mit, weil sie unter Mitteilungen steht; der Kerahat-Schalter nicht.
- **Tage und Grenzen:** Der Plan beginnt beim Vortag, weil ein Ischa nach Mitternacht noch bevorstehen kann (Regel „Nachtmitte“). Tage ohne Zeiten fallen aus, etwa in der Polarnacht. Gesucht wird höchstens 64 Tage voraus. Fallen zwei Mitteilungen auf denselben Zeitpunkt, gilt die Tagesfolge, die Erinnerung zuerst.
- **Texte:** Uhrzeit wie auf der Gebetskarte (24 Stunden, mit Minutenkorrektur), Stadt wie auf der Zeiten-Seite, Minuten der Erinnerung als Zahl. Die Sprache ist die der App, auch bei der eigenen Wahl. Ändert sich die Sprache des Geräts, gilt sie mit dem nächsten Planen.
- **Gruppierung:** Die Mitteilungen tragen keine eigene Gruppe (`threadIdentifier`). iOS fasst sie wie bei jeder App zusammen.
- **Ohne Erlaubnis:** Bei „Nicht erlauben“ und solange iOS noch nicht gefragt hat, merkt die App nichts vor und löscht, was aussteht. Die Glocken bleiben einstellbar (Spec § 5). Kommt die Erlaubnis in den iOS-Einstellungen zurück, plant die App, sobald sie nach vorn kommt.
- **Hintergrund:** Die Hintergrundaktualisierung liest Einstellungen und Sprache aus der App Group. Sie nimmt den Ort, der gilt: den zuletzt bestimmten Standort oder die gewählte Stadt. Sie fragt nicht nach dem Standort und bestimmt ihn nicht neu. Danach bittet sie um den nächsten Lauf, frühestens in zwölf Stunden; auch beim Wechsel in den Hintergrund bittet die App darum.
- **Protokoll:** In DEBUG schreibt die App nach jedem Planen ins Protokoll des Systems, was iOS vormerkt: Kennung, Zeitpunkt, Titel, Text und ob mit Ton (`category == "notifications"`).

## Annahmen in Phase 7

Gemessen ist auf dem iPhone 18 Pro mit iOS 27.2, Zustände wie in `scripts/compare-settings`; `iphone/71` und `72` (gescrollt), die Abläufe und der Baum der Bedienungshilfen mit dem UI-Hilfsprojekt (`s28-settings.txt` bis `s35-appearance-language.txt`).

### Was mit den Referenzbildern übereinstimmt

- **Zustände:** `70` bis `72` alle Gruppen mit ihren Werten („Automatisch für Deutschland“ · MWL, „5 von 6“, „10 Min. vorher“, „30 Min. vorher“, „Kurzer Adhan“, „System“, „Deutsch“), Kopf- und Fußtexte, Tagline; `73` „Automatisch · MWL“ mit Häkchen und die elf Methoden mit ihren Winkeln („Fadschr 19,5° · Ischa 17,5°“, „… 90 Min. nach Maghrib“); `74` bis `80` die Wahl mit Häkchen und die Fußtexte; `76` die sechs Zeiten von heute (05:16 bis 18:17) mit „0 Min.“; `77` die Glocken des Prototyps (Sonnenaufgang aus, Ischa lautlos); `81` Schild, Überschrift, zwei Absätze; `86` „Stimme 1 · Makkah“, 0:00 und −0:27, die drei Stimmen, Fadschr-Variante aus; `01` bis `03` die drei Schritte mit Punkten und Knöpfen.
- **Abstände der Listen:** Zeilen 44,3 pt, mit Zusatz 63,3 pt, „Pro Gebet“ 56 pt, Kopf 7 pt über der Gruppe, Fuß 7 pt darunter, 32 pt bis zur nächsten Gruppe. Von Gruppe zu Gruppe mit Fußtext 82,7 pt (Referenz 82,5), ohne Fußtext 57,4 pt (57,5). Trennlinie bei „Pro Gebet“ ab dem Namen (52 pt).
- **Onboarding:** Knöpfe 50 pt hoch, der untere 46 pt über dem unteren Rand wie im CSS, 4 pt zwischen ihnen, Punkte 14 pt über dem ersten Knopf; Zeichen der App deckungsgleich mit der Referenz, Standort-Pfeil 32,6 statt 32 pt breit.
- **Farben:** Akzent, Tönung der Kreise, Sekundärschrift, Kartenflächen aus den Tokens wie in den Phasen davor.

| Baustein | Referenz (y in pt) | App (y in pt) |
|---|---|---|
| `70` Kopf „Standort“, erste Gruppe | 153, 178 bis 274,5 | 174,3, 199,7 bis 294 |
| `70` zweite Gruppe | 357 | 376,7 |
| `73` Suchfeld (38 bzw. 44 pt), „Empfohlen“, erste Gruppe | 109, 165, 190 | 116, 178, 203,3 |
| `74` bis `80` erste Gruppe | 109 | 126 |
| `86` Titel (Mitte), Play-Knopf (Mitte), Kopf „Stimme“ | 166, 390,8, 487,5 | 178,7, 404,7, 501,7 |
| `01` Zeichen, Titel; Knopf „Weiter“ | 255, 396,5; 749 bis 798,5 | 273,1, 415,1; 778 bis 828 |

Alles liegt tiefer als im Referenzbild, weil die Leisten des Systems anders sitzen: Der große Titel der Startseite steht 21,7 pt tiefer (sicherer Bereich 62 statt 58 pt, die Leiste mit großem Titel ist höher als im Prototyp), auf den Unterseiten ist die Leiste 54 statt 44 pt hoch (17 pt), das Sheet beginnt tiefer (12 bis 14 pt). Im Onboarding steht die Seite mittig im 30 pt höheren Bildschirm (18 bis 19 pt tiefer), die Knöpfe stehen am unteren Rand (29 pt tiefer).

### Was abweicht und bleibt

- **Leisten und Bedienelemente des Systems:** großer Titel, Zurück-Knopf (Glass-Kreis bei 16 | 62 pt), Suchfeld (44-pt-Kapsel), Schalter (63 × 28 statt 51 × 31 pt – die Zeile mit Schalter ist 50 statt 53,5 pt hoch, darunter liegt alles 3,5 pt höher), Schieberegler des Players (Glass-Griff statt 14-pt-Punkt), Schließen-Knopf des Sheets (Glass-Kreis), Chevron hinter `NavigationLink`, Tableiste. Wie in den Phasen davor bleiben sie, wie das System sie zeichnet.
- **Schrift und Breite:** Wie in den Phasen 2 bis 6 bricht Text anders um, weil die App 12 pt breiter ist und SF Pro schmaler setzt: `75` „Nachtanteil nach Dämmerungswinkel – empfohlen“ und „… nie über die Nachtmitte hinaus“ in einer statt zwei Zeilen, `81` die Überschrift in einer statt zwei Zeilen, `72` der Hinweis zur Berechnung in zwei statt drei Zeilen, `01` „Gebetszeiten. Ruhig und / genau.“ statt „Ruhig / und genau.“, `02` der Text in anderer Teilung. Silbentrennung (`hyphens: auto`, „Son-nenauf“) machte SwiftUI damals nicht; seit Phase 11 setzt die App in diesen Zeilen weiche Trennstriche, und iOS 27.2 trennt selbst (siehe „Annahmen in Phase 11“).
- **Höhe der Zeilen mit Zusatz:** 63,3 statt 61,5 bis 62,5 pt, weil jeder Text seine Höhe auf Gerätepixel rundet; die Karte des Players ist 2 pt höher (318,5 statt 316,5 pt).
- **Symbole:** SF Symbols statt der Zeichnungen: Häkchen wie im Stadt-Sheet, ↗ hinter „Quellcode“, `waveform`, `location.fill`, `checkmark.shield` (19 pt breit wie die Zeichnung), `play.fill`/`pause.fill`. Die Glocke im dritten Schritt (`bell.and.waves.left.and.right`) hat je zwei Wellen statt einer und ist 52 statt 41 pt breit, gleich hoch.
- **Version:** „0.1.0 (1)“ aus dem Bundle statt „1.0 (1)“ im Referenzbild.
- **Audio im Simulator:** Der Simulator hat auf diesem Mac kein Ausgabegerät („Could not find default device“). Die Aufnahmen lassen sich dort nicht abspielen; der Player bleibt dann stehen. Geprüft ist das Abspielen mit Stimme 3 und der Fadschr-Variante (stumm): Zeit, Scrubber, gespielte Balken in Akzent, Schwingen, Pause, Ende. Mit Ton ist es am Gerät zu prüfen.

### Annahmen in der Umsetzung

- **Stapel:** Die Einstellungen schieben sich in jedem Tab auf dessen Stapel; wo man steht – Tab, Seite, Stapel je Tab, offenes Adhan-Sheet –, liegt außerhalb der Seiten (`AppNavigation`). Die Stadt- und Adhan-Sheets hängen an der Wurzel und öffnen sich aus jedem Tab und aus dem Onboarding.
- **Sprache:** Ohne eigene Wahl gilt die Sprache, die iOS für die App wählt; Häkchen und Wert zeigen sie. Eine Wahl wirkt sofort: Die Seiten bauen sich neu auf, man bleibt auf der Seite „Sprache“. Datum, Zahlen und Ländernamen folgen ihr. Die Wahl liegt in der App Group, damit Widgets und Live-Aktivität sie in Phase 9 lesen können.
- **Erscheinungsbild:** gilt sofort für die ganze App samt Sheets (`preferredColorScheme`).
- **Standort-Schalter:** an → aktueller Standort, fragt beim ersten Mal; aus → die Stadt des Standorts bleibt als gewählte, ohne bekannte Stadt öffnet sich das Stadt-Sheet; verweigert → gesperrt, „iOS-Einstellungen öffnen“ öffnet die Seite der App in den iOS-Einstellungen. „Stadt“ öffnet das Stadt-Sheet.
- **Methode:** Die Suche filtert Name und Kurzname ohne Rücksicht auf Groß- und Kleinschreibung und Akzente („türk“ findet Diyanet); „Empfohlen“ verschwindet beim Suchen. Eine Wahl bleibt auf der Seite (wie im Prototyp); der Suchtext ist beim nächsten Öffnen leer. Mit `-debugFixtureTimes` gilt die Automatik der Fixture-Stadt.
- **Wirkung:** Methode, Asr, Regel und Minutenkorrektur rechnen den Zeitstrahl sofort neu – Bogen, Karten, Anleitung, Minutenkorrektur (die Zeiten unter den Namen sind die von heute mit Korrektur). Der Kerahat-Schalter wirkt sofort auf Bogen und Karten. „Pro Gebet“ ist dieselbe Wahl wie die Glocke der Gebetskarte.
- **Mitteilungen:** Erinnerung, Live-Aktivität, Klang und Stimme werden nur gespeichert (Phase 8 und 9). Der Fußtext „Mitteilungen sind … deaktiviert“ erscheint, wenn iOS sie nicht erlaubt; gelesen wird beim Öffnen der Einstellungen und wenn die App nach vorn kommt.
- **Onboarding:** nur beim ersten Start, durchlaufen oder übersprungen steht in der App Group (`settings.onboarded`). Die Seiten wechseln nur über die Knöpfe; die neue schiebt sich herein, bei „Bewegung reduzieren“ blendet sie über; der Fokus von VoiceOver springt auf den ersten Knopf. „Standort erlauben“, wenn schon geantwortet ist: erlaubt → Schritt 3, verweigert → Stadt-Sheet. „Abbrechen“ im Stadt-Sheet bleibt bei Schritt 2. Mitteilungen werden mit Hinweis und Ton erfragt, ohne Kennzeichen am App-Symbol.
- **Adhan:** Die gewählte Stimme ist gespeichert (für Phase 8), die Fadschr-Variante nur eine Vorschau. Wechsel von Stimme oder Variante und das Schließen halten an und springen an den Anfang; am Ende springt der Player auf 0:00. Ton auch bei stummgeschaltetem iPhone (`.playback`), andere Wiedergaben halten an; die Audio-Sitzung wird außerhalb des Haupt-Threads umgeschaltet. Die Balken schwingen nur beim Abspielen und nicht bei „Bewegung reduzieren“; rechts nach links wächst der gespielte Teil von rechts wie der Schieberegler.
- **Aufnahmen:** `App/Sounds/adhan-voice1.caf` (27,0 s) und `adhan-voice2.caf` (29,5 s), IMA4 in CAF, mono, 22,05 kHz – ein Format, das iOS auch für Mitteilungstöne annimmt (unter 30 s). Geschnitten mit `scripts/adhan-clip.swift`; dort stehen Quellen und Schnitte.
- **VoiceOver:** Zeilen mit Wert sind ein Element („Methode, Automatisch für Deutschland, MWL“), Zeilen mit Häkchen tragen „ausgewählt“, Schalter heißen wie ihre Zeile, die Glocken-Segmente „Ton“, „Lautlos“, „Aus“, die Stepper der Minutenkorrektur „Fadschr eine Minute früher“, der Schieberegler „Wiedergabeposition, 0:12 / 0:27“, die Punkte des Onboardings „1 / 3“. Geprüft ist nur der Baum der Bedienungshilfen.
- **Große Schrift:** Die Einstellungen sind Listen des Systems und wachsen bis AX5; Werte brechen in ihren 52 % um. Das Onboarding scrollt, wenn die Seite nicht passt; Punkte und Knöpfe bleiben unten, „Überspringen“ wächst mit.
- **Rechts nach links:** gespiegelt wie das System, auch die Glocken-Segmente (Ton am Zeilenende) und der gespielte Teil der Wellenform.
- **Quellcode:** Platzhalter `https://example.com/gebetszeiten` in `project.yml` (`SOURCE_CODE_URL`), vor dem ersten Archiv einzutragen.
- **Katalog:** `-debugCatalog settings`, `onboarding` und `adhan` zeigen die Bausteine in Referenzbreite; die Zeilen dort in `InsetGroup`, weil es ohne Liste keine Liste des Systems gibt.

## Annahmen in Phase 6

Gemessen ist auf dem iPhone 18 Pro mit iOS 27.2, Zustände wie in `scripts/compare-verses` und `scripts/compare-qada`; `iphone/61` und die Aktionen mit dem UI-Hilfsprojekt (`s23-verses-qada.txt` bis `s27-qada-witr.txt`).

### Was mit den Referenzbildern übereinstimmt

- **Zustände:** `iphone/50` „VERS DES TAGES · 10. NOV.“ mit Al-Baqara 2:45, darunter sechs Einträge von „Heute · 10. Nov.“ bis „Donnerstag · 5. Nov.“, der heutige getönt; `51` dasselbe dunkel. `60` „4,9 %“, „133 von 2.725 nachgeholt“ · „Noch 2.592 offen“, Plan 5 pro Tag, „Voraussichtlich fertig: April 2028“, Fadschr 501 bis Ischa 526. `61` Rechner mit 1 Jahr, 6 Monaten, 0 Tagen („−“ gesperrt), Witr aus, „545 Tage · 2.725 Gebete“, „Als offen übernehmen“ mit Häkchen, beide Fußtexte.
- **Farben:** Karten, Kapsel-Knöpfe, Balken, Akzent und die Tönung des gewählten Eintrags (`#E2EEEC` hell, `#223231` dunkel) bis auf 1 von 255.
- **Lage und Größe:** Wie in den Phasen davor sitzt alles 4 pt tiefer (sicherer Bereich ab 62 statt 58 pt); Karten, Einträge und Gruppen sind 12 pt breiter.

| Baustein | Referenz (y in pt) | App (y in pt) |
|---|---|---|
| Titel „Verse“, „Nachholen“ (Kasten) | 120 bis 160,8 | 124,1 bis 164,8 |
| Karte mit dem Vers (250 pt) | 175 bis 425 | 179 bis 429,3 |
| Teilen und Kopieren (44 pt hoch, 98 und 119 pt breit) | 361 bis 405 | 365,3 bis 409,3, 98,3 und 119,7 pt breit |
| erster und zweiter Eintrag der Liste (86 und 107 pt) | 530 bis 616, 624 bis 731 | 534 bis 620,3, 628,3 bis 735 |
| Zusammenfassung (173 pt) | 229 bis 402 | 233 bis 406,7 |
| Balken (8 pt, nachgeholter Teil 16 pt breit) | 350 bis 358 | 353,7 bis 361,7 |
| Plan (Gruppe, 54 pt) | 437 bis 491 | 441,7 bis 495,7 |
| erste Zeile unter „Nach Gebet“ (52 pt) | 583 bis 635 | 588 bis 640 |
| `61`, ganz unten: Ischa, Rechner (225 pt), „Als offen übernehmen“ (44 pt) | 168, 269 bis 494, 551 bis 595 | 200, 301 bis 526,3, 583,3 bis 627,7 |

In `61` liegt alles 32 pt tiefer: Beide Seiten stehen ganz unten, und der Bildschirm des Simulators ist 30 pt höher.

### Was abweicht und bleibt

- **Schrift:** wie in den Phasen 2 bis 5. Die Prozentzahl steht in SF Pro Rounded: „4,9 %“ ist 144 statt 150 pt breit und 1,8 pt niedriger; das geschützte Leerzeichen vor dem Prozentzeichen ist in SF Pro Rounded schmaler.
- **Arabisch:** in SF Arabic, wie die Formeln der Anleitung (Phase 5). Das Referenzbild ist mit einer Ersatzschrift gesetzt; der Vers ist dort anders geformt.
- **Laufweite kleiner Texte:** die des Systems statt der geerbten −0,41 px, wie in Phase 5. Datum, Übersetzung und Quelle der Einträge sind deshalb etwas breiter.
- **Breite:** Die Fußzeile unter „Als offen übernehmen“ bricht nach „ein“ statt nach „Tage,“ um, die Fußnote am Ende nach „Zweifel“ statt nach „im“.
- **Witr-Schalter:** der Schalter des Systems, in iOS 27.2 63 × 28 pt statt 51 × 31 pt, ausgeschaltet heller. Er schaltet beim Tippen auf den Schalter, nicht auf den Titel – wie in den Listen des Systems; VoiceOver schaltet über das ganze Element.
- **Trennlinien:** in der Farbe des Systems und eine Haarlinie (1 Pixel), heller als im Prototyp – wie der Strich im Stepper (Phase 2).
- **Höhe der Zusammenfassung:** 173,7 statt 173 pt, weil jeder Text seine Höhe auf Gerätepixel rundet. Was darunter liegt, sitzt 0,7 bis 1 pt tiefer als im Referenzbild.
- **Symbole:** SF Symbols wie auf der Zeiten-Seite (Fadschr `sun.horizon` …); Witr trägt das Symbol von Ischa. Teilen `square.and.arrow.up`, Kopieren `square.on.square` – zwei überlappende Quadrate wie die Zeichnung des Prototyps; das Teilen-Menü des Systems nimmt für Kopieren `doc.on.doc` –, Übernehmen `checkmark`.
- **Oben unter der Leiste** (`61`): der Randeffekt des Systems statt des Verlaufs im Prototyp, wie in Phase 3.

### Annahmen in der Umsetzung

- **Vers des Tages:** Die sechs Verse laufen im Kreis (Spec § 4). Am 10.11.2026 steht der erste Vers des Prototyps, an den Tagen davor die folgenden – so zeigen `iphone/50` und die App auch ohne Mock-Zeiten dieselbe Folge; vom 11.11.2026 an kommen die Verse vom Ende der Liste her. Der Tag wechselt um Mitternacht am Ort der Zeiten-Seite, ohne Ort in der Zeitzone des Geräts. „Letzte Tage“ sind heute und die fünf Tage davor.
- **Antippen:** Ein Eintrag zeigt seinen Vers oben, und die Seite springt nach oben, ohne Bewegung wie im Prototyp. Die Wahl bleibt beim Tabwechsel und über Mitternacht stehen – der Tag heißt dann z. B. „Gestern“ –, bis sie aus der Liste fällt oder die App neu startet. Der heutige Eintrag hebt sie auf.
- **Teilen und Kopieren:** derselbe Text in drei Zeilen, Arabisch, Übersetzung und Quelle (Spec § 4). Kopieren zeigt den Toast „Kopiert“ mit dem Symbol des Knopfs. `shareToast` bleibt ungenutzt; der Text beschreibt nur den Prototyp.
- **Speichern:** jede Änderung sofort, als JSON-Eintrag `qada.ledger`. Beim Lesen gelten die Grenzen der Stepper; ein beschädigter Eintrag ergibt einen leeren Stand.
- **Leerer Zustand:** solange kein Gebet, das zählt, nachzuholen ist (`QadaLedger.hasEntries`) – auch wenn im Rechner schon ein Zeitraum steht. „Nach Gebet“ liegt dann 24 pt unter der Einleitung (`.section-h`), sonst 32 pt unter dem Plan.
- **„Als offen übernehmen“:** ohne Rückfrage, wie im Prototyp; es ersetzt auch schon Nachgeholtes, wie der Fußtext sagt. Der Toast nennt die Zahl, z. B. „3.270 Gebete als offen übernommen“ mit Witr.
- **Tag für den Plan:** wie beim Vers, Mitternacht am Ort.
- **Einstellungskreis:** Verse und Nachholen haben je einen eigenen Stapel; der Kreis öffnet die noch leeren Einstellungen. Ein Tabwechsel lässt sie offen (Systemverhalten); im Prototyp schließt er sie.
- **VoiceOver:** Prozent und „nachgeholt“ sind ein Element, der Balken ein Fortschritt mit dem Namen „133 von 2.725 nachgeholt“; die Zeilen heißen „Fadschr, 501“, jede Taste der Stepper hat ihren Text („Ein Fadschr nachgeholt“). Die Karte heißt „Vers des Tages“ oder wie ihr Tag, der Vers ist als Arabisch markiert, der gewählte Eintrag trägt „ausgewählt“. Geprüft ist nur der Baum der Bedienungshilfen.
- **Große Schrift:** Die Prozentzahl wächst höchstens auf das 1,2-Fache, der Vers ohne Grenze, wie im CSS. Passen „133 von …“ und „Noch … offen“ nicht nebeneinander, stehen sie untereinander. Bei AX5 scrollt die Seite; abgeschnitten wird nichts.
- **Rechts nach links:** gespiegelt; der Balken füllt sich von rechts, der Vers bleibt rechtsbündig.
- **Katalog:** `-debugCatalog verses` und `qada` zeigen die Seiten ohne Leiste in Referenzbreite und voller Höhe, am Tag der Debug-Uhr; `all` zeigt dazu das Nachholen leer, mit Witr und mit allem nachgeholt.

## Annahmen in Phase 5

Gemessen ist auf dem iPhone 18 Pro mit iOS 27.2, Zustände wie in `scripts/compare-guide`; `iphone/41` und `42` mit dem UI-Hilfsprojekt (`s20-guide.txt`, `s21-guide-steps.txt`).

### Was mit den Referenzbildern übereinstimmt

- **Zustände:** `iphone/40` Asr mit „Jetzt“ und 14:00–16:27, Punkt unter Asr; `41` der Ablauf mit Figuren, Formeln und Umschrift; `42` Maghrib von Hand: kein Status, 16:27–18:17, „1.–2. laut“, „2 danach“, Kreise 1 und 2 gefüllt, Knopf „Zum aktuellen Gebet“ mit dem Symbol von Asr, der Punkt bleibt bei Asr.
- **Haltungsfiguren:** deckungsgleich mit der Referenz, der Unterschied der Kacheln ist im Mittel 1,1 bis 1,3 von 255 (nur Kantenglättung). Tests prüfen die Geometrie gegen die Pfade von `POSE`.
- **Lage und Größe:** Der sichere Bereich beginnt bei 62 statt 58 pt, alles sitzt deshalb 4 pt tiefer; Karten und Auswahl sind 12 pt breiter.

| Baustein | Referenz (y in pt) | App (y in pt) |
|---|---|---|
| Auswahl, Spur (34 pt) | 123 bis 157 | 126 bis 160 |
| Punkt unter Asr, Mitte | 150 | 153 |
| Kopfkarte `40` (303 pt) | 171 bis 474 | 174 bis 477,7 |
| Fakten-Kacheln | 277 bis 353 | 280,3 bis 357 |
| Rakʿa-Kreise (34 pt) | 371 bis 405 | 375 bis 409 |
| „Vorher“, Grundlinie | 517 | 521 |
| erste Karte unter „Vorher“ (95 pt) | 533 bis 628 | 536,7 bis 632 |
| Kopfkarte `42` (347 pt) | 171 bis 518 | 174 bis 522,3 |
| Knopf „Zum aktuellen Gebet“ (44 pt) | 454 bis 498, 202 pt breit | 458,3 bis 502,3, 204,7 pt breit |
| Ablauf `41`, Karten 1 bis 3 | 129, 310, 413 | 133, 315, 418 |

Die Auswahl liegt nur 3 pt tiefer: Das Referenzbild setzt sie 1 pt unter die Stelle, die das CSS ergibt (58 + 52 + 8 + 4 = 122 pt); die App folgt dem CSS. Die Kopfkarte ist 0,7 bis 1,3 pt höher als im Referenzbild; mit den Maßen von SF Pro gerechnet ergibt das CSS 303,1 und 347,8 pt, auf 0,5 pt das, was die App zeigt.

### Was abweicht und bleibt

- **Schrift:** wie in den Phasen 2 bis 4. Die Titel in den Karten stehen 1 bis 1,7 pt tiefer als im Referenzbild – dort, wo das CSS sie mit den Maßen von SF Pro hinsetzt.
- **Laufweite kleiner Texte:** Der Prototyp gibt jedem Text ohne eigene Angabe `letter-spacing: -.41px` mit (`.screen`), die Laufweite des iOS-Fließtexts bei 17 pt. Die App lässt jeder Größe die Laufweite des Systems (Spec § 2: Textstile des Systems), wie in den Phasen 2 bis 4; ausdrückliche Angaben gelten (`.card-eyebrow` .4px, `.step h3` −.3px). Kleine Texte sind deshalb breiter als im Referenzbild: „Sitzen“ um 2,7 pt, „Sitzen · Salām“ um 8,3 pt, „Ab der 3. Rakʿa nur al-Fātiha.“ um 10 pt. Auf dem iPhone 18 Pro passt die Rakʿa-Folge von Asr in eine Reihe (0,3 pt Luft); auf 390 pt breiten Geräten rutscht „Sitzen · Salām“ in eine zweite – mit SF Pro täte der Prototyp das auch.
- **Arabisch:** in SF Arabic, der Schrift des Systems und ersten Wahl im CSS. Das Referenzbild ist mit einer Ersatzschrift gesetzt: „اللّٰهُ أَكْبَرُ“ ist dort 68 × 28,5 pt groß, in der App 62,3 × 24,3 pt. Eine Zeile Arabisch ist in SF Arabic 0,24 pt höher als in SF Pro; die Formelkarten sind dadurch 0,6 pt höher.
- **Symbole:** SF Symbols statt der Zeichnungen (entschieden), jedes in der Größe seiner Zeichnung: Tropfen 11,7 × 17 pt (Referenz 12 × 17), Funken 12,7 × 15,3 (15 × 15,5), Sonne in der Kopfkarte 15,7 × 15,7 (16 × 16), Symbol im Knopf 12,7 × 12,7 (12 × 12).
- **Breite:** Die Karten sind 370 statt 358 pt breit; ihre Texte brechen deshalb teils anders um (`41`: „Rücken gerade, Hände auf den Knien.“). Im Katalog in Referenzbreite brechen sie um wie im Referenzbild.
- **Oben unter der Leiste** (`41`): der Randeffekt des Systems statt des Verlaufs im Prototyp, wie in Phase 3.

### Annahmen in der Umsetzung

- **Auswahl:** Das Tippziel ist 44 pt hoch; es ragt oben und unten 5 pt über die 34 pt hohe Spur, das Layout zählt nur die Spur. Titel 13 pt medium, mit Dynamic Type höchstens 1,2-fach (`.seg-wide`), bei Platzmangel bis auf 70 % kleiner statt abgeschnitten. Titel und Punkt teilen sich die 30 pt wie gestreckte Rasterzeilen (`display: grid` im Prototyp); so liegt der Punkt wie im Referenzbild 27 pt unter der Oberkante der Spur. Der Daumen blendet beim Antippen über; wechselt die Auswahl von selbst – Zeiten kommen, Gebetswechsel –, springt er.
- **Automatik:** Die Seite braucht keinen Sekundentakt. Sie gleicht ab, wenn die App nach vorn kommt, wenn sich der Zeitstrahl ändert und 0,5 s nach jedem Ereignis. Schon das erste Bild zeigt das richtige Gebet. Deckt der Zeitstrahl „jetzt“ nicht mehr ab (nach Mitternacht), baut die Zeiten-Seite einen neuen.
- **Wahl verfällt:** wenn das automatische Gebet wechselt, auch beim Sonnenaufgang zu Dhuhr, und wenn man die Seite verlässt – Chip, Wischen, „Qibla öffnen“. Ein anderer Tab unten und die Einstellungen lassen sie stehen, wie im Prototyp (`goPane()` und `section`). Über einen Neustart bleibt sie nicht.
- **Zeitfenster:** Ischa endet mit Fadschr von morgen (entschieden am 10.11.2026), vor Fadschr gilt das Fenster des Ischa von gestern. Uhrzeiten in der Zeitzone des Ortes, Ziffern gleich breit (`.tabnum`).
- **Ohne Zeiten** (kein Ort, oder die Sonne geht nicht auf oder unter): Fadschr, ohne Punkt, ohne Knopf und ohne die Zeile mit Status und Zeitfenster; wählen geht.
- **VoiceOver:** Segmente mit „ausgewählt“, beim Punkt „Jetzt“ oder „Als Nächstes“; nach „Zum aktuellen Gebet“ springt der Fokus auf dessen Segment (`focusNext`). Die Rakʿa-Folge ist ein Bild mit dem Text aus `rakSeq`, wie im Prototyp; die Titel der Schritte sind Überschriften („1 Takbīr“). Die Formeln tragen die Sprache „ar“. Geprüft ist nur der Baum der Bedienungshilfen, nicht VoiceOver von Hand.
- **Große Schrift:** Texte wachsen, die Rakʿa-Folge bricht um. Die Kacheln bleiben drei nebeneinander und trennen Wörter, wie das CSS-Raster; Kreise der Rakʿa-Folge (34 pt), Haltungsfiguren (58 pt) und Symbolkreise bleiben fest. Passen Status und Zeitfenster nicht nebeneinander, steht das Zeitfenster darunter, statt mitten in der Uhrzeit umzubrechen. Bei AX5 waren die Kacheln sehr schmal; seit Phase 11 stehen sie ab den AX-Größen untereinander.
- **Rechts nach links:** gespiegelte Anordnung, auch die Rakʿa-Folge. Haltungsfiguren und das Arabische werden nicht gespiegelt; die Umschrift folgt der Leserichtung.
- **Gestrichelte Karte:** Strich und Lücke je 4,5 pt, das Dreifache der Linie, wie Browser `dashed` zeichnen. Kein Referenzbild zeigt die Karte; verglichen ist sie mit dem Prototyp im Browser.
- **Katalog:** `-debugCatalog guide` zeigt Auswahl, Kopfkarte und „Vorher“ im Zustand der Debug-Argumente, `steps` den Ablauf, beide in Referenzbreite und in voller Höhe; was nicht auf den Bildschirm passt, läuft unten hinaus.

## Annahmen in Phase 4

Gemessen ist auf dem iPhone 18 Pro mit iOS 27.2, Zustände wie in `scripts/compare-qibla`. Der Simulator hat keinen Kompass: Alles hier ist mit festem Kurs geprüft (`-debugQiblaHeading`).

### Was mit den Referenzbildern übereinstimmt

- **Kompass (`iphone/30` bis `32`):** Skala, Striche, Zahlen, Himmelsrichtungen, Nadel, Kaaba-Marke, Peilmarke und Mittelpunkt liegen auf den Pixeln der Referenz; der Unterschied der Ausschnitte ist im Mittel 1,1 bis 1,6 von 255. Die Geometrie rechnet dieselben Zahlen wie `dialSVG()` (Tests in `CompassLayoutTests`). Wie auf der Zeiten-Seite sitzt alles 4 pt tiefer und 6 pt weiter rechts, weil der sichere Bereich bei 62 statt 58 pt beginnt und der Bildschirm 12 pt breiter ist.
- **Zustände:** „Nach rechts drehen 39°“ bei Kurs 98° (`30`), Haken und „Du blickst Richtung Qibla“ in Akzent, Peilmarke in Akzent (`31`), in Mekka keine Nadel, keine Kaaba-Marke, leere Statuszeile und die Meldung (`32`).
- **Farben:** Akzent, Striche (`label-3` und `label-2`), Zahlen, Status in Akzent und Kartenfläche bis auf 1 von 255 je Kanal.
- **Kalibrierungskarte:** 86,3 pt hoch (Prototyp 86,6), Symbol 24 × 11 pt wie die Zeichnung; im Katalog in Referenzbreite mit demselben Zeilenumbruch.

**Lage der Zeilen:** Die Grundlinien liegen höchstens 1,7 pt neben denen des Referenzbilds. Das kommt von der Schrift der Referenzbilder: Mit den Maßen von SF Pro gerechnet setzt das CSS des Prototyps jede Zeile auf 0,5 pt dorthin, wo die App sie zeigt.

| Zeile (Grundlinie) | Referenz (y in pt) | App, 4 pt nach oben gerechnet | CSS des Prototyps mit den Maßen von SF Pro |
|---|---|---|---|
| „QIBLA · BERLIN“ | 140,0 | 139,0 | 139,1 |
| Kursanzeige „137°“ | 202,0 | 201,7 | 201,4 |
| Statuszeile | 568,0 | 569,0 | 568,5 |
| Info-Zeile | 597,0 | 597,0 | 596,6 |
| Karte, Titel | 655,0 | 655,0 | 654,7 |
| Karte, Text, erste Zeile | 674,0 | 675,7 | 675,3 |
| Karte, Text, zweite Zeile | 692,0 | 693,3 | 693,2 |

### Was abweicht und bleibt

- **Schrift:** wie in Phase 2. Die Ziffern der Kursanzeige sind in SF Pro schmaler und niedriger: „137°“ ist 93 statt 101 pt breit, die Ziffern 41 statt 42 pt hoch. Kursanzeige und Statuszeile stehen trotzdem mittig an derselben Stelle.
- **Haken vor „Du blickst Richtung Qibla“:** SF Symbol `checkmark`, 11 × 10,7 pt statt der flacheren Zeichnung des Prototyps (12 × 8,5 pt) – so groß wie das Häkchen im Stadt-Sheet.
- **„N“:** das Rot des Systems, in iOS 27.2 `#FF383C` statt `#FF3B30` im Prototyp.
- **Kalibrierungskarte:** 370 statt 358 pt breit, wie alle Karten; ihr Text bricht deshalb nach „die“ statt nach „bis“ um. Sie erscheint nur bei ungenauem Kompass – die Referenzbilder zeigen sie immer.
- **Statusleiste:** `iphone/32` zeigt 15:42; `make statusbar TIME=15:42`.
- **Obere Leiste:** wie in Phase 3 beschrieben (Glass, Schrift).

### Annahmen in der Umsetzung

- **Ort:** `PlaceModel` sagt, welcher Ort gilt; Zeiten- und Qibla-Seite teilen es sich. Der Tab bestimmt den Ort beim Erscheinen und wenn die App nach vorn kommt, und das Stadt-Sheet hängt am Tab. So öffnet die Qibla-Seite es über „Stadt wählen“, und es öffnet sich wie bisher von selbst, wenn der Standort verweigert und keine Stadt gewählt ist.
- **Kurs:** `CoreLocationHeadingSource` mit 1° Auflösung für das aufrecht gehaltene Gerät. Für geografisch Nord läuft mit Standortfreigabe die Ortung mit, grob (3 km) und nur, solange die Qibla-Seite zu sehen ist; liefert Core Location keinen Wert für geografisch Nord, gilt magnetisch Nord. Die Quelle fragt nie selbst nach der Freigabe. Die Kalibrierungsanzeige des Systems bleibt aus, weil die Seite ihre eigene Karte zeigt.
- **Sichtbar:** Der Kompass läuft nur, solange die Seite gewählt ist, die App vorn ist und weder die Einstellungen noch ein anderer Tab davorliegen (`qiblaVisible()` im Prototyp). Danach bleibt der letzte Kurs stehen.
- **Statuszeile:** ausgerichtet bis einschließlich 3°; die Gradzahl ist gerundet, knapp außerhalb steht deshalb wie im Prototyp noch „3°“; genau entgegengesetzt heißt es „Nach links drehen 180°“. Ein ungültiger Kurs (Genauigkeit negativ) dreht die Skala weiter, meldet aber keine Ausrichtung und zeigt die Kalibrierungskarte.
- **Ausrichten:** Haptik `.success`, ein Ring in Akzent läuft in 0,8 Sekunden 26 pt nach außen (bei „Bewegung reduzieren“ nicht), VoiceOver sagt „Du blickst Richtung Qibla“ an – jeweils nur, wenn die Seite zu sehen ist.
- **VoiceOver:** Der Kompass ist ausgeblendet; was er zeigt, sagen Kursanzeige („137° SO“, ein Element), Statuszeile und Info-Zeile. Die Titelzeile ist eine Überschrift. `dialAria` bleibt ungenutzt, weil der Text die Pfeiltasten der Simulation beschreibt.
- **Kursanzeige:** Ziffern in natürlicher Breite – `.q-readout` verlangt gleich breite Ziffern, aber `.q-deg` setzt die Schrift neu und nimmt das zurück. Sie wächst mit Dynamic Type höchstens auf das 1,2-Fache, die Himmelsrichtung daneben ohne Grenze, wie im Prototyp. Der Kompass bleibt 280 pt groß.
- **RTL:** Skala, Zahlen und Nadel werden nicht gespiegelt. Kursanzeige, Statuszeile und Kalibrierungskarte folgen der Leserichtung – im Prototyp tun sie das als Flex-Zeilen auch.
- **Ohne Kompass:** Bis feststeht, ob das Gerät einen hat, steht die Peilmarke da und der Platz der Kursanzeige bleibt frei; ohne Kompass entfallen beide, und der Kompass rückt nach oben.
- **Entfernung:** mit der Zifferngruppierung der Sprache, wie `num()` im Prototyp: „4.130“, englisch „4,130“, spanisch „4130“.

## Annahmen in Phase 3

Gemessen ist auf dem iPhone 18 Pro mit iOS 27.2, Zustände wie in `scripts/compare-today`. Lage und Größe stammen aus dem Baum der Bedienungshilfen der laufenden App.

### Was mit den Referenzbildern übereinstimmt

- **Zeiten-Seite, `iphone/10` bis `16`, `20` bis `22`:** Leiste, Kopf, Bogen und Karten liegen an der Stelle der Referenz. Der sichere Bereich beginnt im Simulator bei 62 statt 58 pt, alles sitzt deshalb 4 pt tiefer; mittige Bausteine sitzen 6 pt weiter rechts, weil der Bildschirm 12 pt breiter ist.

| Baustein | Referenz (y in pt) | App (y in pt) |
|---|---|---|
| obere Leiste | 58 bis 110 | 62 bis 114 |
| Stadt-Button | 128 bis 172 | 132 bis 176 |
| Datum, zwei Zeilen | 172 bis 213,4 | 176 bis 217,4 |
| Bogen | ab 223,4 | ab 227,4 |
| Gebetskarten, je 52 pt mit 8 pt Abstand | ab 411,4 | ab 415,3 |

- **Standort aus, offline (`iphone/17`):** Die Hinweis-Pille ist 26,3 pt hoch und sitzt 10 pt unter dem Datum, das Banner ist 52 pt hoch und sitzt 14 pt darunter, der Bogen 10 pt unter dem Banner. Kein Standortsymbol, keine Marke „manuell“.
- **Hohe Breiten (`iphone/18`):** Info-Marken an Fadschr und Ischa; die Hinweiskarte beginnt 12 pt unter den Karten und ist mit drei Zeilen Text 101 pt hoch. „Regel ändern“ führt nach Einstellungen › Hohe Breitengrade.
- **Zustände:** nichts hervorgehoben vor Fadschr (`12`), kein laufendes Gebet nach Sonnenaufgang (`13`), „Kerahat bis …“ in Gold (`14`, `15`), „Fadschr (morgen) in“ nach Ischa (`16`), gespiegelte Anordnung (`20`), türkische Texte und Daten (`21`), Ring bei eng liegenden Markern (`22`).
- **Stadt-Sheet (`iphone/85`):** Zeile „Aktueller Standort“ 44,3 pt, Städte mit Land 63,3 pt, 32 pt zwischen den Gruppen, 18 pt zwischen Suchfeld und erster Gruppe; Symbol und Häkchen so groß wie die Zeichnungen des Prototyps.
- **Toast:** 36 pt hoch, Unterkante 100 pt über der Unterkante des Bildschirms.

### Was abweicht und bleibt

- **Schrift, Symbole, Glass, Tableiste:** wie in Phase 2 beschrieben. Auf der Zeiten-Seite heißt das: Der Name der Stadt sitzt rund 1 pt tiefer als im Referenzbild und ist rund 5 pt schmaler; der Chip „Zeiten“ ist 1,3 pt breiter, die Kreise daneben sitzen entsprechend weiter rechts.
- **Breite:** Karten, Banner und Hinweiskarte füllen die Breite des Bildschirms abzüglich 16 pt Rand und sind im Simulator deshalb 370 statt 358 pt breit. Der Bogen bleibt 358 pt breit und steht mittig.
- **Große Schrift (`iphone/19`):** Der Text der Chips wächst bis AX1, wie die Spec es verlangt (bei „xxxLarge“ 23 pt); der Prototyp begrenzt ihn auf das 1,15-Fache (19,5 pt). Der gewählte Chip ist deshalb breiter. Stadt und Datum folgen den Größen des Systems (28 und 21 pt statt 29,7 und 20,25 pt); Bogen und Karten liegen dadurch 2 pt tiefer als im Referenzbild. Die Kerahat-Zeile bricht nur in der Karte des laufenden Gebets um, im Referenzbild in allen dreien – die Karten sind breiter und die Schrift schmaler.
- **Stadt-Sheet:** Das Sheet, seine Leiste, das Suchfeld und die Liste sind die des Systems. „Abbrechen“ ist eine Glass-Kapsel statt reinem Text; das Suchfeld ist eine 44 pt hohe Kapsel statt eines 38 pt hohen Rechtecks, die Gruppen liegen deshalb 6 pt tiefer; die Trennlinien sind auf beiden Seiten eingerückt statt bis zum rechten Rand zu laufen. Beim Suchen ersetzt das System Titel und „Abbrechen“ durch das Suchfeld mit einem Schließen-Knopf. Die gesperrte Zeile „Aktueller Standort“ blasst als Ganzes ab; im Prototyp bleibt ihr Symbol in Akzent.
- **Countdown:** Die Uhr läuft ab dem Start weiter. Eine Aufnahme entsteht ein bis zwei Sekunden danach und zeigt deshalb z. B. 2:01:57 statt 2:01:59.
- **Statusleiste:** `make statusbar` setzt 14:25. Die Referenzbilder zeigen die Uhrzeit ihres Zustands; dafür `make statusbar TIME=23:47`.

### Annahmen in der Umsetzung

- **Standortabfrage:** Bis es das Onboarding gibt (Phase 7), fragt die Zeiten-Seite beim ersten Start selbst („Beim Verwenden der App“). Mit Phase 7 wandert die Abfrage hinter den Vorab-Bildschirm. Wird abgelehnt und ist noch keine Stadt gewählt, öffnet sich das Stadt-Sheet – wie im Ablauf des Prototyps nach „Nicht erlauben“.
- **Begründung im System-Dialog:** `NSLocationWhenInUseUsageDescription` ist der Text `alLocBody` aus `T`, in vier Sprachen (`App/InfoPlist.xcstrings`). Der Dialog erscheint in der Sprache des Systems, nicht in der der App.
- **Automatik und Verweigern:** Ob der aktuelle Standort gilt, ist `S.autoLocation && !S.locDenied` wie im Prototyp. Das Verweigern schaltet die Automatik nicht ab: Wird der Standort in den iOS-Einstellungen wieder erlaubt, gilt er wieder. Die zuletzt gewählte Stadt bleibt gemerkt und gilt, solange der Standort verweigert ist.
- **Noch kein Ort:** Die Stadtzeile zeigt „Aktueller Standort“ (`currentLocation`), solange der Name fehlt, und „Stadt wählen“ (`citySheetTitle`), wenn es weder Freigabe noch Stadt gibt. Bogen und Karten erscheinen, sobald ein Ort da ist. Neue Texte braucht das nicht.
- **Geocoding:** über MapKit (`MKReverseGeocodingRequest`), weil `CLGeocoder` seit iOS 26 als veraltet markiert ist. An Apple gehen dafür nur die Koordinaten. Der Stadtname kommt in der Sprache der App. Gerechnet wird für den Standort des Geräts, nicht für die Mitte der gefundenen Stadt; gefragt wird mit einer Genauigkeit von drei Kilometern.
- **Ohne Netz:** Der zuletzt bestimmte Ort gilt weiter, wenn der neue Standort höchstens 25 km entfernt liegt (`Place.sameAreaKm`). Sonst rechnet die App mit dem Standort ohne Namen, in der Zeitzone des Geräts und – weil das Land fehlt – mit MWL, und zeigt „Aktueller Standort“. Kommt das Netz zurück, holt sie den Namen nach. Ob es ein Netz gibt, sagt `NWPathMonitor`; das schickt selbst nichts.
- **Ortssuche:** `MKLocalSearchCompleter` mit Städten und Verwaltungsgebieten (siehe oben, Punkt 4). Treffer in rund 1000 km Umkreis des Ortes, für den die Seite Zeiten zeigt, stehen zuerst. Der Name einer gewählten Stadt ist der aus der Adresse des Treffers, in der Sprache der App; ohne Zeitzone gilt ein Treffer als nicht bestimmbar. Ein Vorschlag, der schon als gespeicherte Stadt dasteht, erscheint nicht doppelt. Der Suchtext filtert die gespeicherten Städte nach Name und Land, ohne auf Schreibweise und Akzente zu achten.
- **Gespeicherte Städte:** in der Reihenfolge, in der sie gewählt wurden; dieselbe Stadt (Name und Land) steht nur einmal da. Löschen mit der Wischgeste des Systems; ihr Text „Löschen“ kommt vom System. Wird die gemerkte Stadt gelöscht, während der aktuelle Standort gilt, ist auch die Erinnerung an sie weg.
- **Hohe Breiten:** Hinweis und Info-Marken erscheinen an den Tagen, an denen die Regel Fadschr oder Ischa tatsächlich bestimmt (`PrayerTimesSource.usesHighLatitudeRule`). Adhan Swift sagt das nicht selbst; die App vergleicht dazu mit der weitesten Regel „Nachtmitte“. Für Berlin im Jahr 2027 (Diyanet): mit „Winkelbasiert“ vom 4. Mai bis 9. August, mit „Ein Siebtel der Nacht“ vom 28. Februar bis 12. Oktober, mit „Nachtmitte“ vom 23. Mai bis 21. Juli. Nur die letzte Spanne sind die Nächte, in denen es wirklich nicht ganz dunkel wird; davor und danach legen die beiden anderen Regeln Fadschr schon später und Ischa früher, als der Winkel es ergäbe. Der Text des Hinweises („wird es nachts nicht ganz dunkel“) trifft an diesen Tagen nicht wörtlich zu. Moonsighting übergeht die Regel, dort erscheint der Hinweis nie. Mit `-debugHighLatitude` und Mock-Zeiten gilt der Schalter des Prototyps.
- **Countdown und Bogen:** Eine `TimelineView` im Sekundentakt holt die Tagesphase aus dem Zeitstrahl; der Takt schlägt, wenn die App-Uhr auf eine neue Sekunde springt (`AppClock.nextWholeSecondOnDevice`), auch mit der verschobenen Debug-Uhr. Die Karten bauen sich nur neu auf, wenn sich der Schlüssel der Phase ändert (Spec § 4). Für VoiceOver ist der Countdown ein Element in Worten („Maghrib in 2 Std. 2 Min.“).
- **Datum:** der Kalendertag am Ort, nicht der des Geräts – 23:30 in Berlin ist in Jakarta schon der nächste Tag. Ohne Ort gilt die Zeitzone des Geräts. Sprache und Region kommen aus `L10n.locale`.
- **Pager:** eine waagerechte `ScrollView` mit Paging. Die obere Leiste hängt mit `safeAreaBar` darüber; der Inhalt jeder Seite scrollt unter ihr durch, mit dem Randeffekt des Systems. Chips wechseln die Seite mit Bewegung, bei „Bewegung reduzieren“ ohne. Die Auswahl bleibt beim Wechsel der Tabs und beim Öffnen der Einstellungen erhalten, nicht über einen Neustart.
- **Einstellungen als Ziel:** Der Einstellungskreis und „Regel ändern“ führen auf leere Seiten mit Titel und Zurück-Knopf (`SettingsRoute`); die Bildschirme folgen in Phase 7. Die Leiste gibt es bisher nur im Tab „Gebete“; Verse und Nachholen bekommen ihren Einstellungskreis in Phase 6.
- **Speicher:** `SettingsStore` schreibt in die UserDefaults der App Group (`AppGroupIdentifier` in der Info.plist, aus `APP_GROUP_ID`), damit Widgets und Live-Aktivität sie ab Phase 9 lesen können. Gespeichert sind Glocke je Ereignis, Automatik, gewählte Stadt, gespeicherte Städte, zuletzt bestimmter Ort, Rechen-Einstellungen und Kerahat-Schalter; die letzten beiden lassen sich erst in Phase 7 ändern.
- **Abgleich:** Mit `-debugFixtureTimes` startet die App mit den Startwerten von `S` – Glocken wie im Prototyp, die Stadt der Fixture, die fünf Städte aus `CITY_IDS` – und speichert nichts. Die Ortssuche bleibt dann stumm, das Netz gilt als vorhanden, außer mit `-debugOffline`.
- **Unterer Rand:** Unter dem letzten Element bleiben 28 pt bis zur Tableiste – die 112 pt von `.tab-spacer` abzüglich der 84 pt, die im Prototyp hinter der Tableiste liegen.
- **Toast:** Er steht über allen Tabs, 100 pt über der Unterkante des Bildschirms, und verdeckt dabei wie im Prototyp die unterste Gebetskarte. VoiceOver sagt ihn an.

## Annahmen in Phase 2

Diese Punkte ergeben sich aus dem Abgleich mit den Referenzbildern `iphone/10` bis `22`, `40` und `60` oder aus der Umsetzung. Gemessen ist auf dem iPhone 18 Pro mit iOS 27.2.

### Was mit den Referenzbildern übereinstimmt

- **Bogen:** Lage und Größe von Spur, Markern, Zeiten, Knopf, Schein, Ring und Kerahat-Segmenten in allen neun Zuständen (`iphone/10` bis `16`, `20`, `22`), auch dunkel und RTL. Die Geometrie rechnet auf drei Nachkommastellen dieselben Zahlen wie der Code des Prototyps.
- **Farben:** Akzent, Bogenspur, Schein, Kerahat-Segmente (ruhend und aktiv), Kartenfläche und Karte des laufenden Gebets stimmen hell und dunkel bis auf 1 von 255 je Kanal.
- **Gebetskarten:** Höhe 52 pt, Abstände, Lage von Symbol, Name, Chip „Jetzt“, Kerahat-Zeile, Uhrzeit und Glocke, auch in RTL.
- **Über die Abnahme hinaus geprüft:** hohe Breiten mit den Info-Marken an Fadschr und Ischa (`iphone/18`), große Schrift (`iphone/19`: Die Kerahat-Zeile bricht vor der Zeitspanne um, Symbole bleiben fest, die Zeiten am Bogen wachsen auf das 1,2-Fache) und Türkisch mit Istanbul (`iphone/21`, Chip „ŞİMDİ“).
- **Fakten-Kacheln und Stepper:** Größe und Lage wie in `iphone/40` und `iphone/60`.
- **Kleiner Bogen der Live-Aktivität:** Lage von Spur, Markern, Zeiten, Knopf und Kerahat-Segmenten wie in `system/93`; der Ring bei eng liegenden Markern ist am Fall Jakarta geprüft. Verglichen wurde ein gerendertes Bild des Bausteins, weil die Live-Aktivität selbst erst in Phase 9 entsteht.

### Was abweicht und bleibt

- **Schrift der Referenzbilder:** Die Bilder sind offenbar auf einem Rechner ohne SF Pro entstanden – die Ziffern sind breiter, die „1“ hat einen Fuß. Die App nimmt die Systemschrift, wie die Spec es verlangt. Folgen:
  - Texte sind in der App etwas schmaler. Am deutlichsten beim Countdown: „2:01:59“ ist rund 177 pt breit, im Referenzbild rund 194 pt.
  - Der Doppelpunkt zwischen Ziffern sitzt in der App mittig, im Referenzbild auf der Grundlinie. Das macht die Systemschrift von selbst.
  - Grundlinien liegen bis zu 1 pt anders, weil die Schriften andere Ober- und Unterlängen haben.
- **Symbole:** Die App zeigt SF Symbols, wie die Spec sie nennt, statt der Zeichnungen des Prototyps. Größe und Strichstärke sind angeglichen (siehe Tabelle unten), die Formen bleiben verschieden. Am deutlichsten bei der Glocke „Ton“: `bell.and.waves.left.and.right` ist mit den Wellen rund 25 pt breit, die Zeichnung des Prototyps rund 17 pt.
- **Glass:** Echtes Liquid Glass ist auf dem hellen Seitenhintergrund durchsichtiger als die Nachbildung im Prototyp: Die Kreise sind nicht weiß gefüllt und haben statt des grauen Schlagschattens einen feinen Rand. Das ist Systemverhalten.
- **Trennstrich im Stepper:** `separator` ist in iOS 27.2 heller als im Prototyp – hell 12 % statt 29 % Deckkraft, dunkel 50 % statt 65 %. Die Spec verlangt die Systemfarbe; der Strich ist deshalb heller als in `iphone/60`. Die übrigen Systemfarben (`tertiaryLabel`, die Füllungen, die Hintergründe) haben die Werte des Prototyps.

| Ort | SF Symbol als Schriftgröße | Stärke | Maß im Prototyp |
|---|---|---|---|
| Marker im Bogen | 0,72 × Kantenlänge (11,5 pt, laufend 13 pt) | bold | Feld 16 bzw. 18 pt, Strich 1,4 pt |
| Marker im kleinen Bogen | 0,72 × Kantenlänge (8,6 pt, laufend 9,4 pt) | heavy | Feld 12 bzw. 13 pt, Strich 1,15 pt |
| Gebetskarte | 14,5 pt | semibold | Feld 22 pt, Zeichnung knapp 18 pt breit, Strich 1,65 pt |
| Glocke | 13,5 pt | semibold | Feld 20 pt, Glockenkörper gut 12 pt, Strich 1,5 pt |
| Einstellungskreis | 20 pt | medium | Feld 24 pt, Zahnrad knapp 21 pt |
| Chip | 18 pt | medium | Feld 22 pt, Zeichnung 18 pt |
| Stepper | 12,5 pt | regular | Feld 18 pt, Strich gut 10 pt lang |

### Annahmen in der Umsetzung

- **Größe des Bogens:** fest 358 × 180 pt wie `ARCS.home`; er wächst nicht mit der Bildschirmbreite. Auf dem iPhone 18 Pro (402 pt) steht er mittig mit 22 pt Rand. Ob er auf breiteren Geräten wachsen soll, klärt Phase 3 bzw. Phase 10.
- **„Schwebende Leiste“:** `FloatingBar` ist der Träger der oberen Leiste – ein `GlassEffectContainer` mit 8 pt Abstand, ohne eigene Glasfläche (Spec § 3: vier einzelne Glass-Elemente, keine gemeinsame Kapsel). Die Tableiste bleibt die des Systems, der Toast kommt mit Phase 3.
- **Runder Glass-Button:** `.buttonStyle(.glass)` legt 7 pt Innenabstand um den Inhalt. Der Button bekommt deshalb seine Größe (52 pt) von außen, und der Inhalt füllt, was der Stil ihm lässt. Ein Test misst die Größe.
- **Schatten des gewählten Chips:** liegt hinter dem Glas und ist unter dem Chip ausgespart, wie ein `box-shadow`. Als Schatten auf der Glasfläche selbst war er nicht zu sehen.
- **Innenabstand der Chips in RTL:** 14 pt vor dem Symbol, 18 pt hinter dem Titel, in Leserichtung. Der Prototyp setzt die Werte fest links und rechts; in `iphone/20` sitzen sie deshalb vertauscht.
- **Varianten:** jeweils die Standardwahl aus Spec § 7 – Chips nur mit Titel (52 pt hoch), Gebetskarten 52 pt, Marker nach Uhrzeit, Countdown digital.
- **Countdown:** Phase 2 liefert die Schrift (64 pt thin, im Bogen 56 pt, ab zehn Stunden 50 pt, höchstens ×1,05) und den Platz im Bogen. Der laufende Countdown ist ein Baustein der Zeiten-Seite in Phase 3; der Katalog zeigt einen festen Text.
- **Live-Aktivität:** `DayArc(style: .liveActivity)` zeichnet nur den kleinen Bogen (`ARCS.la`, Farben aus `.arc-la`). Kopfzeile, Name und Countdown der Live-Aktivität folgen in Phase 9. Die Zeiten am kleinen Bogen haben Ziffern in natürlicher Breite, nicht gleich breite wie am großen – so zeigt es `system/93`, weil `.arc-la .arc-t` die Schrift neu setzt.
- **Dynamic Type:** Zeiten am Bogen wachsen höchstens auf das 1,2-Fache, der Countdown auf das 1,05-Fache, die Leiste auf das 1,15-Fache; der Text der Chips wächst bis AX1. Die Maße des Bogens bleiben fest.
- **Große Schrift:** Die App folgt den Größen des Systems je Textstil; der Prototyp rechnet einheitlich mit dem 1,35-Fachen. Bei der Stufe „xxxLarge“ ist Fließtext in beiden 23 pt groß, Caption 1 aber 18 statt 16,2 pt und Caption 2 17 statt 14,9 pt. Eine Gebetskarte mit Kerahat-Zeile ist dort deshalb rund 80 statt 75 pt hoch.
- **Zeilenhöhen:** SwiftUI kennt kein `line-height`. `textStyle(_:lineHeight:)` setzt die Zeilenhöhe des Prototyps über engen Zeilenabstand plus Zugabe. Das System rundet jede Zeile auf Gerätepixel; mehrzeilige Texte weichen deshalb bis zu 0,7 pt ab.
- **Schatten:** `box-shadow` mit Weichzeichnung b wird in SwiftUI zu `radius: b / 2`.
- **Uhrzeiten:** immer „HH:mm“ im 24-Stunden-Format, wie `fmt()` im Prototyp, in allen vier Sprachen.
- **Kerahat-Zeile:** Wortverbinder um den Strich halten die Spanne „15:42–16:27“ in einer Zeile.
- **Katalog:** in der Breite der Referenzbilder (390 pt), der Baustein 140 pt unter der Oberkante – so liegt er in jeder Aufnahme am selben Ort. Die Überschriften im Katalog sind Notizen für die Entwicklung und stehen nicht im String Catalog.
- **`-debugCatalog` ohne `-debugFixtureTimes`:** Der Katalog rechnet dann echt, wie später die Zeiten-Seite. Ohne Stadt zeigt er Berlin um 14:25 aus den Mock-Zeiten.

## Annahmen in Phase 1

Diese Punkte ergeben sich aus den Unterlagen oder aus der Umsetzung. Die Zahlen dazu stammen aus einer Rechenprobe mit Adhan Swift 1.5.0.

- **Voreinstellungen von Adhan Swift:** Der Prototyp nennt für jede Methode nur die Winkel (`METHODS`). Adhan Swift bringt für einige Methoden zusätzlich Minuten mit, so wie die jeweilige Stelle ihre Zeiten veröffentlicht – etwa Diyanet: Sonnenaufgang −7, Dhuhr +5, Asr +4, Maghrib +7; MWL: Dhuhr +1. Die App übernimmt die Voreinstellungen samt diesen Minuten.
- **Reihenfolge der Ereignisse:** Der Prototyp sortiert seinen Zeitstrahl nach Uhrzeit. `PrayerTimeline` lässt die Ereignisse in ihrer Tagesfolge; laufend ist das letzte der Folge, das begonnen hat. Für aufsteigende Zeiten und bei Gleichstand ist das Ergebnis dasselbe (Ischa von gestern und Fadschr von heute um 01:08 – Fadschr gewinnt). Der Unterschied zeigt sich mit der Regel „Nachtmitte“ nach der Sonnenwende: Dann liegt Ischa von gestern eine Minute hinter Fadschr von heute (Berlin, 11.07.2027: Ischa 01:12, Fadschr 01:11). Nach Uhrzeit sortiert liefe ab 01:12 „Ischa von gestern“, und Fadschr wäre bis zum Sonnenaufgang nicht hervorgehoben.
- **Zeitumstellung:** Countdown, Spanne und Tagesfortschritt rechnen mit echter Zeit. Am 25.10.2026 um 00:30 sind es bis Fadschr um 05:16 deshalb 5 h 46 min. Der Prototyp käme mit seinen Minuten seit Mitternacht auf 4 h 46 min.
- **Ein Zeitstrahl gilt für einen Kalendertag am Ort.** Nach Mitternacht liefert `PrayerTimeline.phase(at:)` nichts mehr; die App baut dann einen neuen (`covers(_:)`).
- **Zeitfenster von Ischa vor Fadschr:** Läuft vor Fadschr noch Ischa von gestern, zeigt die Anleitung dessen Fenster: von gestern Abend bis Fadschr heute. So endet das Fenster dort, wohin auch der Countdown zählt. Das folgt aus der Entscheidung „Fadschr von morgen“: Ein Ischa endet mit dem Fadschr des Tages nach ihm.
- **Mock-Quelle:** `FixtureTimesSource` nimmt die Fixture-Stadt, die an den Koordinaten des Ortes liegt, für jeden anderen Ort Berlin. Methode und Datum ändern die Mock-Zeiten nicht. Asr-Regel, Minutenkorrekturen und – mit `-debugHighLatitude` – die Regel für hohe Breiten wirken wie in `todayTimes()`. In `AppEnvironment` hängt die Quelle erst Phase 3 ein.
- **Referenzwerte:** Fünf Tabellen aus den Testdaten von Adhan Swift liegen als Kopie unter `Packages/PrayerCore/Tests/PrayerCoreTests/Resources/AdhanTimes/` (MIT, Lizenztext liegt bei). So laufen die Tests auch ohne die externe Platte.
- **Qibla:** Die Richtung kommt von Adhan Swift. Die Entfernung folgt dem Großkreis auf einer Kugel mit 6371,0088 km Radius.
- **Hijri-Text:** `DateFormatter` mit der Vorlage `dMMMMy`, ohne Ära. Für die vier Sprachen kommt derselbe Text heraus wie bei `hijriDate()` im Prototyp, z. B. „30. Dschumada I 1448“.
- **Texte in `PrayerCore`:** Die Namen der Methoden (`METHODS`) und die Formeln der Anleitung (`FORMULA`) stehen als Daten im Code, weil sie in allen Sprachen gleich sind. Alles andere bleibt im String Catalog.
- **Anleitung:** Zwischen Sonnenaufgang und Dhuhr ist das automatische Gebet immer Dhuhr. Der Sonnenaufgang lässt sich nicht wählen.
- **Nachholen:** Die Grenzen der Stepper gelten auch für gespeicherte Werte. Bei 99.999 offenen Gebeten bewirkt „+“ nichts mehr.

Wie weit die Rechenmethoden geprüft sind:

| Methode | Prüfung |
|---|---|
| Diyanet, Umm al-Qura, Singapore, Tehran, Moonsighting | veröffentlichte Tabellen aus den Testdaten von Adhan Swift, auf 0 bis 2 Minuten genau |
| MWL, ISNA, Egyptian | einzelne Tage aus den Tests von Adhan Swift, auf die Minute |
| Karachi | nur die Winkel (18°/18°) |
| JAKIM, Kemenag | nur die Winkel (20°/18°); gegen veröffentlichte Zeiten ungeprüft |

## Annahmen in Phase 0

Diese Punkte sind entschieden oder ergeben sich aus den Unterlagen. Sie stehen hier, damit sie auffindbar sind.

- **Projekt:** XcodeGen mit `project.yml`; das erzeugte Projekt liegt nicht in Git. Der Quelltext liegt in `~/Developer/NamazVakti`, die Build-Daten auf der externen Platte „Extern“.
- **Bundle-ID, App Group, Team:** Platzhalter `com.example.gebetszeiten` und `group.com.example.gebetszeiten`, kein Team. Am 15.11.2026 ersetzt (oben unter „Für die erste Beta“).
- **Simulator-Runtime:** iOS 27.2 statt iOS 26. Die Mindestversion der App bleibt iOS 26; das Aussehen der Systemelemente kann sich zwischen beiden Versionen unterscheiden.
- **Koordinaten und Zeitzonen der fünf Fixture-Städte** stehen nicht im Prototyp. Angenommen ist jeweils die Stadtmitte: Berlin 52,5200 / 13,4050 · Istanbul 41,0082 / 28,9784 · Madrid 40,4168 / −3,7038 · Mekka 21,4225 / 39,8262 · Jakarta −6,2088 / 106,8456. Phase 1 prüft damit Qibla und Entfernung gegen die Werte des Prototyps (Berlin 137°, 4130 km).
- **`-debugHighLatitude`** bedeutet Berlin am 21. Juni **2027** – das Jahr aus `BERLIN_SUMMER`, obwohl die übrigen Screenshots im November 2026 liegen. Zusammen mit `-debugCity` oder `-debugDate` gewinnt `-debugHighLatitude`, und die App meldet den Widerspruch.
- **`-debugFixtureTimes` ohne `-debugCity`** bedeutet Berlin, wie im Prototyp (`S.city`) und in `docs/PROMPTS.md`.
- **Debug-Uhr:** `-debugDate` und `-debugTime` gelten in der Zeitzone der Stadt, ohne Stadt in der des Geräts. Fehlt das Datum, gilt heute; fehlt die Uhrzeit, gilt die aktuelle.
- **Sprache der Screenshots:** über die Systemargumente `-AppleLanguages` und `-AppleLocale`, mit den Regionen aus `LOC` im Prototyp (de-DE, tr-TR, en-GB, es-ES).
- **Texte als `String`:** `L10n` liefert fertige Texte aus dem String Catalog. Mehrere Platzhalter stehen im Katalog als `%1$@`, `%2$@`, weil einzelne Sprachen die Reihenfolge umstellen (z. B. `notifPrayerBody` im Türkischen).
- **App-Symbol:** noch keines; das Platzhalter-Symbol kam mit Phase 11 (Tagesbogen, `AppIcon`).
