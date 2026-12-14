# Bauplan – Gebetszeiten (SwiftUI)

Elf Phasen, jede für sich abnehmbar. Pro Phase stehen hier Ziel, Inhalt, die passenden Referenz-Screenshots und die Abnahme. Regeln und Prüfablauf: `CLAUDE.md`.

## Vor dem Start: Entscheidungen (Standardwerte, falls nichts anderes gesagt wird)

| Thema | Standard | Spec |
|---|---|---|
| Arbeitstitel / Bundle-ID | „Gebetszeiten“ / `de.mehmetyilmaz.gebetszeiten` (bis 15.11.2026 Platzhalter `com.example.gebetszeiten`; steht nur in `project.yml`); im App Store „Gebetszeiten – Namaz Vakti“ | § 6.9 |
| Mindestversion | iOS 26 | § 6.10 |
| Rechenbibliothek | Adhan Swift (MIT) | § 6.3 |
| Automatische Methode | DE, AT und TR → Diyanet, ES → MWL, SA → Umm al-Qura, ID → Kemenag, US und CA → ISNA, EG → Egyptian, PK, IN, BD und AF → Karachi, MY → JAKIM, SG → Singapore, IR → Tehran, alle übrigen Länder MWL (entschieden am 10.11.2026) | § 5, § 6.1 |
| Kerahat-Dauern | 45 / 10 / 45 Min. als Konstanten in `PrayerCore` | § 6.15 |
| Vers-Übersetzungen, Adhan-Aufnahme | Bis Phase 17 Platzhalter. Seit Phase 18 Ausschnitte veröffentlichter Übersetzungen (vorläufige Auswahl) und eine Aufnahme unter CC BY; Quellen in `docs/THIRD-PARTY.md` | § 6.5, § 6.12, § 11 |
| Varianten | jeweils die erste Option aus § 7 | § 7 |

---

## Phase 0 – Projektgerüst

- Xcode-Projekt, App-Target, Widget-Extension (WidgetKit und ActivityKit), App Group.
- Lokale Pakete `PrayerCore`, `DesignSystem`, `Features` mit Test-Targets.
- Adhan Swift per Swift Package Manager einbinden.
- Skript `scripts/import-strings` liest das Objekt `T` aus `design/prayer-times-prototype.html` und erzeugt `Localizable.xcstrings` (DE, TR, EN, ES, Platzhalter `{x}` → `%@`).
- `Clock`/`LocationSource`-Protokolle, Debug-Startargumente laut `CLAUDE.md`, Fixture mit den Mock-Zeiten.
- `README.md` mit den Build-, Test- und Simulator-Befehlen.

**Abnahme:** App startet im Simulator mit einer leeren `TabView` (Gebete, Verse, Nachholen). `xcodebuild test` ist grün. Der String Catalog enthält alle Schlüssel aus `T`.

## Phase 1 – PrayerCore (Logik, ohne UI)

- **Gebetszeiten:**
  - Methoden aus `METHODS`; Adhan-Voreinstellungen, wo es sie gibt, sonst eigene Winkel.
  - Asr: Standard oder Hanafi.
  - Hohe Breiten: Winkelbasiert, Siebtel der Nacht, Nachtmitte.
  - Minutenkorrekturen ±30.
- **Tagesphase** wie `phase()`:
  - Zeitstrahl über drei Tage.
  - Sonnenaufgang beendet Fadschr.
  - Ischa darf nach Mitternacht liegen.
  - Ergebnis: aktuelles Gebet, nächstes Ereignis, Restzeit, Fortschritt im Bogen.
- **Kerahat-Fenster** wie `kerahatWins()` und `activeKerahat()`.
- **Qibla:** Richtung und Entfernung zur Kaaba.
- **Hijri-Datum:** Umm al-Qura.
- **Anleitung:** `guideState()` (aktuelles bzw. nächstes Gebet, manuelle Wahl) und die Daten aus `RAKAH`, `GUIDE_STEPS`, `FORMULA`.
- **Nachholen:**
  - offene und erledigte Gebete, Anteil in Prozent
  - Zeitraum → Tage (Jahr 365, Monat 30)
  - Witr optional
  - voraussichtliches Ende
- **Tests:**
  - alle Fälle aus Spec § 4: vor Fadschr, nach Sonnenaufgang, nach Ischa, Ischa nach Mitternacht, Jakarta Maghrib → Ischa
  - Kerahat am Rand der Fenster
  - Nachholen-Formeln
  - Anleitung bei Zeitwechsel
  - Berechnung gegen Referenzwerte aus den Adhan-Testdaten; die Mock-Zeiten nur als Plausibilität (±5 Min.)

**Abnahme:** Testabdeckung von `PrayerCore` über 90 %, alle Tests grün.

## Phase 2 – DesignSystem

- Tokens aus dem `:root`-CSS:
  - Farben hell/dunkel; Pine Teal ist der Akzent; `arc-track` und `kerahat`
  - Abstände, Radien (26/18), Typo-Skala
  - Countdown 64 pt, im Bogen 56 pt
- Glass-Bausteine: runder Glass-Button, Chip (normal / getönt ausgewählt), schwebende Leiste.
- **DayArc** nach Spec und `ARCS.home`/`arcHTML()`:
  - Kreisbogen ≈ 128°, 12 pt dick
  - Marker mit Symbol (30/34 pt), Zeiten außen am Bogen
  - weißer Knopf für „jetzt“
  - Kerahat-Segmente innen am Bogen
  - Ring, wenn zwei Marker eng beieinander liegen
  - RTL-Spiegelung ohne gespiegelte Zahlen
  - eine kleine Variante (`ARCS.la`) für die Live-Aktivität
- Gebetskarte (`PrayerRow`) mit Glocke und Kerahat-Zeile; Karte, Fakten-Kachel, Stepper-Pille.
- Ein Preview-Katalog mit allen Bausteinen in hell/dunkel.

**Referenzen:** `iphone/10`–`22` (Bogen und Karten).

**Abnahme:** Die Previews des Bogens für 14:25, vor Fadschr, 08:04, 07:30, 16:05, nach Ischa, Jakarta und RTL stimmen mit den Screenshots überein.

## Phase 3 – Gebete-Tab: Zeiten

- Obere Leiste:
  - Einstellungskreis plus die Chips Zeiten, Qibla und Anleitung (`GlassEffectContainer`)
  - `ViewThatFits`: Reicht der Platz nicht, werden die nicht gewählten Chips zu Kreisen.
- Pager mit drei Seiten: wischen oder Chip antippen.
- Zeiten-Seite:
  - Stadt, gregorianisches und Hijri-Datum
  - Banner „Standort aus“, Offline-Hinweis
  - Bogen mit Countdown
  - sechs Gebetskarten; die Glocke wechselt Ton → Lautlos → Aus, mit Toast
  - Hinweis bei hohen Breiten
- Stadt-Sheet: aktueller Standort, gespeicherte Städte, Suche mit `MKLocalSearchCompleter`; offline nur gespeicherte Städte.
- Standortabfrage „Beim Verwenden der App“; Geocoding für den Stadtnamen.

**Referenzen:** `iphone/10`–`22`, `iphone/85`.

**Abnahme:** Jeder Referenzzustand lässt sich mit den Debug-Argumenten nachstellen und weicht höchstens um 1–2 pt ab.

Gebaut am 11.11.2026. Abgleich mit `make compare-today`; was übereinstimmt, was abweicht und was angenommen ist, steht in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 3“). Qibla, Anleitung und die Einstellungen sind als leere Seiten angelegt.

## Phase 4 – Qibla

- Kompass mit Kurs aus `CLLocationManager` (geografisch Nord):
  - Skala mit 5°-Strichen, aufrechte Himmelsrichtungen, N in Rot
  - Qibla-Nadel und Kaaba-Marke
- Statuszeile „Nach rechts drehen 38°“; bei ±3 ° Akzentfarbe und Haptik.
- In Mekka eine Meldung statt der Nadel.
- Kalibrierungskarte nur bei schlechter `headingAccuracy`.

**Referenzen:** `iphone/30`–`32`.

Gebaut am 11.11.2026. Abgleich mit `make compare-qibla`; was übereinstimmt, was abweicht und was angenommen ist, steht in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 4“). Der Kompass selbst ist im Simulator nur mit festem Kurs geprüft; Kurs, geografisch Nord, Kalibrierungskarte und Haptik brauchen ein echtes Gerät.

## Phase 5 – Anleitung

- Auswahl der fünf Gebete; ein Punkt markiert das aktuelle.
- Kopfkarte:
  - Status und Zeitfenster
  - drei Fakten-Kacheln
  - Rakʿa-Folge
  - Hinweis „ab der 3. Rakʿa nur al-Fātiḥa“
  - Knopf zurück zum aktuellen Gebet
- „Vorher“ (mit Sprung zur Qibla-Seite) und „Ablauf“ mit Haltungsfiguren und arabischen Formeln samt Umschrift.
- Automatik wie `guideState()`: Die manuelle Wahl gilt, bis das aktuelle Gebet wechselt oder man die Seite verlässt.

**Referenzen:** `iphone/40`–`42`.

Gebaut am 12.11.2026. Abgleich mit `make compare-guide`, `iphone/41` und `42` mit dem UI-Hilfsprojekt; was übereinstimmt, was abweicht und was angenommen ist, steht in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 5“). Die Haltungsfiguren sind die Strichpiktogramme des Prototyps; ob es echte Illustrationen werden und wer die Texte fachlich prüft, ist offen (Spec § 6.14).

## Phase 6 – Verse und Nachholen

- **Verse:**
  - Vers des Tages auf Arabisch, mit Übersetzung (Platzhalter) und Quelle
  - Teilen über `ShareLink`, Kopieren
  - Liste der letzten Tage
- **Nachholen:**
  - Prozent als größte Zahl, Balken, „x von y nachgeholt · noch n offen“
  - pro Gebet ein Stepper
  - Plan pro Tag mit voraussichtlichem Ende
  - Rechner für den verpassten Zeitraum, Witr-Schalter, „Als offen übernehmen“

**Referenzen:** `iphone/50`, `51`, `60`, `61`.

Gebaut am 12.11.2026. Abgleich mit `make compare-verses` und `make compare-qada`, `iphone/61` mit dem UI-Hilfsprojekt; was übereinstimmt, was abweicht und was angenommen ist, steht in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 6“). Das Nachholen liegt in den UserDefaults der App und startet leer; ohne Einträge fehlen Zusammenfassung und Plan (entschieden am 12.11.2026). Die Übersetzungen der Verse sind Platzhalter (Spec § 6.12).

## Phase 7 – Einstellungen, Onboarding, Adhan

- Einstellungen als `NavigationStack` mit allen Unterseiten aus `PAGES`:
  - Methode (durchsuchbar, Automatik je Land), Asr, hohe Breiten, Minutenkorrektur
  - Mitteilungen pro Gebet, Vorab-Erinnerung, Live-Aktivität (Aus/30/60), Klang
  - Darstellung, Sprache, Kerahat-Schalter
  - Datenschutz, Quellcode, Version
