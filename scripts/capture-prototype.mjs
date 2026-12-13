// scripts/capture-prototype.mjs
//
// Nimmt Referenzbilder aus dem Prototyp (design/prayer-times-prototype.html) auf: nur der Bildschirm
// (`.screen`) ohne Geräterahmen, 2x, wie die Bilder in design/screenshots/. Seit Phase 12 (Spec v0.8)
// entstehen die Referenzbilder damit; die Zustände stehen unten in `STATES`.
//
// Aufruf über den Wrapper scripts/capture-prototype:
//   scripts/capture-prototype                 alle Zustände nach design/screenshots/
//   scripts/capture-prototype 10 23-dark      nur diese (Präfix des Dateinamens)
//   OUT=screenshots-out/proto scripts/capture-prototype   anderer Ordner
//   PROTO_LANG=ar OUT=screenshots-out/phase-15/ar/proto scripts/capture-prototype 10 43
//                                             alle Zustände in einer anderen Sprache (Phase 15, Spec § 9.10);
//                                             ar, ur und fa spiegeln sich wie im Prototyp von selbst
//
// Datum und Uhr: Das Datum steht fest auf dem 10.11.2026 (wie in allen Referenzbildern), die Uhr des
// Prototyps auf der Zeit des Zustands. Zeitzone Europe/Berlin – in ihr rechnet der Prototyp das Datum.

import { createRequire } from 'node:module';
import { mkdirSync } from 'node:fs';
import { dirname, join, resolve } from 'node:path';
import { fileURLToPath, pathToFileURL } from 'node:url';

const ROOT = resolve(dirname(fileURLToPath(import.meta.url)), '..');
const require = createRequire(join(process.env.PLAYWRIGHT_DIR, 'package.json'));
const { chromium } = require('playwright');

const OUT = resolve(ROOT, process.env.OUT || 'design/screenshots');
// Sprache aller Zustände statt der eigenen (`S.lang`); nicht `LANG`, das ist die Locale der Shell.
const PROTO_LANG = process.env.PROTO_LANG || null;
const PROTOTYPE = pathToFileURL(join(ROOT, 'design/prayer-times-prototype.html')).href;

const hm = (h, m, s = 0) => h * 3600 + m * 60 + s;

