# Gebetszeiten – Befehle zum Bauen, Testen und für den Simulator.
#
#   make help        zeigt alle Befehle
#
# Build-Daten liegen auf der externen Platte „Extern“, wenn sie angesteckt ist, sonst lokal
# unter ~/Library/Developer/Xcode/DerivedData. Mit BUILD_ROOT=… lässt sich der Ort ändern.

PROJECT   := Gebetszeiten.xcodeproj
SCHEME    := Gebetszeiten
# Die Bundle-ID steht nur in project.yml (APP_BUNDLE_ID); bis zum Entwicklerkonto ein Platzhalter.
BUNDLE_ID := $(shell scripts/bundle-id)

# Simulator für Build, Tests und Abgleich: iPhone 18 Pro, entschieden am 10.11.2026
# (docs/OPEN-QUESTIONS.md). Ein anderer Simulator: make test SIM='iPhone 17'
SIM  ?= iPhone 18 Pro
DEST := platform=iOS Simulator,name=$(SIM)
# Simulator für den Abgleich mit design/screenshots/duo/ (Phase 10) und seine Haltung: open (innen, flach
# und quer) oder closed (außen). Auf- und zuklappen geht nur in Device Hub.
DUO_SIM ?= iPhone Duo
MODE    ?= open
# Simulator der Apple Watch (Phase 21): 46 mm wie die Referenzbilder design/screenshots/watch/ (208 × 248 pt), gekoppelt
# mit SIM. Ein anderer: make test WATCH_SIM='Apple Watch Ultra 4 (49mm)'
WATCH_SIM  ?= Apple Watch Series 12 (46mm)
WATCH_DEST := platform=watchOS Simulator,name=$(WATCH_SIM)
# Startargumente der Uhr für `make run-watch`; Standard ist watch/w-10.
WATCH_ARGS ?= -debugFixtureTimes -debugDate 2026-11-10 -debugTime 14:25
# Varianten für `make capture` (scripts/capture-matrix): <sprache>[-<größe>][-dark][-rtl]
VARIANTS ?= de tr en es

EXTERN     := /Volumes/Extern
BUILD_ROOT ?= $(if $(wildcard $(EXTERN)),$(EXTERN)/Builds/NamazVakti,$(HOME)/Library/Developer/Xcode/DerivedData/NamazVakti)
DERIVED    := $(BUILD_ROOT)/DerivedData
CORE_BUILD := $(BUILD_ROOT)/spm-PrayerCore
APP        := $(DERIVED)/Build/Products/Debug-iphonesimulator/Gebetszeiten.app
WATCH_APP  := $(DERIVED)/Build/Products/Debug-watchsimulator/GebetszeitenWatch.app
# Release-Archiv für TestFlight (`make archive`), wie die Build-Daten auf der externen Platte.
ARCHIVE    := $(BUILD_ROOT)/Archives/Gebetszeiten.xcarchive

# Startargumente für `make run`. Standard ist der Haupt-Screenshot iphone/10:
# Deutsch, Berlin, 10.11.2026, 14:25. Weitere Sätze stehen in docs/PROMPTS.md.
# Sprache und Region wie `LOC` im Prototyp (de-DE, tr-TR, en-GB, es-ES … seit Phase 15 alle 16, Spec § 9.10).
LANGUAGE  ?= de
LOCALE_de := de_DE
LOCALE_tr := tr_TR
LOCALE_en := en_GB
LOCALE_es := es_ES
LOCALE_fr := fr_FR
LOCALE_nl := nl_NL
LOCALE_bs := bs_BA
LOCALE_sq := sq_AL
LOCALE_ar := ar
LOCALE_ur := ur_PK
LOCALE_id := id_ID
LOCALE_ms := ms_MY
LOCALE_bn := bn_BD
LOCALE_fa := fa_IR
LOCALE_ru := ru_RU
LOCALE_it := it_IT
LOCALE    ?= $(LOCALE_$(LANGUAGE))
ARGS      ?= -debugSkipOnboarding -debugFixtureTimes -debugDate 2026-11-10 -debugTime 14:25
# Uhrzeit in der Statusleiste und Ziel für `make screenshot`.
TIME ?= 14:25
SHOT ?= screenshots-out/screenshot.png