- Onboarding in drei Schritten, Standort und Mitteilungen erst nach dem jeweiligen Vorab-Bildschirm abfragen. Die Standortabfrage, die die Zeiten-Seite seit Phase 3 beim ersten Start selbst stellt, wandert dann hinter den Vorab-Bildschirm.
- Adhan-Sheet: Wellenform, Scrubber, Play/Pause, Stimmen (Platzhalter), Fadschr-Variante; Clips höchstens 30 s.

**Referenzen:** `iphone/01`–`04`, `70`–`81`, `86`.

Gebaut am 12.11.2026 in drei Teilschritten: Einstellungen (Liste des Systems, eigene Sprachwahl, Hinweis bei Moonsighting), Onboarding, Adhan-Sheet mit zwei freien Aufnahmen von Wikimedia Commons als Platzhalter (Stimme 3 und Fadschr-Variante stumm). Abgleich mit `make compare-settings` über die Debug-Argumente `-debugTab settings|method|…|adhan` und `-debugOnboarding 1|2|3`, `iphone/71` und `72` mit dem UI-Hilfsprojekt; was übereinstimmt, was abweicht und was angenommen ist, steht in `docs/OPEN-QUESTIONS.md` („Entschieden mit dem Plan für Phase 7“, „Annahmen in Phase 7“).

## Phase 8 – Mitteilungen

- `UNUserNotificationCenter`, rollierendes Fenster wegen des Limits von 64 ausstehenden Mitteilungen.
- Neu planen beim Start, bei Hintergrundaktualisierung und nach jeder Änderung der Einstellungen.
- Status pro Gebet (Ton/Lautlos/Aus), Vorab-Erinnerung, Texte laut Spec.

**Referenz:** `system/92`.

Gebaut am 12.11.2026 in drei Schritten.
- **PrayerCore:** `NotificationPlanner` plant die nächsten 64 Mitteilungen samt Erinnerungen, mit Texten und Tönen; dazu Tests mit Mock-Zeiten, Zeitzonen, Sommerzeit, hohen Breiten und Mitternacht.
- **Features und App:** Die App merkt die Mitteilungen über `UNUserNotificationCenter` vor. Neu geplant wird beim Start, wenn die App nach vorn kommt, nach jeder Änderung und bei der Hintergrundaktualisierung (`BGAppRefreshTask`).
- **Abgleich:** `system/92` mit dem neuen Debug-Argument `-debugNotifications` und dem UI-Hilfsprojekt.

Entscheidungen, Annahmen und was abweicht stehen in `docs/OPEN-QUESTIONS.md` („Entschieden mit dem Plan für Phase 8“, „Annahmen in Phase 8“).

## Phase 9 – Widgets und Live-Aktivität

- **Widgets:** systemSmall, systemMedium, accessoryCircular, accessoryRectangular, accessoryInline; Zeitleiste aus `PrayerCore` über die App Group.
- **Live-Aktivität** (ActivityKit):
  - Sperrbildschirm mit dem kleinen Bogen auf Akzent-Hintergrund
  - Dynamic Island kompakt, minimal und erweitert (Balken mit Kerahat-Linie)
  - Start pro Gebet mit `Activity.request(…, start:)`
  - `staleDate` liegt auf dem Gebetsbeginn, `isStale` zeigt dann „Jetzt: …“
  - endet 15 Min. nach Beginn; Vorlauf laut Einstellung

**Referenzen:** `system/90`, `91`, `93`–`96`.

Gebaut am 12.11.2026 in vier Schritten.
- **PrayerCore:** `WidgetTimeline` liefert die Einträge der Zeitleiste. `LiveActivityPlanner` und `LiveActivityLifecycle` planen je Gebet eine Aktivität mit Vorlauf, `staleDate` zum Gebetsbeginn und Ende 15 Minuten danach, höchstens fünf, und entscheiden, was mit bestehenden geschieht. Dazu Tests mit Mock-Zeiten, Zeitzonen, hohen Breiten, Mitternacht und Sommerzeit.
- **DesignSystem:** der Stand in der App Group (`WidgetState`), `PrayerActivityAttributes`, die fünf Widgets und die Live-Aktivität; im Katalog `-debugCatalog widgets` und `live`.
- **Features, App, Extension:** Die App schreibt den Stand, lädt die Widgets neu und plant die Live-Aktivitäten beim Start, im Vordergrund, nach jeder Änderung und bei der Hintergrundaktualisierung; dabei enden alte. Neu sind das Debug-Argument `-debugLiveActivity` und der Vorlauf Aus bis 120 Minuten.
- **Abgleich:** `make compare-system` im Katalog, im System mit dem UI-Hilfsprojekt.

Entscheidungen, Annahmen und was abweicht stehen in `docs/OPEN-QUESTIONS.md` („Entschieden mit dem Plan für Phase 9“, „Annahmen in Phase 9“).

## Phase 10 – iPhone Duo

- Größenklassen: außen compact, innen regular.
- `TabView`/`NavigationStack` legen die Leisten auf dem Duo selbst senkrecht an den rechten Rand – prüfen, nicht nachbauen.
- Innen ab regular width zwei Spalten, die sich am Falz treffen, wie in Spec § 8.
- Sheets innen als mittige Karte.
- Gibt es noch keinen Duo-Simulator: mit einem Simulator in regular width prüfen und das dokumentieren.

**Referenzen:** `duo/*`.

Gebaut am 12. und 13.11.2026 in drei Schritten.
- **DesignSystem:** `PageArrangement` und `Fold` – untereinander, zwei Spalten am Falz (auch in RTL), Tischhaltung über und unter dem Falz; gemessen mit `readsPageArrangement()` am Falz, den das System meldet (`ReservedRegion` `.division`, iOS 27.1). Dazu die senkrechte Leiste (`readsVerticalBarEdge()`), die mittige 600-pt-Spalte, die Sheet-Karte und Tests.
- **Features:** die fünf Seiten in zwei Teilen (`PageScroll`), Einstellungskreis und Chips als Einträge der senkrechten Leiste, Einstellungen und Sheets innen mittig, Toast und Onboarding für das Duo; neues Debug-Argument `-debugTab city`. Spec-Frage 17 ist mit „Alle drei“ entschieden: Hochformat innen, Tischhaltung und Split View laufen.
- **Abgleich:** `make compare-duo MODE=open|closed` auf dem Simulator „iPhone Duo“ (Runtime iOS 27.2, Build 24B91016s); Auf- und Zuklappen in Device Hub. Auf dem iPhone 18 Pro bleibt alles pixelgleich.

Entscheidungen, Annahmen und was abweicht stehen in `docs/OPEN-QUESTIONS.md` („Entschieden mit dem Plan für Phase 10“, „Annahmen in Phase 10“).

## Phase 11 – Feinschliff

- **Sprachen:** TR, EN und ES auf Textlängen prüfen.
- **Darstellung:** Dynamic Type bis AX5, Dark Mode.
- **Barrierefreiheit:** VoiceOver-Durchgang; RTL mit der Pseudosprache „Right-to-Left“.
- **Leistung:** Akku und Laufzeit prüfen.
- **App Store:** Datenschutzangabe „Keine Daten erfasst“, Platzhalter-Icon.
- `docs/OPEN-QUESTIONS.md` aufräumen.

**Abnahme:** Alle Screenshots aus `design/screenshots/` lassen sich nachstellen und stimmen überein.

Gebaut am 13.11.2026 in acht Schritten:
- **Werkzeug:** Das UI-Hilfsprojekt liegt jetzt im Repo (`scripts/ui-harness`, `make harness`). `make capture` nimmt jeden Bildschirm in Varianten auf – Sprache, Schriftgröße, hell und dunkel, RTL –, mit der Prüfung der Bedienungshilfen von Xcode.
- **Sprachen:** In TR, EN und ES wird bei Standardgröße nichts abgeschnitten; die türkische Endung der Vorab-Erinnerung rechnet die App (`TurkishClockSuffix`).
- **Große Schrift und dunkel:** Ab den AX-Größen stellen sich Gebetskarte, Fakten-Kacheln und Stepper-Zeilen um. Die Zeile im Bogen und der gewählte Chip sind begrenzt, die Widgets wachsen bis zum 1,2-Fachen. Silbentrennung mit dem Wörterbuch des Systems.
- **Barrierefreiheit:** VoiceOver-Texte, Tippziele, Bewegung, Kontrast (`ContrastTests`, dunklere Schrift auf der laufenden Karte), RTL. Eine getönte Fläche in der senkrechten Leiste des Duo lässt das System nicht zu (das Symbol wird darauf weiß); es bleibt beim Symbol in Akzent.
- **Leistung:** CPU-Zeit je Zustand im Simulator.
- **App Store:** Datenschutz-Manifeste, Platzhalter-Icon (Tagesbogen), Angaben in `docs/APP-STORE.md`.
- **Offene Fragen aufgeräumt** und **Schlussabgleich** der Referenzbilder (`docs/REFERENCE-CHECK.md`): 56 von 64 abgeglichen; die acht Bilder des aufgeklappten Duo nicht, weil das Aufklappen den Nutzer braucht („Ohne innen abschließen“).

Entscheidungen, Annahmen und was abweicht stehen in `docs/OPEN-QUESTIONS.md` („Entschieden mit dem Plan für Phase 11“, „Annahmen in Phase 11“).

**Danach:** erste Beta über TestFlight (entschieden am 12.11.2026). Ohne Konto vorbereitet am 14.11.2026: Release-Archiv mit Prüfung (`make archive`, `scripts/check-archive`), nur iPhone, Exportkontrolle, Bundle-ID nur in `project.yml`, Datenschutzerklärung (`docs/DATENSCHUTZ.md`, `docs/PRIVACY.md`) und Texte für TestFlight (`docs/APP-STORE.md`). Was dann noch fehlt – Konto, Kennungen festlegen und registrieren, App Store Connect, signiertes Archiv und Upload –, steht in `docs/OPEN-QUESTIONS.md` unter „Für die erste Beta“.

## Änderungen vor der Beta (Phasen 12–15)

Am 15.11.2026 hat der Nutzer zwölf Änderungen gewünscht und im Prototyp abgenommen („Passt, umsetzen“). Beschreibung: Spec § 9. Referenz: `design/prayer-times-prototype.html` (Panel › „Änderungen vom 15.11.2026“ springt zu jeder Änderung). Für die geänderten Bildschirme gibt es noch keine Referenzbilder in `design/screenshots/`: Jede Phase nimmt sie aus dem Prototyp neu auf (gleiche Simulation, iPhone 17 hell und dunkel) und gleicht dagegen ab. Die erste Beta kommt nach Phase 15.

## Phase 12 – Änderungen am Bestand

*Gebaut am 15.11.2026 auf dem Zweig `phase-12` (ab `eeeb46d`), geprüft gegen die Referenzbilder aus dem Prototyp v0.8; Annahmen in `docs/OPEN-QUESTIONS.md` unter „Annahmen in Phase 12“.*