// Ein Zustand: Datei (ohne .png), Uhrzeit in Sekunden, Änderungen an `S`, Bildlauf und dunkel/hell.
// `scroll` gibt je `data-scroll`-Bereich die Position in px an ('end' = ganz unten).
// Qibla: `drag: true` hält den Kurs fest – sonst schwankt er im Prototyp um ±0,9°.
const home = { onboarded: true, section: 'prayers', tab: 'today' };
// Phase 26 (Spec § 15.6): Die Unterstützung ist in 1.0 aus; ihre Bilder (28, 29, 72-supporter, 83, 87-supporter) entstehen
// mit eingeschalteter Unterstützung, wie in Phase 24.
const sup = { ...home, supportOn: true };
const STATES = [
  // Onboarding – Phase 7, Änderungen 1 und 8; seit dem Nachtrag zu Phase 18 (Spec § 11.5) fünf Seiten, die Rechtsschule
  // ist Seite 3 (`obStep` 2). Mitteilungen und „Kostenlos“ rücken eins weiter (05, 06; bis Phase 18 hießen sie 03 und 05).
  { file: 'iphone/01-onboarding-1-welcome', at: hm(14, 25), s: { onboarded: false, obStep: 0 } },
  { file: 'iphone/01-onboarding-1-welcome-dark', dark: true, at: hm(14, 25), s: { onboarded: false, obStep: 0 } },
  { file: 'iphone/02-onboarding-2-location', at: hm(14, 25), s: { onboarded: false, obStep: 1 } },
  { file: 'iphone/03-onboarding-3-madhab', at: hm(14, 25), s: { onboarded: false, obStep: 2 } },
  { file: 'iphone/03-onboarding-3-madhab-dark', dark: true, at: hm(14, 25), s: { onboarded: false, obStep: 2 } },
  { file: 'iphone/03-onboarding-3-madhab-menu', at: hm(14, 25), s: { onboarded: false, obStep: 2, obMenu: true } },
  // Der Dialog des Systems über Schritt 2 – nur Ablauf, iOS zeichnet ihn selbst (seit Phase 14 mit „Vaqt“).
  { file: 'iphone/04-alert-location', at: hm(14, 25), s: { onboarded: false, obStep: 1, alert: 'loc' } },
  { file: 'iphone/05-onboarding-4-notifications', at: hm(14, 25), s: { onboarded: false, obStep: 3 } },
  { file: 'iphone/06-onboarding-5-free', at: hm(14, 25), s: { onboarded: false, obStep: 4 } },
  { file: 'iphone/06-onboarding-5-free-dark', dark: true, at: hm(14, 25), s: { onboarded: false, obStep: 4 } },

  // Zeiten – Phase 2/3, Änderungen 2, 3 und 10
  { file: 'iphone/10-home-asr-active', at: hm(14, 25, 1), s: home },
  { file: 'iphone/11-home-asr-active-dark', dark: true, at: hm(14, 25, 1), s: home },
  { file: 'iphone/12-home-before-fajr', at: hm(5, 14, 45), s: home },
  { file: 'iphone/13-home-after-sunrise', at: hm(8, 4), s: home },
  { file: 'iphone/14-home-kerahat-active', at: hm(7, 30), s: home },
  { file: 'iphone/14-home-kerahat-active-dark', dark: true, at: hm(7, 30), s: home },
  { file: 'iphone/15-home-kerahat-before-maghrib', at: hm(16, 5), s: home },
  { file: 'iphone/16-home-after-isha-dark', dark: true, at: hm(23, 30), s: home },
  { file: 'iphone/17-home-location-denied-offline', at: hm(14, 25, 1), s: { ...home, locDenied: true, offline: true } },
  { file: 'iphone/18-home-high-latitude', at: hm(23, 47), s: { ...home, highLat: true } },
  { file: 'iphone/19-home-large-type', at: hm(14, 25, 1), s: { ...home, bigType: true } },
  { file: 'iphone/20-home-rtl', at: hm(14, 25, 1), s: { ...home, rtl: true, _autoRtl: false } },
  { file: 'iphone/21-home-turkish-istanbul', at: hm(16, 1), s: { ...home, lang: 'tr', city: 'istanbul', deviceCity: 'istanbul' } },
  { file: 'iphone/22-home-jakarta-close-markers', at: hm(17, 57), s: { ...home, city: 'jakarta', deviceCity: 'jakarta' } },
  { file: 'iphone/23-home-next-day', at: hm(14, 25, 1), s: { ...home, dayOff: 1 } },
  { file: 'iphone/23-home-next-day-dark', dark: true, at: hm(14, 25, 1), s: { ...home, dayOff: 1 } },
  // Nachtrag zu Phase 18: Grundfarbe Orange mit violetter Verbotszeit (§ 11.7), Verbotszeiten nach Rechtsschule (§ 11.6)
  { file: 'iphone/25-home-accent-orange-kerahat', at: hm(7, 30), s: { ...home, accent: 'orange' } },
  { file: 'iphone/25-home-accent-orange-kerahat-dark', dark: true, at: hm(7, 30), s: { ...home, accent: 'orange' } },
  { file: 'iphone/25-home-accent-ocean', at: hm(14, 25, 1), s: { ...home, accent: 'ocean' } },
  { file: 'iphone/26-home-maliki', at: hm(14, 25, 1), s: { ...home, madhab: 'maliki' } },
  { file: 'iphone/26-home-shafii-friday', at: hm(14, 25, 1), s: { ...home, madhab: 'shafii', dayOff: 3 } },
  { file: 'iphone/27-sheet-kerahat', at: hm(14, 25), s: { ...home, sheet: 'kerahat' } },
  { file: 'iphone/27-sheet-kerahat-maliki', at: hm(14, 25), s: { ...home, madhab: 'maliki', sheet: 'kerahat' } },
  // Phase 24 (Spec § 15.3, 15.4): die Erinnerung ohne Abo (Banner mit X) und das goldene Herz für Unterstützer
  { file: 'iphone/28-home-support-reminder', at: hm(14, 25, 1), s: { ...sup, supRem: true } },
  { file: 'iphone/28-home-support-reminder-dark', dark: true, at: hm(14, 25, 1), s: { ...sup, supRem: true } },
  { file: 'iphone/29-home-supporter', at: hm(14, 25, 1), s: { ...sup, tipSub: true } },
  { file: 'iphone/29-home-supporter-dark', dark: true, at: hm(14, 25, 1), s: { ...sup, tipSub: true } },

  // Qibla – Phase 4, Änderung 4 (Qibla Berlin 137°)
  { file: 'iphone/30-qibla', at: hm(14, 25), s: { ...home, tab: 'qibla', qibla: { heading: 98, drag: true } } },
  { file: 'iphone/31-qibla-aligned', at: hm(14, 25), s: { ...home, tab: 'qibla', qibla: { heading: 137, drag: true } } },
  { file: 'iphone/32-qibla-mecca', at: hm(15, 42), s: { ...home, tab: 'qibla', city: 'mecca', deviceCity: 'mecca', qibla: { heading: 138, drag: true } } },
  { file: 'iphone/33-qibla-tolerance', at: hm(14, 25), s: { ...home, tab: 'qibla', qibla: { heading: 112, drag: true } } },
  { file: 'iphone/33-qibla-tolerance-dark', dark: true, at: hm(14, 25), s: { ...home, tab: 'qibla', qibla: { heading: 112, drag: true } } },
  { file: 'iphone/34-qibla-outside', at: hm(14, 25), s: { ...home, tab: 'qibla', qibla: { heading: 60, drag: true } } },

  // Anleitung – Phase 5 (der Knopf „Gebet Schritt für Schritt“ kommt mit Phase 13)
  { file: 'iphone/40-guide-asr', at: hm(14, 25), s: { ...home, tab: 'guide', guidePick: null } },
  { file: 'iphone/41-guide-steps', at: hm(14, 25), s: { ...home, tab: 'guide', guidePick: null }, scroll: { guide: 640 } },
  { file: 'iphone/42-guide-manual-pick', at: hm(14, 25), s: { ...home, tab: 'guide', guidePick: 'maghrib' } },

  // Gebet Schritt für Schritt – Phase 13, Änderung 5 (`walk` im Prototyp: {p, i, dir}; i wie -debugWalkStep)
  { file: 'iphone/43-walk-intro', at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 0, dir: 1 } } },
  { file: 'iphone/43-walk-intro-dark', dark: true, at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 0, dir: 1 } } },
  { file: 'iphone/44-walk-takbir', at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 1, dir: 1 } } },
  { file: 'iphone/45-walk-qiyam-silent', at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 2, dir: 1 } } },
  { file: 'iphone/46-walk-qiyam-loud', at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'maghrib', i: 2, dir: 1 } } },
  { file: 'iphone/47-walk-sujud', at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 5, dir: 1 } } },
  { file: 'iphone/47-walk-sujud-dark', dark: true, at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 5, dir: 1 } } },
  { file: 'iphone/48-walk-tash-first', at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 14, dir: 1 } } },
  { file: 'iphone/49-walk-done', at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 29, dir: 1 } } },
  { file: 'iphone/49-walk-done-dark', dark: true, at: hm(14, 25), s: { ...home, tab: 'guide', walk: { p: 'dhuhr', i: 29, dir: 1 } } },

  // Verse – Phase 6; seit Phase 18 mit den Ausschnitten veröffentlichter Übersetzungen (Spec § 11.1)
  { file: 'iphone/50-verses', at: hm(14, 25), s: { ...home, section: 'verses' } },
  { file: 'iphone/51-verses-dark', dark: true, at: hm(14, 25), s: { ...home, section: 'verses' } },

  // Adhan – Phase 7; seit Phase 18 eine Aufnahme statt dreier Platzhalter-Stimmen (Spec § 11.2)
  { file: 'iphone/86-sheet-adhan', at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'sound'] }, sheet: 'adhan' } },
  { file: 'iphone/86-sheet-adhan-dark', dark: true, at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'sound'] }, sheet: 'adhan' } },

  // Nachholen – Phase 6, Änderung 7 (Rechner ganz unten)
  { file: 'iphone/60-qada', at: hm(14, 25), s: { ...home, section: 'qada' } },
  { file: 'iphone/61-qada-calculator', at: hm(14, 25), s: { ...home, section: 'qada' }, scroll: { qada: 'end' } },
  { file: 'iphone/61-qada-calculator-dark', dark: true, at: hm(14, 25), s: { ...home, section: 'qada' }, scroll: { qada: 'end' } },

  // Einstellungen – Phase 7, Änderungen 1, 8 und 12
  { file: 'iphone/70-settings', at: hm(14, 25), s: { ...home, stack: { settings: ['settings'] } } },
  { file: 'iphone/71-settings-middle', at: hm(14, 25), s: { ...home, stack: { settings: ['settings'] } }, scroll: { "pg-settings": 700 } },
  { file: 'iphone/72-settings-bottom', at: hm(14, 25), s: { ...home, stack: { settings: ['settings'] } }, scroll: { "pg-settings": 'end' } },
  { file: 'iphone/72-settings-bottom-dark', dark: true, at: hm(14, 25), s: { ...home, stack: { settings: ['settings'] } }, scroll: { "pg-settings": 'end' } },
  // Phase 24 (Spec § 15.3): Abzeichen „Unterstützer“ an der Zeile und das goldene Icon über der Tagline
  { file: 'iphone/72-settings-bottom-supporter', at: hm(14, 25), s: { ...sup, tipSub: true, goldIcon: true, stack: { settings: ['settings'] } }, scroll: { "pg-settings": 'end' } },
  { file: 'iphone/72-settings-bottom-supporter-dark', dark: true, at: hm(14, 25), s: { ...sup, tipSub: true, goldIcon: true, stack: { settings: ['settings'] } }, scroll: { "pg-settings": 'end' } },
  { file: 'iphone/75-settings-hl', at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'hl'] } } },
  { file: 'iphone/82-settings-hl-manual', at: hm(14, 25), s: { ...home, hlRule: 'manual', stack: { settings: ['settings', 'hl'] } } },
  { file: 'iphone/82-settings-hl-manual-dark', dark: true, at: hm(14, 25), s: { ...home, hlRule: 'manual', stack: { settings: ['settings', 'hl'] } } },
  { file: 'iphone/83-settings-support', at: hm(14, 25), s: { ...sup, stack: { settings: ['settings', 'support'] } } },
  { file: 'iphone/83-settings-support-dark', dark: true, at: hm(14, 25), s: { ...sup, stack: { settings: ['settings', 'support'] } } },
  // Phase 24 (Spec § 15.1): die Seite mit Zahlung in allen Zuständen. `tip` wie im Prototyp, `tipStep` = Stufe in TIP_LADDER
  // (2 = 2,99 €, der Start). Beim Kauf zeigt iOS sein eigenes Fenster; die Aufnahme zeigt nur den Drehkreis im Knopf.
  { file: 'iphone/83-settings-support-amounts', at: hm(14, 25), s: { ...sup, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 'end' } },
  { file: 'iphone/83-settings-support-amounts-dark', dark: true, at: hm(14, 25), s: { ...sup, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 'end' } },
  { file: 'iphone/83-settings-support-low', at: hm(14, 25), s: { ...sup, tipStep: 0, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 420 } },
  { file: 'iphone/83-settings-support-top', at: hm(14, 25), s: { ...sup, tipStep: 48, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 420 } },
  { file: 'iphone/83-settings-support-buying', at: hm(14, 25), s: { ...sup, tip: { state: 'buying', which: 'Custom' }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 420 } },
  { file: 'iphone/83-settings-support-thanks', at: hm(14, 25), s: { ...sup, tip: { state: 'thanks', which: 'Custom' }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 240 } },
  { file: 'iphone/83-settings-support-thanks-dark', dark: true, at: hm(14, 25), s: { ...sup, tip: { state: 'thanks', which: 'Custom' }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 240 } },
  { file: 'iphone/83-settings-support-pending', at: hm(14, 25), s: { ...sup, tip: { state: 'pending', which: null }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 240 } },
  { file: 'iphone/83-settings-support-failed', at: hm(14, 25), s: { ...sup, tip: { state: 'failed', which: null }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 240 } },
  { file: 'iphone/83-settings-support-unavailable', at: hm(14, 25), s: { ...sup, tip: { state: 'unavailable', which: null }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 240 } },
  { file: 'iphone/83-settings-support-disabled', at: hm(14, 25), s: { ...sup, tip: { state: 'disabled', which: null }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 240 } },
  { file: 'iphone/83-settings-support-loading', at: hm(14, 25), s: { ...sup, tip: { state: 'loading', which: null }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 420 } },
  { file: 'iphone/83-settings-support-sub', at: hm(14, 25), s: { ...sup, tipSub: true, stack: { settings: ['settings', 'support'] } } },
  { file: 'iphone/83-settings-support-sub-dark', dark: true, at: hm(14, 25), s: { ...sup, tipSub: true, stack: { settings: ['settings', 'support'] } } },
  { file: 'iphone/83-settings-support-sub-thanks', at: hm(14, 25), s: { ...sup, tipSub: true, tip: { state: 'thanks', which: 'Monthly' }, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 240 } },
  { file: 'iphone/83-settings-support-sub-ending', at: hm(14, 25), s: { ...sup, tipSub: true, tipEnding: true, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 'end' } },
  { file: 'iphone/83-settings-support-ax', at: hm(14, 25), s: { ...sup, bigType: true, stack: { settings: ['settings', 'support'] } }, scroll: { 'pg-support': 640 } },
  // Phase 26, Teil D (Spec § 15.6): in 1.0 die Seite ohne Geld – Dank, Weiterempfehlen, „Mehr von Vaqt“ mit Website und Instagram
  { file: 'iphone/83-settings-support-free', at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'support'] } } },
  { file: 'iphone/83-settings-support-free-dark', dark: true, at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'support'] } } },

  // Wecker zu Fadschr – Phase 17 (Spec § 10.8): Seite in allen Zuständen, Chip in der Fadschr-Zeile
  { file: 'iphone/24-home-alarm-chip', at: hm(14, 25), s: { ...home, alarmOn: true } },
  { file: 'iphone/84-settings-alarm', at: hm(14, 25), s: { ...home, alarmOn: true, stack: { settings: ['settings', 'alarm'] } } },
  { file: 'iphone/84-settings-alarm-dark', dark: true, at: hm(14, 25), s: { ...home, alarmOn: true, stack: { settings: ['settings', 'alarm'] } } },
  { file: 'iphone/84-settings-alarm-fixed', at: hm(14, 25), s: { ...home, alarmOn: true, alarmMode: 'fixed', alarmSound: 'adhan', stack: { settings: ['settings', 'alarm'] } } },
  { file: 'iphone/84-settings-alarm-off', at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'alarm'] } } },
  { file: 'iphone/84-settings-alarm-denied', at: hm(14, 25), s: { ...home, alarmDenied: true, stack: { settings: ['settings', 'alarm'] } } },

  // Nachtrag zu Phase 18 (Spec § 11.3, 11.6, 11.7): Klang mit Systemton, Stil, Rechtsschule
  { file: 'iphone/80-settings-sound-system', at: hm(14, 25), s: { ...home, sound: 'system', stack: { settings: ['settings', 'sound'] } } },
  { file: 'iphone/87-settings-style', at: hm(14, 25, 1), s: { ...home, stack: { settings: ['settings', 'style'] } } },
  { file: 'iphone/87-settings-style-dark', dark: true, at: hm(14, 25, 1), s: { ...home, stack: { settings: ['settings', 'style'] } } },
  { file: 'iphone/87-settings-style-open', at: hm(14, 25, 1), s: { ...home, accent: 'orange', laStyle: 'arc', laInv: true, stack: { settings: ['settings', 'style'] } } },
  { file: 'iphone/87-settings-style-open-end', at: hm(14, 25, 1), s: { ...home, accent: 'orange', laStyle: 'arc', laInv: true, stack: { settings: ['settings', 'style'] } }, scroll: { 'pg-style': 'end' } },
  // Phase 24 (Spec § 15.3): für Unterstützer der Schalter „Goldenes App-Icon“, eingeschaltet
  { file: 'iphone/87-settings-style-supporter', at: hm(14, 25, 1), s: { ...sup, tipSub: true, goldIcon: true, stack: { settings: ['settings', 'style'] } }, scroll: { 'pg-style': 'end' } },
  { file: 'iphone/88-settings-madhab', at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'madhab'] } } },
  { file: 'iphone/88-settings-madhab-dark', dark: true, at: hm(14, 25), s: { ...home, madhab: 'shafii', stack: { settings: ['settings', 'madhab'] } } },
  // Phase 25 (Spec § 16): Impressum unter Einstellungen › Über – auf Deutsch in jeder Sprache
  { file: 'iphone/89-settings-imprint', at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'imprint'] } } },
  { file: 'iphone/89-settings-imprint-dark', dark: true, at: hm(14, 25), s: { ...home, stack: { settings: ['settings', 'imprint'] } } },

  // Außerhalb der App – Phase 9, Änderungen 1 und 11 (Phase 14). Die Ansichten `widgets`, `live` und
  // `notifs` zeigen mehrere Bildschirme nebeneinander; `screen` wählt einen davon (0 = der erste).
  { file: 'system/90-lockscreen-widgets', at: hm(14, 25, 1), s: { ...home, view: 'widgets' }, screen: 0 },
  { file: 'system/91-homescreen-widgets', at: hm(14, 25, 1), s: { ...home, view: 'widgets' }, screen: 1 },
  { file: 'system/92-notifications', at: hm(11, 52), s: { ...home, view: 'notifs' }, screen: 0 },
  { file: 'system/93-live-activity-lockscreen', at: hm(14, 25, 1), s: { ...home, view: 'live' }, screen: 0 },
  { file: 'system/94-live-activity-island-compact', at: hm(14, 25, 1), s: { ...home, view: 'live' }, screen: 1 },
  { file: 'system/95-live-activity-island-expanded', at: hm(14, 25, 1), s: { ...home, view: 'live' }, screen: 2 },
  { file: 'system/96-live-activity-lockscreen-dark', dark: true, at: hm(16, 35), s: { ...home, view: 'live' }, screen: 0 },
  // Nachtrag zu Phase 18 (Spec § 11.7): die sechs Varianten der Live-Aktivität, auch in der Verbotszeit (16:05) und warm (violett)
  { file: 'system/97-live-activity-arc', at: hm(14, 25, 1), s: { ...home, view: 'live', laStyle: 'arc' }, screen: 0 },
  { file: 'system/97-live-activity-mono', at: hm(14, 25, 1), s: { ...home, view: 'live', laStyle: 'mono' }, screen: 0 },
  { file: 'system/97-live-activity-full-inverted', at: hm(14, 25, 1), s: { ...home, view: 'live', laInv: true }, screen: 0 },
  { file: 'system/97-live-activity-arc-inverted', at: hm(14, 25, 1), s: { ...home, view: 'live', laStyle: 'arc', laInv: true }, screen: 0 },
  { file: 'system/97-live-activity-mono-inverted', at: hm(14, 25, 1), s: { ...home, view: 'live', laStyle: 'mono', laInv: true }, screen: 0 },
  { file: 'system/97-live-activity-ocean', at: hm(14, 25, 1), s: { ...home, view: 'live', accent: 'ocean' }, screen: 0 },
  { file: 'system/98-live-activity-kerahat', at: hm(16, 5), s: { ...home, view: 'live' }, screen: 0 },
  { file: 'system/98-live-activity-kerahat-arc', at: hm(16, 5), s: { ...home, view: 'live', laStyle: 'arc' }, screen: 0 },
  { file: 'system/98-live-activity-kerahat-mono', at: hm(16, 5), s: { ...home, view: 'live', laStyle: 'mono' }, screen: 0 },
  { file: 'system/98-live-activity-kerahat-full-inverted', at: hm(16, 5), s: { ...home, view: 'live', laInv: true }, screen: 0 },
  { file: 'system/98-live-activity-kerahat-arc-inverted', at: hm(16, 5), s: { ...home, view: 'live', laStyle: 'arc', laInv: true }, screen: 0 },
  { file: 'system/98-live-activity-kerahat-warm', at: hm(16, 5), s: { ...home, view: 'live', accent: 'orange' }, screen: 0 },
  { file: 'system/98-live-activity-island-expanded-kerahat-warm', at: hm(16, 5), s: { ...home, view: 'live', accent: 'orange' }, screen: 2 },
  { file: 'system/98-live-activity-island-expanded-mono', at: hm(14, 25, 1), s: { ...home, view: 'live', laStyle: 'mono' }, screen: 2 },
  { file: 'system/99-homescreen-widgets-arc-inverted', at: hm(14, 25, 1), s: { ...home, view: 'widgets', laStyle: 'arc', laInv: true }, screen: 1 },
  { file: 'system/99-homescreen-widgets-ocean', at: hm(14, 25, 1), s: { ...home, view: 'widgets', accent: 'ocean' }, screen: 1 },

  // Phase 19 (Spec § 12): CarPlay und StandBy in der Ansicht „CarPlay“. `sel` wählt statt eines iPhone-Bildschirms den Rahmen:
  // den Bildschirm im Auto (breit 8 : 3 oder Standard 5 : 3, `cpScreen`), eine Tafel in Originalgröße oder StandBy.
  // Um 16:05 läuft die Verbotszeit vor Maghrib. Die Dateien beginnen mit `cp-`, damit `capture-prototype 10` sie nicht mitnimmt.
  ...cpStates(),

  // Phase 21 (Spec § 14): die App der Apple Watch in der Ansicht „Apple Watch“. `sel` wählt den Bildschirm der Uhr (208 × 248 pt),
  // `css` nimmt ihm die runden Ecken – wie die Aufnahme des Simulators (`xcrun simctl io … screenshot`). Dateien beginnen mit `w-`.
  ...wStates(),
];