XCODEBUILD := xcodebuild -project $(PROJECT) -scheme $(SCHEME) -destination '$(DEST)' -derivedDataPath '$(DERIVED)'
XCODEBUILD_WATCH := xcodebuild -project $(PROJECT) -scheme GebetszeitenWatch -destination '$(WATCH_DEST)' -derivedDataPath '$(DERIVED)'

.PHONY: help project strings check-strings check-icons build test test-core test-watch coverage archive boot run boot-watch run-watch statusbar screenshot compare compare-today compare-qibla compare-guide compare-walk compare-verses compare-qada compare-settings compare-system compare-language compare-duo compare-watch harness capture clean

help: ## Diese Übersicht
	@grep -E '^[a-z-]+:.*## ' $(MAKEFILE_LIST) | awk -F ':.*## ' '{printf "  make %-14s %s\n", $$1, $$2}'

project: ## Xcode-Projekt aus project.yml erzeugen
	xcodegen generate

strings: ## String Catalog und L10n.swift aus dem Prototyp neu erzeugen
	scripts/import-strings

check-strings: ## Prüfen, ob String Catalog und L10n.swift zum Prototyp passen
	scripts/import-strings --check

check-icons: ## Prüfen, ob App-Icons, Bildsatz AppMark und project.yml zu den Grundfarben passen (Phase 20)
	scripts/app-mark --check

build: project ## App für den Simulator bauen (samt der App für die Apple Watch, die sie einbettet)
	$(XCODEBUILD) build

test: project check-strings check-icons ## Alle Tests: iPhone-Simulator, dann Uhr-Simulator; vorher der Abgleich der Texte und Icons
	$(XCODEBUILD) test
	$(XCODEBUILD_WATCH) test

test-watch: project ## Nur die Tests der Uhr und PrayerCore auf watchOS (Phase 21)
	$(XCODEBUILD_WATCH) test

test-core: ## Nur PrayerCore, ohne Simulator
	swift test --package-path Packages/PrayerCore --scratch-path '$(CORE_BUILD)'

coverage: ## Testabdeckung von PrayerCore, Zeile für Zeile je Datei
	swift test --package-path Packages/PrayerCore --scratch-path '$(CORE_BUILD)' --enable-code-coverage
	xcrun llvm-cov report \
	  '$(CORE_BUILD)/debug/PrayerCoreTests.xctest/Contents/MacOS/PrayerCoreTests' \
	  -instr-profile '$(CORE_BUILD)/debug/codecov/default.profdata' \
	  '$(CURDIR)/Packages/PrayerCore/Sources/PrayerCore'

archive: project ## Release-Archiv für das iPhone ohne Signatur bauen und prüfen (scripts/check-archive)
	rm -rf '$(ARCHIVE)'
	xcodebuild archive -project $(PROJECT) -scheme $(SCHEME) -configuration Release \
	  -destination 'generic/platform=iOS' -derivedDataPath '$(DERIVED)' -archivePath '$(ARCHIVE)' \
	  CODE_SIGNING_ALLOWED=NO
	scripts/check-archive '$(ARCHIVE)'

boot: ## Simulator starten
	xcrun simctl boot '$(SIM)' 2>/dev/null || true
	xcrun simctl bootstatus '$(SIM)' -b

run: build boot ## App im Simulator starten (LANGUAGE=tr, ARGS='…' für andere Zustände)
	xcrun simctl install '$(SIM)' '$(APP)'
	xcrun simctl launch --terminate-running-process '$(SIM)' $(BUNDLE_ID) \
	  -AppleLanguages '($(LANGUAGE))' -AppleLocale $(LOCALE) $(ARGS)

boot-watch: ## Simulator der Uhr starten
	xcrun simctl boot '$(WATCH_SIM)' 2>/dev/null || true
	xcrun simctl bootstatus '$(WATCH_SIM)' -b