- **App-Symbol** statt Mondsichel: Onboarding, Zeile am Ende der Einstellungen (Spec § 9.1); Bildsatz mit hell/dunkel.
- **Obere Leiste mittig**, Einstellungskreis rechts, Zusammenklappen wie bisher; Duo-Leiste unverändert (§ 9.2).
- **Kerahat auf der Spur** des Bogens, Uhrzeiten weiter in den Zeilen (§ 9.3).
- **Tage vor und zurück** auf der Zeiten-Seite, ±365 Tage, Textlink „Zurück zu heute“; ein anderer Tag ohne Countdown, mit relativem Tag und Datum (§ 9.4). PrayerCore rechnet dafür die Zeiten für ein beliebiges Datum (Tests: Sommerzeitwechsel, hohe Breiten).
- **Qibla-Toleranz** ±40° als Keil, Status „Im Toleranzbereich“ (§ 9.5).
- **Nachholen:** Rechner als eigene Karte ganz unten (§ 9.8).
- **Onboarding Seite 4** „Kostenlos. Ohne Werbung.“ und **Seite „Unterstützen“** in den Einstellungen, ohne Zahlung (§ 9.9).
- **Hohe Breiten:** vierte Regel „Manuelle Winkel“ mit Steppern 10–20° (§ 9.12); PrayerCore mit eigenen Winkeln und `.twilightAngle` als Grenze, Tests.
- Neue Texte zunächst in DE/TR/EN/ES (die übrigen Sprachen bringt Phase 15).
- Debug: `-debugDayOffset N` für einen anderen Tag; `-debugTab` kennt `support`.

## Phase 13 – Gebet Schritt für Schritt und arabische Schrift

*Gebaut am 15.11.2026 auf dem Zweig `claude/phase-13-cce599` (ab `0a3f9aa`, Phase 12 abgenommen), geprüft gegen die Referenzbilder aus dem Prototyp v0.8 (`iphone/40`–`51`, neu `43`–`49`); Annahmen in `docs/OPEN-QUESTIONS.md` unter „Annahmen in Phase 13“.*

- Vollbild-Durchlauf durch das ganze Gebet aus der Anleitung (Spec § 9.6): Ablauf aus `RAKAH` und den Schritten berechnen (PrayerCore `GuideWalk`, Tests: Fadschr 2, Maghrib 3, Dhuhr 4 Rakʿas → 15/22/28 Schritte, dazu Start und Ende), Fortschritt, Zurück/Weiter, Reduce Motion, VoiceOver. Knopf „Gebet Schritt für Schritt“ in der Kopfkarte; Vollbild über `fullScreenCover`; Dynamic Type bis AX (Kopf bis AX1, Knöpfe untereinander, wenn sie nicht passen).
- Amiri Quran für Verse, Amiri für Formeln einbetten (Release 1.003 von aliftype/amiri, `docs/THIRD-PARTY.md`), Lizenz (OFL) im Lizenzhinweis (§ 9.7): neue Seite Einstellungen › Über › Lizenzen mit Amiri und Adhan Swift (entschieden mit dem Plan).
- Die neuen Texte der Anleitung als ungeprüft kennzeichnen (wie § 6.14): Kommentar `TODO(review)` im String Catalog für alle Texte der Anleitung, die neuen mit Verweis auf § 9.6.
- Referenzbilder `43`–`49` (Durchlauf, drei davon dunkel) aus dem Prototyp, `make compare-walk`; `42` neu aufgenommen (stand seit Phase 12 gescrollt).
- Debug: `-debugWalk <Gebet>`, `-debugWalkStep N`; `-debugTab` kennt `licenses`.

## Phase 14 – Live-Aktivität und Widgets

*Gebaut am 15.11.2026 auf dem Zweig `claude/phase-14-306a00` (ab `066eb90`, Phase 13 abgenommen), geprüft gegen die Referenzbilder aus dem Prototyp v0.8 (`system/90`, `91`, `93`–`96` neu) im Katalog und im System; Annahmen in `docs/OPEN-QUESTIONS.md` unter „Annahmen in Phase 14“.*

- Live-Aktivität: Kerahat auf der Spur (Spec § 9.11).
- Sperrbildschirm-Widget (rechteckig) mit Bogen, einfarbig (entschieden mit dem Plan: das rechteckige); nach dem Änderungswunsch vom 15.11.2026 im Stil der Live-Aktivität: mittig, Gebete mit Symbol, Jetzt-Punkt mit Ring, Gebet und Countdown im Bogen, Kerahat gestreift.
- Neues mittleres Home-Widget „Live“ im Stil der Live-Aktivität; die bisherigen Widgets bleiben. In der Galerie heißt es wie die anderen „Vaqt“.
- Jetzt-Punkt der Widgets: Einträge zwischen Fadschr und Ischa und an den Grenzen der Kerahat-Fenster – im Widget „Live“ alle 5 Minuten, im Rechteck alle 10 Minuten (Archivgrenze von 10 MB), in den übrigen Größen keine (PrayerCore `WidgetTimeline.arcStep`, `lockScreenArcStep`).
- App-Symbol statt Mondsichel in Live-Aktivität und Widgets (Spec § 9.1).
- Debug-Katalog um die neuen Widgets erweitern (`-debugCatalog widgets|live`).
- Referenzbilder `system/90`–`96` aus dem Prototyp (`scripts/capture-prototype`), `make compare-system`, Aufnahmen im System mit dem UI-Hilfsprojekt.
- Name „Vaqt“ (Arbeitsname, Spec § 9.13): `CFBundleDisplayName` von App und Erweiterung, `T.appName` in allen 16 Sprachen, Name in den Dialogtexten; Store-Name „Vaqt – Prayer Time“. Bundle-ID, App Group, Targets und Typen bleiben.

## Phase 15 – Sechzehn Sprachen

*Gebaut am 15.11.2026 auf dem Zweig `claude/phase-15-9c9615` (ab `8431573`, Phase 14 abgenommen), abgeglichen gegen den Prototyp in derselben Sprache (`make compare-language`: AR, AR mit Region Saudi-Arabien, RU, FR, BN) und mit `make capture` in allen 16 Sprachen; Annahmen in `docs/OPEN-QUESTIONS.md` unter „Annahmen in Phase 15“.*

- String Catalog um FR, NL, BS, SQ, AR, UR, ID, MS, BN, FA, RU, IT aus `T` erweitert (Spec § 9.10); die zwölf Sprachen mit dem Status „Needs Review“, ebenso `App/InfoPlist.xcstrings`. Verse und Suren fallen auf Englisch zurück, Arabisch ohne Übersetzung.
- Plural-Varianten, wo Zahlen mit Zählwort vorkommen: Formen in `PLURAL` im Prototyp (15 Texte, Kategorien nach CLDR), im Katalog als `substitutions`, in `L10n` die Zahl als `Int`; `L10n.text` schreibt mit der Locale der Textsprache.
- Rechts nach links für AR, UR, FA geprüft und richtiggestellt: Leserichtung aus der Sprache der App (auch bei eigener Wahl in der App) in App, Widgets und Live-Aktivität; Zeitspannen mit dem Beginn rechts. Bogen, Pfeile, Spalten, Kompass, Durchlauf, Widgets und Live-Aktivität stimmen mit dem Prototyp.
- Ziffern wie das System (entschieden mit dem Plan): Persisch ۰–۹, Arabisch ٠–٩ nach Region, sonst 0–9 – in Uhrzeiten, Countdown, Zahlen, Datum und Texten. Datum im Kalender der Region (Persisch: persisch), ein islamischer bleibt gregorianisch.
- Textlängen in allen 16 Sprachen geprüft (`make capture`, Prüfung „textClipped“ von Xcode).
- Werkzeuge: `make compare-language` (Prototyp und App nebeneinander), `capture-prototype` mit `PROTO_LANG`, `capture-matrix` mit 16 Sprachen und den Bildschirmen der Phasen 12–14, `check-archive` mit 16 Sprachen.
- Die Übersetzungen sind KI-Entwürfe: vor dem App Store von Muttersprachlern prüfen lassen (`docs/OPEN-QUESTIONS.md`).

**Danach:** erste Beta über TestFlight, Ablauf in `docs/APP-STORE.md` („Mit dem Konto“); Konto, Team und Kennungen sind seit dem 15.11.2026 eingetragen.

## Phase 16 – Änderungen nach der ersten Beta

*Grundlage: Spec v0.9 § 10.1–10.7 und § 10.9, Prototyp „Änderungen vom 17./18.11.2026“, entschieden am 17./18.11.2026 (`docs/OPEN-QUESTIONS.md`). Danach Build 0.1.0 (3) für TestFlight.*

*Gebaut am 18.11.2026 auf `claude/phase-16` (ab `c17a65e`), 1023 Tests grün, geprüft im Simulator gegen die neuen Referenzbilder; Annahmen und Abweichungen in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 16“). Das Widget „Live“ bleibt deckend (iOS lässt es nicht durchscheinen).*

- **Texte:**
  - Neue und geänderte Schlüssel in `T`. DE, TR und EN sind entworfen.
  - ES und die zwölf weiteren Sprachen als KI-Entwurf ergänzen („Needs Review“).
  - `make strings`, dazu `App/InfoPlist.xcstrings` und der Standorttext in project.yml.
- **Bogen:** Mindestlänge der Kerahat-Abschnitte in `DayArcLayout` für alle Stile (Home, Live-Aktivität, Widget „Live“, Rechteck), mit Tests.
- **Verbotszeiten:** Die Kerahat-Zeilen werden zu Knöpfen mit Infopunkt. Dazu das Sheet „Was sind Verbotszeiten?“ und der Hinweis in der Anleitung zu Asr.
- **Live-Aktivität:**
  - Deckkraft 30 %, oranger Zustand, auch in der Dynamic Island.
  - Zwei Aktivitäten bei Dhuhr und Maghrib, im Planer und Lebenszyklus in PrayerCore, mit Tests.
  - Abgelaufene als schmale Zeile im `isStale`-Zustand, kein „Jetzt“, `relevanceScore` nach Startzeit.
- **Widget „Live“:** Deckkraft 30 %. Am Gerät prüfen, ob iOS durchscheinen lässt.
- **Onboarding:** neuer Titel, Schritt 2 mit Apple Karten, Schritt 3 mit Hinweis auf die Live-Aktivität.
- **Datenschutz:** Texte in der App, dazu `docs/DATENSCHUTZ.md` und `PRIVACY.md` (Apple Karten, Region bei der Stadtsuche, Rundung).
- **Nachholen:** Mann oder Frau mit Abzug von Regel und Wochenbett (PrayerCore, Tests). „Alles zurücksetzen“ mit Warnung.
- **Prüfen:**
  - Referenzbilder der betroffenen Bildschirme neu aus dem Prototyp (`scripts/capture-prototype`) und abgleichen.
  - System: Live-Aktivität, Dynamic Island und Widgets mit dem UI-Hilfsprojekt.
  - Am iPhone: Transparenz und die zwei Aktivitäten.
- **Danach:** Build 0.1.0 (3) archivieren, prüfen (`scripts/check-archive`) und für „Intern“ und „Extern“ hochladen.

## Phase 17 – Wecker zu Fadschr

*Grundlage: Spec v0.9 § 10.8 und der Prototyp (Einstellungen › Wecker zu Fadschr). Danach Build 4.*