/** Die Zustände der Ansicht „CarPlay“ (Phase 19). */
function cpStates() {
  const cp = { ...home, view: 'carplay' };
  const scr = key => `[data-cw="${key}"] .cp-scr`, board = key => `[data-cw="${key}"] .cw-board`;
  const list = [];
  const add = (file, at, s, sel, both) => {
    list.push({ file: `carplay/${file}`, at, s: { ...cp, ...s }, sel });
    if (both) list.push({ file: `carplay/${file}-dark`, dark: true, at, s: { ...cp, ...s }, sel });
  };
  // Widgets links vom Dashboard, Dashboard mit der Live-Aktivität „klein“, Hinweis über der Karte
  add('cp-10-widgets-wide', hm(14, 25, 1), {}, scr('cp-widgets'), true);
  add('cp-11-widgets-standard', hm(14, 25, 1), { cpScreen: 'std' }, scr('cp-widgets'), true);
  add('cp-12-widgets-kerahat', hm(16, 5), {}, scr('cp-widgets'), true);
  add('cp-20-dashboard-wide', hm(14, 25, 1), {}, scr('cp-dash'), true);
  add('cp-21-dashboard-standard', hm(14, 25, 1), { cpScreen: 'std' }, scr('cp-dash'), true);
  add('cp-22-dashboard-kerahat', hm(16, 5), {}, scr('cp-dash'));
  add('cp-30-alert', hm(14, 25, 1), {}, scr('cp-alert'), true);
  // Live-Aktivität „klein“ in allen Größen, in den Stilen der App und in der Verbotszeit
  add('cp-40-live-small', hm(14, 25, 1), {}, board('cp-sizes'));
  add('cp-41-live-small-kerahat', hm(16, 5), {}, board('cp-sizes'));
  for (const [name, s] of [['arc', { laStyle: 'arc' }], ['mono', { laStyle: 'mono' }], ['full-inverted', { laInv: true }],
    ['arc-inverted', { laStyle: 'arc', laInv: true }], ['mono-inverted', { laStyle: 'mono', laInv: true }], ['ocean', { accent: 'ocean' }]]) {
    add(`cp-42-live-small-${name}`, hm(14, 25, 1), s, board('cp-sizes'));
  }
  for (const [name, s] of [['arc', { laStyle: 'arc' }], ['mono', { laStyle: 'mono' }], ['full-inverted', { laInv: true }],
    ['arc-inverted', { laStyle: 'arc', laInv: true }], ['warm', { accent: 'orange' }]]) {
    add(`cp-43-live-small-kerahat-${name}`, hm(16, 5), s, board('cp-sizes'));
  }
  // Die kleinen Widgets mit und ohne Hintergrund in Originalgröße, StandBy
  add('cp-50-small-widgets', hm(14, 25, 1), {}, board('cp-small'), true);
  add('cp-51-small-widgets-kerahat', hm(16, 5), {}, board('cp-small'), true);
  add('cp-52-small-widgets-ocean', hm(14, 25, 1), { accent: 'ocean' }, board('cp-small'));
  add('cp-52-small-widgets-kerahat-warm', hm(16, 5), { accent: 'orange' }, board('cp-small'));
  add('cp-60-standby', hm(14, 25, 1), {}, '[data-cw="cp-standby"] .sb-scr');
  add('cp-61-standby-kerahat', hm(16, 5), {}, '[data-cw="cp-standby"] .sb-scr');
  return list;
}