run-watch: project boot-watch ## App der Uhr im Simulator starten (LANGUAGE=tr, WATCH_ARGS='…' für andere Zustände)
	$(XCODEBUILD_WATCH) build
	xcrun simctl install '$(WATCH_SIM)' '$(WATCH_APP)'
	xcrun simctl launch --terminate-running-process '$(WATCH_SIM)' $(BUNDLE_ID).watchkitapp \
	  -AppleLanguages '($(LANGUAGE))' -AppleLocale $(LOCALE) $(WATCH_ARGS)

statusbar: ## Statusleiste wie in den Referenzbildern (TIME=14:25)
	xcrun simctl status_bar '$(SIM)' override --time '$(TIME)' \
	  --batteryState discharging --batteryLevel 100 --cellularBars 4 --wifiBars 3

screenshot: ## Screenshot des Simulators nach SHOT=…
	@mkdir -p '$(dir $(SHOT))'
	xcrun simctl io '$(SIM)' screenshot '$(SHOT)'

compare: build boot ## Bausteine wie in den Referenzbildern aufnehmen und danebenlegen (STATES='10 22' für einzelne)
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-catalog $(STATES)

compare-today: build boot ## Zeiten-Seite wie in den Referenzbildern (iphone/10–23) aufnehmen und danebenlegen (STATES='10 17' für einzelne)
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-today $(STATES)

compare-qibla: build boot ## Qibla-Seite wie in den Referenzbildern aufnehmen und danebenlegen (STATES='31' für einzelne)
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-qibla $(STATES)

compare-guide: build boot ## Anleitung wie in iphone/40 aufnehmen und danebenlegen, dazu 41 und 42, wenn aufgenommen
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-guide

compare-walk: build boot ## Gebet Schritt für Schritt wie in iphone/43–49 aufnehmen und danebenlegen (STATES='47 49-dark' für einzelne)
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-walk $(STATES)

compare-verses: build boot ## Verse wie in iphone/50 (hell) und 51 (dunkel) aufnehmen und danebenlegen
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-verses

compare-qada: build boot ## Nachholen wie in iphone/60 aufnehmen und danebenlegen, dazu 61, wenn aufgenommen
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-qada

compare-settings: build boot ## Einstellungen, Onboarding und Adhan wie in iphone/01–03, 70–81, 86 aufnehmen und danebenlegen (STATES='70 86' für einzelne)
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-settings $(STATES)

compare-system: build boot ## Widgets und Live-Aktivität wie in system/90–99 und carplay/cp-40–52 im Katalog aufnehmen und danebenlegen (STATES='93 cp50' für einzelne)
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-system $(STATES)

compare-language: build boot ## Eine Sprache gegen den Prototyp in derselben Sprache (LANGUAGE=ar STATES='10 43', REGION=ar_SA)
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/compare-language $(LANGUAGE) $(STATES)

compare-duo: build ## iPhone Duo wie in duo/* aufnehmen und danebenlegen (MODE=open|closed, STATES='10 85'); auf- und zuklappen in Device Hub
	xcrun simctl install '$(DUO_SIM)' '$(APP)'
	SIM='$(DUO_SIM)' scripts/compare-duo $(MODE) $(STATES)

compare-watch: project boot-watch ## App der Uhr wie in den Referenzbildern watch/w-10–w-40 aufnehmen und danebenlegen (STATES='10 30' für einzelne)
	$(XCODEBUILD_WATCH) build
	xcrun simctl install '$(WATCH_SIM)' '$(WATCH_APP)'
	WATCH_SIM='$(WATCH_SIM)' scripts/compare-watch $(STATES)

harness: build boot ## Skripte des UI-Hilfsprojekts ausführen (SCRIPTS='scripts/ui-harness/scripts/iphone-61-qada.txt …')
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/ui-harness/run $(SCRIPTS)

capture: build boot ## Jeden Bildschirm ganz aufnehmen, mit Prüfung der Bedienungshilfen (VARIANTS='de tr-ax5 de-dark de-rtl')
	xcrun simctl install '$(SIM)' '$(APP)'
	SIM='$(SIM)' scripts/capture-matrix $(VARIANTS)

clean: ## Build-Daten dieses Projekts löschen
	rm -rf '$(DERIVED)' '$(CORE_BUILD)'