*Gebaut am 18.11.2026 auf `claude/phase-17`, 1058 Tests grün, geprüft im Simulator gegen `iphone/24` und `iphone/84`. Mit dem Plan entschieden: kein Schlummern, Klang wählbar (Systemton oder kurzer Adhan), bei abgelehnter Erlaubnis gesperrter Schalter mit Weg in die iOS-Einstellungen. Annahmen in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 17“). Am 18.11.2026 um 22:02 hat ein Test-Wecker (`-debugAlarmIn 4`) auf dem iPhone Duo geklingelt, nach der Erlaubnis über den Schalter. Abgenommen am 19.11.2026.*

- AlarmKit (iOS 26): Erlaubnis beim ersten Einschalten, täglicher Wecker „Vor Sonnenaufgang“ (Minuten) oder zu einer festen Uhrzeit (höchstens 5 Minuten vor Sonnenaufgang). Neu berechnen, wenn sich Zeiten, Ort oder Einstellungen ändern.
- Einstellungsseite mit Schalter, Auswahl und Stepper. Chip mit Weckzeit in der Fadschr-Zeile.
- Texte in 16 Sprachen, Tests für die Weckzeit (PrayerCore), Prüfung am Gerät (Stummmodus, Fokus).

## Phase 18 – Verse und Adhan

*Grundlage: Spec v0.10 § 11, entschieden am 24.11.2026 (`docs/OPEN-QUESTIONS.md`, „Änderungen vor der Golden Beta“). Danach Build 0.1.0 (5) für die Golden Beta am 26.11.2026.*

*Gebaut am 24.11.2026 auf `claude/phase-18`, 1059 Tests grün, geprüft im Simulator gegen `iphone/50`, `51` und `86`. Annahmen in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 18“). Abgenommen am 25.11.2026, zusammen mit dem Nachtrag (auf die Frage „Nimmst du Phase 18 nach der Hörprobe ab?“).*

- Verse: je Sprache ein wörtlicher Ausschnitt einer veröffentlichten Übersetzung statt der Platzhalter. Die Auswahl kommt aus fawazahmed0/quran-api, der Wortlaut ist mit Tanzil und QuranEnc abgeglichen. Unter der Karte steht der Name der Übersetzung. `scripts/import-strings` bricht ab, wenn einem Vers eine Sprache fehlt.
- Adhan: eine Aufnahme (Ustadh Mmanga Muharram, DARSA TV, CC BY) statt dreier Platzhalter-Stimmen, als Ausschnitt von 29,5 Sekunden für Mitteilungen, Wecker und Player. Stimmenliste, Schalter „Fadschr-Variante“ und die Einstellung `voice` entfallen (`AdhanRecording` in PrayerCore).
- Lizenzseite: Aufnahme, arabischer Verstext (Tanzil) und Übersetzungen mit Quelle und Bedingungen. Alles dazu steht in `docs/THIRD-PARTY.md`.
- Referenzbilder `iphone/50`, `51` und `86` neu aus dem Prototyp, `86` jetzt auch dunkel.

**Nachtrag zu Phase 18** (*Spec v0.11 § 11.3–11.7, abgenommen am 24.11.2026 im Prototyp „Stil“, Version 11; Go zum Bau am 24.11.2026.*)

*Gebaut am 24./25.11.2026 auf `claude/phase-18`, 1104 Tests grün, im Simulator gegen die neuen Referenzbilder abgeglichen (Onboarding, Einstellungen, Stil, Rechtsschule, Zeiten-Seite, Blatt, Live-Aktivität und Widgets im Katalog und im System, Stichproben dunkel, Arabisch und große Schrift). Annahmen in `docs/OPEN-QUESTIONS.md` („Annahmen im Nachtrag zu Phase 18“). Abgenommen am 25.11.2026; Ibrahims Prüfung der neuen Texte vor dem App Store.*

- Klang: nur Systemton, kurzer Adhan oder lautlos; bei „Systemton“ der Hinweis `soundSystemFooter`.
- Einstellungen: Gruppe „Darstellung“ unter „Standort“ und über „Berechnung“, neue Zeilen „Stil“ und „Rechtsschule“.
- Onboarding: fünf Seiten mit der Rechtsschule als Seite 3 (`Picker` mit `.pickerStyle(.menu)`, Hanafi vorgewählt), Wischen vor und zurück, im Arabischen gespiegelt, an den Enden federnd, ohne Erlaubnis-Abfrage.
- Verbotszeiten nach Rechtsschule in PrayerCore (`Madhab`, Dauer je Schule, Maliki ohne Fenster vor Dhuhr, Schafii freitags ohne), überall: Bogen, Zeilen, Info-Blatt mit neuen Abschnitten, Anleitung, Widgets, Live-Aktivität und Dynamic Island. Unit-Tests.
- Stil: 24 Grundfarben im DesignSystem umschaltbar (statt des Assets `AccentColor`), violette Verbotszeit bei Orange, Gold und Sand, sechs Varianten der Live-Aktivität (auch für das Widget mit dem Bogen), „Standard wiederherstellen“. Widgets und Live-Aktivität lesen Farbe und Stil aus der App Group bzw. dem Inhalt der Aktivität; geplante Aktivitäten entstehen nach einer Änderung neu. Unit-Tests für Kontrast und Abstände der Farben.
- Texte (69 neue Schlüssel) in 16 Sprachen, die 13 ab ES als KI-Entwurf. Referenzbilder neu aus dem Prototyp (Onboarding, Einstellungen, Stil, Rechtsschule, Klang, Verbotszeiten-Blatt, `system/97`–`99`).

## Phase 19 – CarPlay-Widgets, StandBy und Live-Aktivität „klein“

*Grundlage: Spec v0.12 § 12 und die Ansicht „CarPlay“ des Prototyps, aus dem Vorschlag „CarPlay und Apple Watch“ vom 24.11.2026 (nur „ohne eigene App“). Entschieden am 25.11.2026: keine eigene CarPlay-App, die Apple Watch in den Phasen 21 bis 23 (bis 26.11.2026: 20 bis 22; `docs/OPEN-QUESTIONS.md`, „CarPlay und Apple Watch“). Bauplan freigegeben am 25.11.2026. Geplant war sie erst fürs erste Update nach dem Release am 29.11.2026; seit dem 26.11.2026 ist sie mit Phase 20 in der Golden Beta 0.9.1 (Build 7).*

*Gebaut am 25.11.2026 auf `claude/phase-19` (ab `6f5910a`), 1126 Tests grün, im Katalog gegen `carplay/cp-40`–`cp-52` abgeglichen, das Widget „Tagesbogen“ im System (Galerie, Home-Bildschirm). CarPlay Simulator und StandBy waren in Device Hub ausgegraut; Annahmen und was offen bleibt in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 19“). Abgenommen am 26.11.2026 zusammen mit Phase 20: „Ok so ich möchte das jz alles zusammengeführt wir die nächste Version als 0.9.1 Golden Beta Intern und Extern veröffentlicht wird“, auf den Plan dazu „Ja, starten“. Mit Phase 20 und dem Hotfix „App weiterempfehlen“ in `main` zusammengeführt (`29b323b`). Von Hand noch ungeprüft: CarPlay Simulator und StandBy.*

- **Vorher:** Die CarPlay-Ansichten des Vorschlags kommen in `design/prayer-times-prototype.html` (Ansicht „CarPlay“: Widgets links vom Dashboard, Dashboard, Hinweis, Live-Aktivität „klein“ in allen Größen und nach dem Wechsel, die kleinen Widgets mit und ohne Hintergrund, StandBy), angepasst an „Stil“. Spec v0.12 § 12, 34 Referenzbilder unter `design/screenshots/carplay/` (`scripts/capture-prototype cp-`).
- **Kleines Widget „Nächstes Gebet“:** Ohne Hintergrund (`showsWidgetContainerBackground` ist `false`, in StandBy und CarPlay) eine eigene Anordnung: Symbol und Gebet, Uhrzeit groß, „in …“, in der Verbotszeit „Verbotszeit bis …“, ohne Stadt (`SmallPrayerWidget(content:showsBackground:)`). Der Hintergrund ist entfernbar (`containerBackgroundRemovable(true)`).
- **Neues kleines Widget „Tagesbogen“** (`PrayerArcWidget`, Art `"PrayerArc"`, nur `systemSmall`): der Bogen `ARCS.cpw` (`DayArcMetrics.smallWidget`, `DayArcStyle.smallWidget`) mit Sonnenaufgang und Verbotszeiten, darin Gebet · Uhrzeit und Countdown, darunter die Stadt bzw. „Verbotszeit bis …“ (`SmallArcPrayerWidget`). Galerie: „Vaqt“ mit der Beschreibung `wArcDesc` in 16 Sprachen. Nach dem Test am iPhone Duo (25.11.2026, „Wie „Nächstes Gebet““): ohne Hintergrund dieselbe Anordnung wie „Nächstes Gebet“, in StandBy und CarPlay in der Galerie hinten (`disfavoredLocations`).
- **Live-Aktivität:** `supplementalActivityFamilies([.small])`; für `activityFamily == .small` die Ansicht `LiveActivitySmall` – die Zeichnung des Sperrbildschirm-Widgets in den Farben des Stils mit voller Deckkraft, in der Verbotszeit orange bzw. violett, Kopfzeile ab 90 pt Höhe, keine Knöpfe, nach dem Wechsel zwei Zeilen. Sperrbildschirm und Dynamic Island unverändert.
- **PrayerCore:** `WidgetTimeline.Surface` je Widget; das kleine Widget bekommt Einträge zu Beginn und Ende jeder Verbotszeit, der „Tagesbogen“ zusätzlich alle 10 Minuten (`smallArcStep`).
- **Katalog:** `-debugCatalog live` zeigt unten die Live-Aktivität „klein“ in vier Größen; neu `-debugCatalog carplay` mit den kleinen Widgets mit und ohne Hintergrund und „klein“ nach dem Wechsel. `scripts/compare-system cp40 … cp52w` legt sie neben die Tafeln.
- **Tests:** Zeitleiste je Widget (PrayerCore); Zeilen je Zustand mit und ohne Hintergrund, in der Verbotszeit, nach Rechtsschule, Kopfzeile je Höhe, nach dem Wechsel, Maße und Lage des Bogens wie im Prototyp, Farben, Lage im Katalog (DesignSystem, `CarPlayStandByTests`).
- **Prüfen:** `make build`, `make test`, `make compare-system STATES='cp40 cp41 cp50 cp51'`, im System `make harness SCRIPTS=scripts/ui-harness/scripts/phase-19-system.txt`. Von Hand: Device Hub › Device › „CarPlay Simulator“ (breit und Standard, hell und dunkel) und „Show Standby“; der Smart Stack einer Apple Watch.
- **Danach:** Abnahme durch den Nutzer (am 26.11.2026, oben). Die Apple Watch folgt in den Phasen 21 bis 23 laut Bauplan (`docs/vorschlaege/2026-11-24/bauplan-carplay-watch.md`, nicht im Repo; bis 26.11.2026 als 20 bis 22 – Phase 20 wurde das App-Icon).

## Phase 20 – App-Icon