/** Die Zustände der Ansicht „Apple Watch“ (Phase 21): 14:25 Asr läuft, 16:05 Verbotszeit vor Maghrib, 05:14 vor Fadschr. */
function wStates() {
  const w = { ...home, view: 'watch' };
  const list = [];
  const add = (file, at, s, key) => list.push({ file: `watch/${file}`, at, s: { ...w, ...s }, sel: `[data-cw="${key}"] .wscr`, css: '.wscr{border-radius:0}', size: [208, 248] });
  // Seite „Jetzt“
  add('w-10-now', hm(14, 25, 1), {}, 'w-now');
  add('w-11-now-kerahat', hm(16, 5), {}, 'w-now');
  add('w-12-now-before-fajr', hm(5, 14, 45), {}, 'w-now');
  add('w-13-now-ocean', hm(14, 25, 1), { accent: 'ocean' }, 'w-now');
  add('w-14-now-kerahat-warm', hm(16, 5), { accent: 'orange' }, 'w-now');
  // Seite „Heute“
  add('w-20-today', hm(14, 25, 1), {}, 'w-list');
  add('w-21-today-kerahat', hm(16, 5), {}, 'w-list');
  add('w-22-today-maliki', hm(14, 25, 1), { madhab: 'maliki' }, 'w-list');
  // Seite „Qibla“: Kurs wie iphone/30, 31, 34
  add('w-30-qibla', hm(14, 25), { qibla: { heading: 98, drag: true } }, 'w-qibla');
  add('w-31-qibla-aligned', hm(14, 25), { qibla: { heading: 137, drag: true } }, 'w-qibla');
  add('w-32-qibla-outside', hm(14, 25), { qibla: { heading: 60, drag: true } }, 'w-qibla');
  add('w-33-qibla-mecca', hm(15, 42), { city: 'mecca', deviceCity: 'mecca', qibla: { heading: 138, drag: true } }, 'w-qibla');
  // Ohne Stand vom iPhone
  add('w-40-no-state', hm(14, 25, 1), {}, 'w-empty');
  return list;
}