*Grundlage: Spec v0.13 § 13 und der Vorschlag „Neues App-Icon“ vom 25./26.11.2026 (`docs/vorschlaege/2026-11-25/icon.md`, nicht im Repo; Prototyp https://claude.ai/artifact/FHC9umY9SGxcLaRibudgk9). Entschieden: Variante B (25.11.2026), Glas-Linse groß mit Glasrand auf dem oberen Punkt, Icon in der Grundfarbe, Bauweg Icon-Composer-Datei (26.11.2026). Go zum Bau am 26.11.2026 („bauen“). Aufbauend auf Phase 19 (`claude/phase-19`). Geplant erst nach dem Release am 29.11.2026; seit dem 26.11.2026 mit Phase 19 in der Golden Beta 0.9.1 (Build 7). Die Apple Watch rückt damit auf die Phasen 21 bis 23.*

*Gebaut am 26.11.2026 auf `claude/phase-20` (ab `claude/phase-19` = `3820e60`), 1143 Tests grün, im Simulator gegen `iphone/01`, `72`, `87` und `system/90`–`99`, `carplay/cp-40`–`52` abgeglichen, der Wechsel des Icons im System geprüft. Annahmen in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 20“). Abgenommen am 26.11.2026 zusammen mit Phase 19 (Wortlaut dort); mit Phase 19 und dem Hotfix „App weiterempfehlen“ in `main` zusammengeführt (`29b323b`). Am Gerät noch ungeprüft: die Prüfliste unten (sechs Darstellungen, Mitteilungen, Spotlight, iOS 26).*

- **Spec und Prototyp:** Spec v0.13 (§ 13 neu, § 6.9 erledigt, § 9.1 und § 11.7 ergänzt). Im Prototyp zeigt `APP_ICON` je Grundfarbe das helle und dunkle Bild aus `ictool`; `appIconImg()` wählt nach `S.accent` und `S.iconTint`. Unter Einstellungen › Stil eine eigene Gruppe mit dem Schalter „App-Icon in der Grundfarbe“ (`styleIconTint`, Fußnote `styleIconFooter`, Wortlaut gewählt am 26.11.2026), 16 Sprachen, die zwölf ab FR als KI-Entwurf.
- **Referenzbilder** neu aus dem Prototyp: `iphone/01-onboarding-1-welcome`, `72-settings-bottom` (je hell und dunkel), `87-settings-style*`, `system/91`–`99`; die übrigen per Pixelvergleich unverändert.
- **Icon:** `App/AppIcon.icon` (Petrol, B mit Glas-Linse) statt `AppIcon.appiconset`; 23 alternative Icons `App/AlternateIcons/AppIcon-<id>.icon` in `ASSETCATALOG_COMPILER_ALTERNATE_APPICON_NAMES`. XcodeGen 2.46 nimmt `.icon` als `wrapper.icon`, actool kompiliert alle. Paket: Release-Archiv vorher 9,2 MB, nachher 96 MB, auf dem iPhone rund 55 MB (Entscheidung „Alle 24 behalten“, 26.11.2026); `ASSETCATALOG_COMPILER_OPTIMIZATION: space`.
- **`AppMark`:** je Grundfarbe ein Bildsatz hell und dunkel (360 px, `scripts/app-mark` mit `ictool`), gewählt nach Grundfarbe und Schalter (`AppStyle.appIconAccent`, `AccentStore.iconAccent`), auch in Widgets und Live-Aktivität.
- **Wechsel des Icons:** `AppIconSwitcher` (Features) ruft `setAlternateIconName` beim Verlassen der Seite Stil, nur wenn sich der Name ändert; `nil` bei Petrol oder Schalter aus. Im Hintergrund lehnt iOS ab; entschieden am 26.11.2026 („Beim nächsten Öffnen“): Verlässt man die App von Stil aus, wechselt das Icon, sobald sie wieder vorn ist und Stil nicht offen. Ohne `supportsAlternateIcons` ist der Schalter ausgeblendet.
- **Prüfen:** `make build`, `make test` (mit `make check-icons`), `make check-strings`, `make compare-settings STATES='01 72 87'` (vorher `iphone-71-72-settings.txt` mit `OUT=screenshots-out/phase-7`), `make compare-system`, `make archive`; im System `make harness SCRIPTS='scripts/ui-harness/scripts/phase-20-icon.txt scripts/ui-harness/scripts/phase-20-icon-background.txt'`. Am Gerät die Prüfliste unten.
- **Am Gerät (Schritt 6, Prüfliste für den Nutzer):**
  1. Home-Bildschirm in allen sechs Darstellungen (Bearbeiten › Anpassen: Standard, Dunkel, Klar hell/dunkel, Getönt hell/dunkel): Glas-Linse oben, Bogen in Petrol, dunkel echtes Schwarz.
  2. Sperrbildschirm mit Live-Aktivität (`-debugLiveActivity`), Widget „Live“, eine Mitteilung (`-debugNotifications`): Icon im Kopf und in der Mitteilung.
  3. Einstellungen › Stil: Grundfarbe wechseln, mehrmals antippen, dann zurück – der Hinweis von iOS kommt genau einmal; Home-Bildschirm, Live-Aktivität und Widget in der neuen Farbe.
  4. Auf der Seite Stil eine Farbe wählen und die App mit einer Wischgeste verlassen: Das Icon bleibt zunächst; beim nächsten Öffnen der App kommt der Hinweis, danach steht das neue Icon auf dem Home-Bildschirm.
  5. Schalter aus → Icon wieder Petrol, `AppMark` (Tagline unten in den Einstellungen) ebenfalls; „Standard wiederherstellen“ → Petrol und Schalter an.
  6. Wenn möglich ein Gerät mit iOS 26 (rendert flacher).
  7. Nach dem nächsten Upload: das Icon des Builds in App Store Connect und TestFlight (immer Petrol). Bei Build 0.9.1 (7) zeigt die Liste der Builds in App Store Connect das neue helle Icon mit dem Bogen in Petrol (nur klein angesehen); in der TestFlight-App noch offen.
- **Außerhalb des Codes, nur mit Go (Schritt 7):** In TestFlight „Was testen“ und Beta-Beschreibung das Icon nicht mehr „vorläufig“ nennen (`docs/APP-STORE.md`); das Vorschauvideo (`~/Developer/NamazVakti-Video`) prüfen. Die TestFlight-Texte sind seit Build 0.9.1 (7) angepasst (26.11.2026, mit dem Go des Nutzers); das Vorschauvideo ist offen.

**Nachtrag zu Phase 20: eigene Symbole statt SF Symbols** (*Spec v0.14 § 13.1. Apple verbietet SF Symbols und „substantially or confusingly similar images“ in App-Icons und Logos (Xcode and Apple SDKs Agreement § 2.10). Der Nutzer wählte am 26.11.2026 aus drei Prototyp-Fassungen „Vertraut“ („Vertraut besser“; Artifact https://claude.ai/artifact/FHC9umY9SGxcLaRibudgk9, Version 7, Ansicht „Eigene Symbole“) und gab das Go zum Bau vor dem Release („Jetzt, vor dem Release (Empfohlen)“). Gebaut am 26.11.2026 auf `claude/icon-eigene-symbole-a31f4c` (ab `main` = `2ea2f7c`), 1144 Tests grün (PrayerCore 505, DesignSystem 274, Features 365; wie vorher, keine neuen Tests nötig). Abgenommen am 26.11.2026: „Ja, Build 8“ auf die Frage, ob der Zweig nach `main` kommt und Build 8 an „Intern“ hochgeladen wird; seitdem per Fast-Forward in `main` (`fdbffd1`). Am iPhone Duo angesehen (das neue Icon kam erst nach einem Neustart, iOS speichert Icons zwischen); die übrigen Punkte der Prüfliste unten hat der Nutzer nicht einzeln bestätigt. Daraus Build 0.9.1 (8): bei „Intern“, für „Extern“ statt Build 7 zur Beta-App-Prüfung eingereicht („Build 8 statt 7“).*)

- **Icons:** `App/AppIcon.icon` und die 23 `App/AlternateIcons/AppIcon-<id>.icon` ganz ersetzt durch `docs/vorschlaege/2026-11-25/icons/Eigene-Symbole-Vertraut/` (nicht im Repo; erzeugt von `build_icon.py` mit `eigene_symbole.py`), mit `diff -r` bitgleich. Je Paket sind die drei PNG-Masken (`sym-begun.png`, `sym-next.png`, `glas-symbol.png`) weg, dafür SVG-Ebenen; in `icon.json` ändern sich nur diese drei Namen. Namen, `project.yml` und alles andere am Icon (B, Glas-Linse, Farben) bleiben.
- **`AppMark`:** `scripts/app-mark` hat die 48 Bilder neu gerendert; `make check-icons` in Ordnung.
- **Prototyp:** nur die 24 Bildpaare in `APP_ICON` neu (240 px aus `ictool`). **Spec v0.14:** § 13.1 (Symbole, Begründung), § 13.3 (`AppMark` als Logo), § 13.4, § 2 (SF Symbols nur in der Oberfläche), Changelog.
- **Referenzbilder** neu: `iphone/01`, `72` (je hell und dunkel), `87*`, `system/91`–`99`, `carplay/cp-21`, `cp-40`–`cp-43`; die übrigen per Pixelvergleich gleich.
- **Geprüft:** `make build` ohne Warnungen, `make test` grün (1144), `make check-strings` aktuell, `make check-icons` in Ordnung (24 Grundfarben); `make compare-settings STATES='01 72 87'` (vorher `iphone-71-72-settings.txt` mit `OUT=screenshots-out/phase-7`) und `WAIT=5 make compare-system` stimmen wie in Phase 20 (`docs/REFERENCE-CHECK.md`); `make archive` mit `scripts/check-archive` in Ordnung (23 alternative Icons); im System `make harness SCRIPTS='scripts/ui-harness/scripts/phase-20-icon.txt'`: ein Hinweis beim Verlassen von Stil, Home-Bildschirm grün mit den eigenen Symbolen, danach wieder Petrol. Stolperstein: Der erste Testlauf hing wie in Phase 20 beim ersten Bildtest (Simulator ohne Bildschirm, „Class: Unknown“); Simulator neu gestartet, dann grün.
- **Paketgröße:** Release-Archiv ohne Signatur, verglichen mit dem Archiv von Build 0.9.1 (7): App 96,6 → 95,6 MB, `Assets.car` 85,0 → 84,2 MB, gezippt 88,9 → 88,2 MB (MiB). Die SVG-Ebenen sind kleiner als die PNG-Masken; die fertigen 1024er-Bilder von actool bleiben gleich groß.
- **Am Gerät (Prüfliste für den Nutzer, etwa 15 Minuten):**
  1. Home-Bildschirm in allen sechs Darstellungen (Bearbeiten › Anpassen: Standard, Dunkel, Klar hell und dunkel, Getönt hell und dunkel): fünf eigene Symbole – Fadschr halbe Sonne auf der Linie mit fünf spitzen Strahlen, Dhuhr Sonne mit acht langen Strahlen, Asr unter der Glas-Linse kleinere Sonne mit acht kurzen Strahlen, Maghrib halbe Sonne mit Spiegelung, Ischa Sichel mit zwei runden Sternen. Keine Ringe, keine Pfeile, keine Funkelsterne; dunkel echtes Schwarz.
  2. Eine andere Grundfarbe (zum Beispiel Orange) unter Einstellungen › Stil wählen und die Seite verlassen: Hinweis von iOS mit dem neuen Icon, auf dem Home-Bildschirm dieselben Symbole in Orange. Danach zurück auf Petrol.
  3. Onboarding (`-debugOnboarding 1`, oder App neu installieren): großes Icon (120 pt) mit den neuen Symbolen, hell und dunkel; unten in den Einstellungen das kleine Icon über der Tagline.
  4. Live-Aktivität (`-debugLiveActivity`) auf dem Sperrbildschirm und in der Dynamic Island, Widget „Live“: `AppMark` im Kopf mit den neuen Symbolen (bei 16 pt nur als Form zu erkennen).
  5. Nach dem Upload von Build 8: das Icon in App Store Connect und in der TestFlight-App (immer Petrol). Im Archiv von Build 8 geprüft: das Icon hat die eigenen Symbole und unterscheidet sich von Build 7; in App Store Connect und in der TestFlight-App noch nicht angesehen.

## Phase 21 – Apple Watch, die App

*Grundlage: Spec v0.15 § 14 und die Ansicht „Apple Watch“ des Prototyps, aus dem Vorschlag „CarPlay und Apple Watch“ vom 24.11.2026 (Prototyp https://claude.ai/artifact/UFPJkRBD6A5hXzseS1G8cZ, nur die App). Bauplan freigegeben am 25.11.2026 (`docs/vorschlaege/2026-11-24/bauplan-carplay-watch.md`, nicht im Repo): keine eigene CarPlay-App, die Uhr rechnet selbst, Qibla mit Kompass, Mitteilungen nur vom iPhone, die Grundfarbe aus „Stil“ gilt auch auf der Uhr, die Uhr in den Phasen 21 bis 23 nacheinander. Go zum Bau am 01.12.2026 („Jetzt starten“). Vorher mit dem Ja des Nutzers („Laden, Symbole löschen“) die 12 GB Symbole des iPhone 18 Pro gelöscht und die watchOS-27.2-Laufzeit installiert.*

*Gebaut am 01.12.2026 auf `claude/phase-21-watch-1dec56` (ab `main` = `59e08b7`): `b96f2a9` (Prototyp, Spec, Referenzbilder, Texte), `d1e838e` (App), danach die Doku. `make test` grün: 1161 Tests auf dem iPhone-Simulator (PrayerCore 505, DesignSystem 287, Features 369; vorher 1144), 13 auf dem Simulator der Uhr, dazu PrayerCore (505) auch auf watchOS. Im Simulator der Uhr gegen alle 13 Referenzbilder abgeglichen, der Abgleich mit dem gekoppelten iPhone geprüft (`docs/REFERENCE-CHECK.md`). Annahmen in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 21“). Abgenommen am 01.12.2026: „Abnehmen“, nachdem der Nutzer die App im Simulator der Uhr angesehen hatte („Erst ansehen“). Auf sein Wort („Ja, nach main“) am selben Abend per Fast-Forward in `main` gebracht und später am Abend zusammen mit Phase 24 gepusht („Ja, pushen“). Komplikationen und Smart Stack folgen in Phase 22, Feinschliff, Gerät und App Store in Phase 23.*

- **Vorher:** Ansicht „Apple Watch“ im Prototyp (Seiten „Jetzt“, „Heute“, „Qibla“ und neu die Seite ohne Stand vom iPhone), angepasst an Stil, Rechtsschule und den Kopf, den watchOS 26 wirklich zeichnet (im Simulator gemessen). Spec v0.15 § 14, 13 Referenzbilder unter `design/screenshots/watch/` (`scripts/capture-prototype w-`), `INDEX.md`. Drei neue Texte in 16 Sprachen (`watchFromIphone`, `watchHoldFlat`, `watchOpenIphone`), die 13 ab ES als KI-Entwurf.
- **Projekt:** Target `GebetszeitenWatch` (watchOS 26, `$(APP_BUNDLE_ID).watchkitapp`, Quellen in `Watch/`), von der iPhone-App eingebettet („Embed Watch Content“), nur mit ihr installierbar (`WKRunsIndependentlyOfCompanionApp` aus). App Group auf der Uhr mit derselben Kennung. Icon: `App/AppIcon.icon` (rund). Test-Target `GebetszeitenWatchTests`, Schema `GebetszeitenWatch` (testet auch `PrayerCoreTests` auf watchOS).
- **Pakete:** `PrayerCore` und `DesignSystem` bauen auch für watchOS. Ausgeklammert mit `#if os(iOS)`: ActivityKit, die Systemfarben von UIKit (auf der Uhr feste dunkle Werte aus dem Prototyp), die senkrechte Leiste und der Falz des Duo, vier iPhone-Modifikatoren (`Controls/PlatformModifiers.swift`). Ein eigenes Paket `DesignCore` war nicht nötig. `DebugClock.clock(day:time:timeZone:)` teilen iPhone und Uhr.
- **Abgleich:** `WatchSync` (`Features/Outside/`) schickt bei jeder Veröffentlichung der Widgets denselben `WidgetState` per `updateApplicationContext`, nur wenn er sich geändert hat und die Uhr ihn annehmen kann; mit den Aktivierungs-Methoden für mehrere Uhren. `CombinedWidgetPublisher` schickt an App Group und Uhr. Format: `WatchContext` (DesignSystem).
- **Auf der Uhr:** `WatchStore` (Stand annehmen, in der App Group speichern, rechnen über `WatchDay`), `WatchConnection` (WatchConnectivity), `WatchHeadingSource` (Kompass), `WatchLaunchOptions` (Debug). Seiten `WatchNowPage`, `WatchTodayPage`, `WatchQiblaPage`, `WatchNoStatePage` in einem `TabView` mit `.verticalPage`; Titel als Eintrag der Werkzeugleiste in der Grundfarbe; Countdown mit `Text(timerInterval:)`, Takt jede volle Minute der App-Uhr; Haptik beim Ausrichten. `DayArcStyle.watch` (`ARCS.wapp`), `WatchCompass` (`wDialSVG`), `WatchMetrics` im DesignSystem.
- **Debug:** wie in der App (`-debugFixtureTimes`, `-debugDate`, `-debugTime`, `-debugCity`, `-debugHighLatitude`, `-debugMadhab`, `-debugAccent`, `-debugQiblaHeading`), dazu `-debugTab now|today|qibla`, `-debugNoState`, `-debugNoCompass`.
- **Tests:** Stand kodieren und wieder lesen, ältere Stände, dieselben Zeiten, Phasen und Verbotszeiten wie die Zeiten-Seite des iPhones (drei Städte, vier Rechtsschulen, sechs Uhrzeiten), Zeitzone des Ortes, Texte, Takt, Maße (DesignSystem, `WatchTests`); `WatchSync` (Features, `WatchSyncTests`); `WatchStore` und die Debug-Argumente auf der Uhr (`GebetszeitenWatchTests`); PrayerCore auf watchOS.
- **Prüfen:** `make build`, `make test` (iPhone, dann Uhr), `make check-strings`, `make compare-watch` (Apple Watch Series 12, 46 mm, gekoppelt mit dem iPhone 18 Pro), der Abgleich mit dem gekoppelten iPhone-Simulator. Was sich im Simulator nicht prüfen lässt, steht in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 21“).
- **Danach:** Abgenommen und in `main` (am 01.12.2026, oben). Phase 24 (Unterstützen mit Zahlung) baut parallel und holt sich `main` jetzt. Phase 22 (Komplikationen und Smart Stack) in eigener Sitzung.

## Phase 24 – Unterstützen mit Zahlung

*Grundlage: Spec v0.16 § 15 und der Prototyp, aus den Vorschlägen vom 24.11.2026 (Prototyp https://claude.ai/artifact/QM1rUzWc24rMfSZDs9NmaB, Version 6 am 01.12.2026 „Passt so“, goldenes Icon Entwurf A) und dem Plan „Phase 24“ (freigegeben am 01.12.2026, „Freigeben, Vertrag noch nicht“). Die Regel des Nutzers vom 24.11.2026 – nichts in die App, bevor der Vertrag mit Apple steht und der Plan freigegeben ist – ist mit „Vertrag abgeschickt“ am 01.12.2026 erfüllt. Entscheidungen in `docs/OPEN-QUESTIONS.md` („Unterstützen mit Zahlung“). Parallel zu Phase 21 gebaut; nach deren Abnahme `main` (`0f5c455`) per Rebase nachgezogen, deshalb Spec v0.16 statt v0.15 (Phase 21 belegt v0.15 und § 14).*

*Gebaut am 01.12.2026 auf `claude/phase-24-unterstuetzen-f2635d` (ab `main` = `0f5c455`). Annahmen in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 24“), Abgleich in `docs/REFERENCE-CHECK.md`. **Abgenommen am 01.12.2026:** „Abnehmen“, nachdem der Nutzer die App im Simulator angesehen hatte („Erst ansehen“: Live-Ansicht, Mock-Preise, Erinnerung, Kauf, Abo, goldenes Icon). Auf sein Wort („Ja, nach main“) am selben Abend per Fast-Forward in `main` gebracht und auf „Ja, pushen“ zusammen mit Phase 21 gepusht. Nicht in dieser Phase: Version 1.0 (9), Upload, Store-Eintrag und Einreichung (eigene Sitzung) und das Anlegen der Produkte in App Store Connect (Skript, erst nach dem Go des Nutzers).*

- **Spec und Prototyp:** Spec v0.16 § 15 (Seite, Käufe, Dank, Erinnerung, Wortwahl), § 9.9 ersetzt, § 11.1 (Rechte der Übersetzungen erledigt). Im Prototyp die Seite `support()` mit allen Zuständen, Abzeichen, Herz, Erinnerung, Schalter „Goldenes App-Icon“, `SUP_ICON`; Sprungziele im Panel („Phase 24“). 38 neue Texte in 16 Sprachen, sieben geändert („kostenlos“ statt „gemeinnützig“), `supportSoon` und `supportSoonBody` entfernt (488 Schlüssel). Erzeugt mit `docs/vorschlaege/2026-12-01/build_phase24.py --design` (nicht im Repo) auf dem Prototyp von `main`.
- **Referenzbilder** neu: `iphone/28-home-support-reminder`, `29-home-supporter`, `72-settings-bottom-supporter`, `83-settings-support-*` (19 Zustände), `87-settings-style-supporter`; wegen „kostenlos“ neu `01`, `06`, `72`, `83` (je hell und dunkel). `scripts/capture-prototype.mjs` kennt die Zustände.
- **PrayerCore** (`Support/`): `SupportProducts` (49 IDs mit dem Betrag in Cent, das Abo, Start 2,99 €), `SupportLadder` (die Stufen, die der App Store liefert, Minus und Plus, Start mit Rückfall), `SupportPhase` und `SupportEvent` (Zustände der Seite als reine Funktion), `SupportSubscription`, `SupportReminder` (10 Tage, 180 Tage nach einer Zahlung, nie mit Abo), `SupportFixture` (Mock-Preise). `AppStyle.supporterIcon` und `AppIconName.supporter`; das goldene Icon zählt nicht zum Stil („Standard wiederherstellen“ lässt es stehen).
- **Icon:** `App/AlternateIcons/AppIcon-supporter.icon` (Entwurf A, 24. alternatives Icon), Bildsatz `AppMark-supporter` (`scripts/app-mark`), `AccentStore.iconArt`.
- **DesignSystem:** `SupportPriceButton`, `SupportOnceRow`, `SupportNoteCard`, `SupportLinksFooter`, `SupporterBadge`, `SupporterHeartButton` und `SupporterHeart`, `SupportReminderBanner`, `ListLinkLabel`; `StepperPill` schmal und mit Halten; Gold in der Palette (die Schrift des Abzeichens hell 8 % dunkler, siehe Annahmen).
- **Features:** `SupportStore` und `SupportBackend` (`Support/`: StoreKit 2 und Mock-Preise), die Seite `Settings/SupportPage.swift`, das Herz in der oberen Leiste (auch senkrecht auf dem Duo), die Erinnerung auf der Zeiten-Seite, das Abzeichen an der Zeile, der Schalter unter Stil, der Rückfall des Icons nach dem Ende des Abos (`AppIconPlanning`), `-debugSupport`. Der Store entsteht in `RootView` und hört ab dem Start auf den App Store.
- **App:** `App/Support.storekit` (50 Produkte, Storefront Deutschland) im Schema, nicht im Paket; Links zur Datenschutzerklärung (`PRIVACY_POLICY_URL`, `PRIVACY_POLICY_URL_DE`) und zu Apples Standard-EULA.
- **Skript für App Store Connect:** `scripts/asc-support-products` – ohne Argumente der Plan (ohne Schlüssel, ohne Netz), `status` liest, `create --yes` legt an (Schlüssel des Nutzers über `ASC_KEY_PATH` außerhalb des Repos). Angelegt ist nichts; `status` und `create` sind ungeprüft, bis es den Schlüssel gibt.
- **Vers-Lizenzen** (eigener Commit): die Zusage von Tanzil und den Rechteinhabern in THIRD-PARTY, OPEN-QUESTIONS, Spec § 11.1 und auf der Lizenzseite; Indonesisch mit QuranEnc 1.0.1.
- **Doku:** `docs/APP-STORE.md` („In-App-Käufe“, App-Datenschutz), `docs/DATENSCHUTZ.md` und `docs/PRIVACY.md` (Abschnitt „Unterstützen“), README, `CLAUDE.md`.
- **Prüfen:** `make build` ohne Warnungen, `make test` (iPhone und Uhr, mit `check-strings` und `check-icons`); im Simulator die Zustände neben die Referenzen gelegt; im System `make harness SCRIPTS='scripts/ui-harness/scripts/phase-24-support.txt scripts/ui-harness/scripts/phase-24-icon.txt'` (Abzeichen, Herz, Plus, Kauf mit Mock-Preis, Erinnerung, das goldene Icon auf dem Home-Bildschirm und sein Rückfall nach dem Ende des Abos).
- **Am Gerät (Prüfliste für den Nutzer, sobald der Vertrag aktiv ist und die Produkte angelegt sind):**
  1. Mit einem Sandbox-Account (selbst anmelden): einmalig kaufen (Dank), abbrechen (nichts passiert), monatlich abschließen (Abzeichen, Herz, Schalter unter Stil).
  2. „Goldenes App-Icon verwenden“ im Dank und den Schalter unter Stil: Hinweis von iOS, goldenes Icon in allen sechs Darstellungen des Home-Bildschirms.
  3. Abo in den Einstellungen von iOS kündigen: „endet am …“; nach dem Ablauf (in der Sandbox Minuten) beim nächsten Öffnen wieder das Icon der Grundfarbe, Herz und Abzeichen weg.
  4. „Käufe wiederherstellen“ auf einem zweiten Gerät mit demselben Account.
  5. Die Erinnerung: nie mit Abo; ohne Abo frühestens 10 Tage nach dem ersten Start (zum Ansehen `-debugSupport reminder`).

## Phase 25 – Impressum

*Grundlage: Spec v0.17 § 16 und der Prototyp (Panel „Phase 25“), aus der Recherche vom 01.12.2026 in der Hauptsitzung (`docs/vorschlaege/2026-12-01/impressum.md`, nicht im Repo). Mit den Käufen ab 1.0 braucht Vaqt ein Impressum nach § 5 DDG. Entscheidungen des Nutzers in `docs/OPEN-QUESTIONS.md` („Impressum“): die Wohnanschrift, eine eigene Telefonnummer, keine USt-IdNr. oder W-IdNr., die Datenschutzerklärung bleibt bei Name und E-Mail, eine eigene kleine Phase vor dem Release. Go zum Bau am 01.12.2026 („Go, so bauen“), nachdem Prototyp, Spec und Referenzbilder standen (`68b6651`).*

*Gebaut am 01.12.2026 auf `claude/intelligent-mcnulty-440f78` (ab `main` = `fc37785`): `68b6651` (Prototyp, Spec, Referenzbilder), `f9d8289` (`docs/IMPRESSUM.md`, eigener Commit, damit die Seite auch allein nach `main` kann), danach App und Doku. `make test` grün: auf dem iPhone-Simulator 1217 (PrayerCore 523, DesignSystem 307, Features 387; vorher 1210), auf dem Simulator der Uhr 13 und PrayerCore noch einmal (523); `make check-strings` und `make check-icons` in Ordnung, `make build` ohne Warnungen. Im Simulator neben die Referenzbilder gelegt, auch dunkel, Arabisch und große Schrift (`docs/REFERENCE-CHECK.md`); Annahmen in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 25“). **Abgenommen am 01.12.2026:** „Abnehmen“, auf die Bilder von App und Referenz nebeneinander (Impressum, Einstellungen unten, Arabisch, große Schrift). Auf sein Wort („Ja, nach main“) am selben Abend per Fast-Forward in `main` gebracht und auf „Ja, pushen“ gepusht; damit ist `docs/IMPRESSUM.md` online.*