const only = process.argv.slice(2);
const states = only.length ? STATES.filter(st => only.some(p => st.file.split('/').pop().startsWith(p))) : STATES;
if (!states.length) {
  console.error(`capture-prototype: kein Zustand passt zu ${only.join(' ')}`);
  process.exit(1);
}

// Fehlt der Chromium, den dieses Playwright erwartet, nimmt das Skript den aus dem Cache (CHROMIUM_PATH).
const browser = await chromium.launch(process.env.CHROMIUM_PATH ? { executablePath: process.env.CHROMIUM_PATH } : {});
try {
  for (const dark of [false, true]) {
    const batch = states.filter(st => !!st.dark === dark);
    if (!batch.length) continue;
    const context = await browser.newContext({
      viewport: { width: 1600, height: 1100 }, deviceScaleFactor: 2,
      colorScheme: dark ? 'dark' : 'light', timezoneId: 'Europe/Berlin', locale: 'de-DE',
    });
    const page = await context.newPage();
    await page.clock.setFixedTime(new Date('2026-11-10T12:00:00+01:00'));
    await page.goto(PROTOTYPE);
    await page.evaluate(() => document.fonts.ready);
    for (const st of batch) {
      // Drei Bildschirme nebeneinander (`live`) passen erst in 2400 px ohne Verkleinerung (`layout()`).
      await page.setViewportSize({ width: st.s.view === 'live' ? 2400 : 1600, height: 1100 });
      await page.evaluate(({ st, dark, lang }) => {
        // Jeder Zustand beginnt beim Ausgangszustand des Prototyps – auch der Bildlauf: `render()` übernimmt
        // die Lage der Bereiche aus dem DOM, sonst stünde etwa iphone/42 noch so weit unten wie 41 (bis
        // Phase 13 so aufgenommen).
        document.querySelectorAll('#stage [data-scroll]').forEach(el => { el.scrollTop = 0; });
        Object.assign(S, {
          view: 'app', device: 'iphone', sysTheme: dark ? 'dark' : 'light', lang: 'de', rtl: false, _autoRtl: false,
          locDenied: false, offline: false, highLat: false, bigType: false,
          section: 'prayers', tab: 'today', guidePick: null, walk: null, dayOff: 0, onboarded: true, obStep: 0,
          stack: { settings: [] }, sheet: null, alert: null, city: 'berlin', deviceCity: 'berlin', autoLocation: true,
          hlRule: 'angle', hlDeg: { fajr: 15, isha: 15 }, kerahat: true, appearance: 'system',
          qibla: { heading: 99, drag: true }, scrollPos: {}, focusNext: null, _focus: null,
          // Nachtrag zu Phase 18: Grundfarbe, Stil der Live-Aktivität, Rechtsschule, Klang
          accent: 'teal', laStyle: 'full', laInv: false, palOpen: null, madhab: 'hanafi', obMenu: false, sound: 'adhan',
          // Phase 19: Bildschirm im Auto
          cpScreen: 'wide',
          // Phase 24: Unterstützen mit Zahlung (Start 2,99 €, kein Abo, keine Erinnerung)
          tip: { state: 'ready', which: null }, tipStep: TIP_START, tipSub: false, tipEnding: false, supRem: false, goldIcon: false,
          // Phase 26: in 1.0 ohne Unterstützung; die Bilder der Unterstützung setzen `sup`
          supportOn: false,
        }, st.s, lang ? { lang } : {});
        S.clock = { base: st.at, anchor: Date.now(), preset: 'custom' };
        // Phase 21: Stil nur für die Aufnahme (`css`), z. B. der Bildschirm der Uhr ohne runde Ecken
        let shot = document.getElementById('shot-css');
        if (!shot) { shot = document.createElement('style'); shot.id = 'shot-css'; document.head.appendChild(shot); }
        shot.textContent = st.css || '';
        render();
        for (const [key, value] of Object.entries(st.scroll || {})) {
          const el = document.querySelector(`#stage [data-scroll="${key}"]`);
          if (!el) throw new Error(`Bildlauf ${key} nicht gefunden`);
          el.scrollTop = value === 'end' ? el.scrollHeight : value;
          markScrolled(el);
        }
        if (document.activeElement && document.activeElement.blur) document.activeElement.blur();
      }, { st, dark, lang: PROTO_LANG });
      await page.waitForTimeout(700);   // Übergänge und Animationen des Prototyps abwarten
      const target = join(OUT, `${st.file}.png`);
      mkdirSync(dirname(target), { recursive: true });
      // Phase 19, 21: In den Ansichten „CarPlay“ und „Apple Watch“ wählt `sel` den Rahmen; sonst ein iPhone-Bildschirm (`screen`).
      const shot = st.sel ? page.locator(`#stage ${st.sel}`).first() : page.locator('#stage .screen').nth(st.screen || 0);
      if (st.size) {
        // Phase 21: genau so groß wie der Bildschirm (208 × 248 pt), auch wenn der Rahmen auf halben Pixeln liegt.
        const box = await shot.boundingBox();
        await page.screenshot({ path: target, animations: 'disabled',
          clip: { x: Math.round(box.x), y: Math.round(box.y), width: st.size[0], height: st.size[1] } });
      } else {
        await shot.screenshot({ path: target, animations: 'disabled' });
      }
      console.log(`  ${st.file}.png`);
    }
    await context.close();
  }
} finally {
  await browser.close();
}