- **Spec und Prototyp:** Spec v0.17 § 16. Im Prototyp die Zeile „Impressum“ unter „Über“ nach „Datenschutz“, `PAGES.imprint`, die Angaben in `IMPRINT` (nicht in `T`), der Text `imprint` in 16 Sprachen (ab FR Entwurf), Sprungziele im Panel („Phase 25“). Referenzbilder: neu `iphone/89-settings-imprint` (+ `-dark`), neu aufgenommen `72-settings-bottom` und `72-settings-bottom-supporter` (je hell und dunkel); alle 175 Zustände alt gegen neu verglichen, sonst nur Rauschen.
- **DesignSystem:** `Settings/Imprint.swift` (die Angaben auf Deutsch, `mailto:` und `tel:`, Sprache für VoiceOver), `LinkValueRow` (Titel, Wert in Akzent, die ganze Zeile ein Link), `ListSectionHeader` auch mit `AttributedString`, `String.isolatedLeftToRight` (`Tokens/Bidi.swift`). `make strings`: 489 Schlüssel.
- **Features:** `SettingsRoute.imprint`, die Zeile zwischen „Datenschutz“ und „Lizenzen“ (von jedem Tab zwei Schritte), `ImprintPage` (zwei Gruppen, die Anschrift auswählbar, von rechts nach links jede Zeile isoliert); `-debugTab imprint`.
- **Tests:** `ImprintTests` (Angaben, Links, kein Platzhalter, Sprache, Isolierung, Höhe der Link-Zeile), `L10nTests` (489 Schlüssel), `LaunchOptionsTests` und `AppEnvironmentTests` mit `imprint`.
- **Im Netz:** `docs/IMPRESSUM.md`, die Support-URL der App-Store-Seite; `docs/APP-STORE.md` („Impressum und Support-URL“: Support-URL, Zeile in der Beschreibung auf Deutsch und Englisch, Händlerangaben).
- **Doku:** `docs/OPEN-QUESTIONS.md` („Impressum“, „Vor dem App Store“, „Annahmen in Phase 25“), `docs/REFERENCE-CHECK.md`, `CLAUDE.md` und README (`-debugTab … imprint`, Spec v0.17), `scripts/compare-settings` (89), UI-Skript `scripts/ui-harness/scripts/phase-25-imprint.txt`.
- **Prüfen:** `make build`, `make test` (iPhone und Uhr, mit `check-strings` und `check-icons`), `scripts/compare-settings 89`, das UI-Skript (Zeile ganz unten in den Einstellungen, antippen öffnet die Seite; Baum und Prüfung der Bedienungshilfen; Arabisch), dunkel und große Schrift im Simulator.
- **Nach der Abnahme:** in `main` und gepusht (oben); mit dem Release in App Store Connect die Support-URL und die Zeile in der Beschreibung eintragen. Apples Händlerangaben mit derselben Anschrift trägt der Nutzer selbst ein.

## Phase 26 – Unterstützung in 1.0 ausgeblendet

*Grundlage: Spec v0.18 § 15.6 und der Prototyp (Panel „Phase 26“). Entscheidung des Nutzers am 08.12.2026: 1.0 ohne Käufe, die Unterstützung kommt später. Plan „Phase 26“ per Auswahl freigegeben am 08.12.2026 („Swift-Konstante“, Text A, „App weiterempfehlen“ fällt mit weg, „Go, so bauen“); Entscheidungen in `docs/OPEN-QUESTIONS.md` („1.0 ohne Käufe“). Nicht in dieser Phase: Version 1.0 (9), `APP_STORE_URL`, Upload und Store-Eintrag (eigene Sitzung); Produkte in App Store Connect werden für 1.0 nicht angelegt, den Händlerstatus „kein Händler“ trägt der Nutzer selbst ein.*

*Gebaut am 08.12.2026 auf `claude/eager-euclid-0f6029` (ab `main` = `475f141`): `4e043a1` (Spec, Prototyp, Texte, Referenzbilder), `d278a29` (Features), `d325f20` (Tests), danach die Doku; Teil B (Zeile „Website“, Nachtrag am 08./09.12.2026) in `9722f2b` (Prototyp, Spec § 17, Texte, Referenzbilder) und `e27f5ba` (App); Teil C (Instagram, ohne „Quellcode“, mail@vaqt.online, 12.12.2026) in `fafc2de` (Prototyp, Spec, Texte, Bilder, DesignSystem) und `afe6162` (App), danach Doku. `make test` grün: auf dem iPhone-Simulator 1224 (PrayerCore 523, DesignSystem 308, Features 393; vorher 1217), auf dem Simulator der Uhr 13 und PrayerCore noch einmal (523); `make check-strings` und `make check-icons` in Ordnung, `make build` und der Release-Build ohne Warnungen. Im Simulator neben die Referenzbilder gelegt und den Release-Build geprüft: nichts von der Unterstützung zu sehen, keine Anfrage an StoreKit (`docs/REFERENCE-CHECK.md`); Annahmen in `docs/OPEN-QUESTIONS.md` („Annahmen in Phase 26“). **Abgenommen am 14.12.2026** („Abnehmen“) mit den Teilen A bis E und dem Nachtrag zu C (`c7d4307`); am selben Tag per Fast-Forward in `main` (`06946b0`, „Ja, nach main“), darauf Release 1.0 (9) (`ec514c5`).*

- **Ziel:** Ein Schalter blendet die Unterstützung von Phase 24 vollständig aus; später genügt eine Zeile, um sie wieder einzuschalten. Der Code von Phase 24 bleibt mit seinen Tests.
- **Spec und Prototyp:** Spec v0.18 § 15.6 (dazu Leitplanke, § 9.9, Kopf von § 15, Changelog). Im Prototyp `S.supportOn` (Start aus, Schalter im Panel „Phase 26“); Zeile, Erinnerung, Herz, Abzeichen, Gold und der Text von Schritt 5 hängen daran, die Sprünge von „Phase 24“ schalten ihn ein. Neuer Text `ob4BodyNoSupport` in 16 Sprachen (ab FR Entwurf), `make strings`: 490 Schlüssel.
- **Referenzbilder** neu: `iphone/06-onboarding-5-free`, `72-settings-bottom` (je hell und dunkel) und `71-settings-middle`. Die Bilder der Unterstützung entstehen in `scripts/capture-prototype.mjs` mit `sup` (`supportOn: true`) und sind gleich geblieben; alle 177 Zustände alt gegen neu verglichen.
- **Features:** `Support/SupportAvailability.swift` mit `isOffered = false` – der Schalter. `AppEnvironment.support` ist optional (`.live` nur mit Schalter), `RootView` erzeugt den `SupportStore` nur dann und ruft `start()` nur dann auf (sonst kein StoreKit). Die Einstellungen zeigen die Gruppe „Vaqt unterstützen“ nur mit Store, die Route `.support` ohne Store eine leere Seite statt eines Absturzes; Erinnerung, Herz, Abzeichen und Schalter „Goldenes App-Icon“ fehlen ohne Store ohnehin. Das Onboarding wählt den Text von Schritt 5 nach dem Store (`OnboardingView.freeMessage`). `AppIconPlanning` schaltet ein gespeichertes goldenes Icon ohne Store aus.
- **DEBUG:** Ohne `-debugSupport` gilt der Schalter, auch mit `-debugFixtureTimes` – Aufnahmen sehen aus wie 1.0. `-debugSupport` und `-debugTab support` schalten die Unterstützung ein (Mock-Preise; `-debugTab support` ohne Mock-Zeiten der App Store wie bisher). Kein neues Startargument.
- **Tests:** `SupportAvailabilityTests` (App, Previews und Debug-Start folgen dem Schalter in beiden Stellungen, `-debugSupport` und `-debugTab support` schalten ein, Text von Schritt 5), `L10nTests` (490 Schlüssel; ohne Unterstützung nennt der Text in keiner Sprache „›“), `SupportStoreTests` angepasst (Gold aus ohne Unterstützung).
- **UI-Skripte:** `scripts/ui-harness/scripts/phase-26-no-support.txt` (Debug: Einstellungen, Stil, Zeiten-Seite, Onboarding, Gegenprobe mit `-debugSupport`) und `phase-26-release.txt` (der Release-Build nach dem Installieren: Onboarding, Zeiten-Seite, Einstellungen).
- **Doku:** `docs/OPEN-QUESTIONS.md` („1.0 ohne Käufe“, „Vor dem App Store“, „Annahmen in Phase 26“), `docs/APP-STORE.md` (1.0 ohne In-App-Käufe, „kein Händler“, Store-Texte ohne Unterstützung, Produkte nicht anlegen), `docs/REFERENCE-CHECK.md`, `CLAUDE.md` und README. `docs/DATENSCHUTZ.md`, `docs/PRIVACY.md` und das Impressum bleiben unverändert.
- **Teil B – Zeile „Website“** (Spec § 17, Wunsch des Nutzers über die Hauptsitzung am 08.12.2026, Platz und Go am 09.12.2026): erste Zeile unter Einstellungen › Über, über „Quellcode“, mit `vaqt.online` als Untertitel und Pfeil; öffnet `https://vaqt.online`. Die Adresse kommt aus `WEBSITE_URL` in project.yml (Info.plist `WebsiteURL`, `AppInfo.websiteURL`, `SettingsModel.websiteURL`); ohne Adresse keine Zeile. Text `website` in 16 Sprachen (491 Schlüssel). Kein Wort zu Unterstützen oder Bezahlen (Regel 3.1.1); das Unterstützen über die Website entscheidet der Nutzer später. Referenzbilder neu: `71-settings-middle`, `72-settings-bottom` und `72-settings-bottom-supporter` (je hell und dunkel). Marketing-URL in `docs/APP-STORE.md`. UI-Skript `phase-26-website.txt` (Zeile, Antippen öffnet Safari mit vaqt.online, Arabisch).
- **Teil C – Instagram, ohne „Quellcode“, mail@vaqt.online** (Wünsche des Nutzers vom 12.12.2026, über die Hauptsitzung und per Auswahl; Go am 12.12.2026): unter „Über“ nach „Website“ die Zeile „Instagram“ mit `@vaqt.online` (`INSTAGRAM_URL`, Titel `instagram` = Markenname in 16 Sprachen, Untertitel aus der URL; nur ein Link, kein SDK, kein Logo). Die Zeile „Quellcode – Open Source auf GitHub“ entfällt samt `SOURCE_CODE_URL`, `AppInfo.sourceCodeURL`, `SettingsModel.sourceCodeURL` und den Texten `source`, `sourceSub`, `linkToast` (489 Schlüssel); der Debug-Katalog zeigt die Website. mail@vaqt.online statt vaqt@m-yilmaz.com in `Imprint`, Prototyp (`IMPRINT`), Spec § 16.3, `docs/IMPRESSUM.md`, `docs/DATENSCHUTZ.md` und `docs/PRIVACY.md` (dort „Teilen und Links“ mit Website und Instagram statt Quellcode, Stand 12.12.2026). `scripts/check-archive` prüft `WebsiteURL` und `InstagramURL`. Referenzbilder neu: `71`, `72`, `72-supporter`, `89` (je hell und dunkel, `71` nur hell). UI-Skripte `phase-26-website.txt` (mit Instagram) und `phase-26-imprint-ax.txt`. Nachtrag (13.12.2026): Impressum und Datenschutzerklärung ab dem Release auf vaqt.online (`https://vaqt.online/impressum`, `https://vaqt.online/datenschutz`, `https://vaqt.online/privacy`; entschieden am 12.12.2026) – in project.yml, im Rückfall der App und in `docs/APP-STORE.md`; die Seiten müssen vor dem Release online sein (`docs/OPEN-QUESTIONS.md`, „Vor dem App Store“).
- **Teil D – Unterstützen ohne Geld** (Wünsche des Nutzers vom 09. und 12.12.2026: „So etwas minimal Liebevolles muss da rein“, das Herz „sehr dezent“; Go am 13.12.2026 „Ja, D auch“): `dca3ea4` (Prototyp, Spec § 15.6 und § 17, Texte, Referenzbilder), `e690034` (App), `51dca98` (Instagram-Logo von Meta). In 1.0 die Seite „Unterstützen“ ohne Geld (`SupportFreePage`: Dank, „App weiterempfehlen“, „Mehr von Vaqt“ mit Website und Instagram samt Logos, Dank), die Zeile „Vaqt unterstützen“ wieder in den Einstellungen (Zusatz zum Teilen), „Über“ ohne Website und Instagram, oben links das schlichte Herz (`PlainHeartButton`: ohne Kreis, hell weiß, dunkel schwarz, leicht pochend, `TopBarHeart`). Mit Käufen bleibt Phase 24, „Mehr von Vaqt“ steht dann unter „App weiterempfehlen“. Fünf neue Texte (494 Schlüssel). `make test` grün: iPhone 1226 (Features 394), Uhr 13 + PrayerCore 523. Im Simulator neben den Referenzen: Zeiten-Seite hell und dunkel, Herz antippen öffnet die Seite, Einstellungen unten (UI-Skript `phase-26-support-free.txt`). Der Instagram-Glyph kommt seit dem 13.12.2026 aus Metas Markenressourcen (Download mit dem OK des Nutzers, `docs/THIRD-PARTY.md`).
- **Teil E – App-Symbol der Live-Aktivität** (Mehmet am 13.12.2026: in CarPlay und auf der Apple Watch links ein schwarzes Feld; Go für die Korrektur): `AppMark(size:alwaysLight:)` zeichnet die helle Fassung als festes Bild in Anzeigegröße (dreifach), ohne dunkle Fassung, die das System in CarPlay und im Smart Stack wählen könnte. Gilt für den Kopf und die beendete Zeile der Live-Aktivität „klein“, den Kopf auf dem Sperrbildschirm und im Widget „Live“; Aussehen unverändert, Spec § 12.3. `make test` grün (iPhone 1225, DesignSystem 309). Im Simulator nur der Sperrbildschirm im Dunkelmodus geprüft (UI-Skript `phase-26-live-dark.txt`: helles Symbol); CarPlay (Device Hub) und die Uhr am Gerät.
- **Später einschalten:** `SupportAvailability.isOffered = true`. Dann gelten Spec § 15 und Phase 24 wieder ganz, mit Zeile, Erinnerung (sie zählt ab dem ersten Start dieser Version), Herz, Abzeichen, Gold und `ob4Body`; die Referenzbilder 06, 71 und 72 aus dem Prototyp mit `supportOn: true` neu aufnehmen, Produkte anlegen und den Händlerstatus prüfen (`docs/APP-STORE.md`).

## Release 1.0 (9)

*14.12.2026, Seitensitzung „Release 1.0“ im Haupt-Checkout auf `main`, ohne Worktree. Go des Nutzers in der Planungssitzung: „Ich möchte die App heute bei Apple einreichen. Also es muss fertig werden. Go.“ – für Fast-Forward, Push, Build und Upload; „Submit for Review“ erst nach seinem ausdrücklichen Ja („Ja, jetzt einreichen“).*

- **`main`:** Phase 26 per Fast-Forward (`06946b0`), `ec514c5` „Release 1.0 (9)“ (`MARKETING_VERSION` 1.0, `CURRENT_PROJECT_VERSION` 9, `APP_STORE_URL` auf den App Store), `4a19ee9` Rechtstexte ohne Käufe und Store-Texte, danach diese Doku; alles gepusht.
- **Geprüft:** `make build` ohne Warnungen, `make test` grün (iPhone 1227: PrayerCore 523, DesignSystem 310, Features 394; Uhr 13 + PrayerCore 523).
- **Archiv** `/Volumes/Extern/Builds/NamazVakti/Archives/Vaqt-1.0-9.xcarchive`, signiert, mit Uhr-App; `scripts/check-archive` „Archiv in Ordnung“ ohne Hinweise. Upload mit `xcodebuild -exportArchive` („Upload succeeded“), nach rund 15 Minuten verarbeitet.
- **App Store Connect:** Texte DE/EN, Hauptsprache English (U.S.), Bilder iPhone 6,3″ und Apple Watch, Video, URLs auf vaqt.online, 4+, kostenlos, 174 Länder ohne China, Mac aus, Data Not Collected, Inhaltsrechte, „not a trader“, DAC7 „No“, manuelle Freigabe – Einzelheiten in `docs/APP-STORE.md`, „App Store: Version 1.0 (9)“. Eingereicht am 14.12.2026 um 17:32, Status „Waiting for Review“.
- **Danach:** Apples Prüfung (bis 48 Stunden), dann gibt der Nutzer selbst frei. Website mit Rechtstexten ohne Käufe (Betreiber der Website), Test-Mail an mail@vaqt.online, Gerätetest CarPlay und Uhr (Phase 26, Teil E).

