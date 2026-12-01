// Die Käufe der Unterstützung in App Store Connect (Phase 24, Spec § 15.2): 49 Stufen „Einmalig“ (Verbrauchsartikel) und
// das Abo „Monatlich“ in der Gruppe „Unterstützung“ – über die App Store Connect API, ohne fremde Abhängigkeit.
//
//   scripts/asc-support-products                         der Plan: alle Produkte mit ID, Preis und Texten, ohne Netz
//   scripts/asc-support-products status                  was in App Store Connect schon angelegt ist (nur lesen)
//   scripts/asc-support-products create --yes            Fehlendes anlegen (ohne die 13 hohen Stufen)
//       --include-high                                   auch die Stufen ab 1 499,99 € (erst nach Apples Freigabe)
//       --exclude-territories PAK,JOR,…                  in diesen Ländern keine Käufe (Kennungen wie /v1/territories)
//       --screenshot <png>                               Bildschirmfoto für die Prüfung an jedes neue Produkt hängen
//
// Der API-Schlüssel gehört dem Inhaber des Kontos; er legt ihn in App Store Connect an (Benutzer und Zugriff ›
// Integrationen, Rolle „App Manager“) und speichert die Datei `.p8` außerhalb des Repos. Das Skript liest:
//
//   ASC_KEY_ID      Schlüssel-ID
//   ASC_ISSUER_ID   Aussteller-ID
//   ASC_KEY_PATH    Pfad zur Datei AuthKey_….p8 (nicht im Repo)
//
// Es gibt den Schlüssel nie aus. Angelegtes bleibt: Die Produkt-IDs sind endgültig. Ein zweiter Lauf legt nichts doppelt
// an – vorhandene Produkte (gleiche Produkt-ID) überspringt er und fasst sie nicht an. Bricht ein Lauf mitten in einem
// Produkt ab, dieses Produkt in App Store Connect löschen (geht, solange es nicht eingereicht ist) und neu laufen lassen.
import CryptoKit
import Foundation

// MARK: - Der Plan

let appID = "6835351684"
let prefix = "de.mehmetyilmaz.gebetszeiten.support"
let monthlyID = "\(prefix).monthly"
let baseTerritory = "DEU"
/// Bis hierher ohne Apples Freigabe hoher Preispunkte.
let withoutApprovalUpToCents = 99_999

/// Die 49 Stufen in Cent, wie `SupportProducts.onceCents` (PrayerCore) und `TIP_LADDER` im Prototyp.
let onceCents: [Int] = {
    var cents: [Int] = []
    func add(_ from: Int, _ to: Int, _ step: Int) { cents += Array(stride(from: from, through: to, by: step)) }
    add(99, 999, 100); add(1_499, 4_999, 500); add(5_999, 9_999, 1_000); add(14_999, 49_999, 5_000)
    add(59_999, 99_999, 10_000); add(149_999, 499_999, 50_000); add(599_999, 999_999, 100_000)
    return cents
}()

func onceID(_ cents: Int) -> String { "\(prefix).once.\(String(format: "%04d", cents))" }
/// „2.99“ – so schreibt die API die Preise (`customerPrice`).
func apiPrice(_ cents: Int) -> String { "\(cents / 100).\(String(format: "%02d", cents % 100))" }
/// „2,99 €“ – der Referenzname in App Store Connect (höchstens 64 Zeichen, nur intern sichtbar).
func euro(_ cents: Int) -> String {
    let whole = cents / 100
    let grouped = whole >= 1_000 ? "\(whole / 1_000).\(String(format: "%03d", whole % 1_000))" : "\(whole)"
    return "\(grouped),\(String(format: "%02d", cents % 100)) €"
}

struct Localization { let locale: String; let name: String; let description: String }

/// Anzeigename (höchstens 35 Zeichen) und Beschreibung (höchstens 55) im Kauf-Fenster von iOS. DE, EN und TR wie in
/// `App/Support.storekit`; die übrigen sind KI-Entwürfe – vor dem Anlegen lesen lassen.
let onceTexts: [Localization] = [
    .init(locale: "de-DE", name: "Einmalige Unterstützung", description: "Freiwilliger Beitrag, schaltet nichts frei"),
    .init(locale: "en-US", name: "One-time support", description: "A voluntary contribution, unlocks nothing"),
    .init(locale: "en-GB", name: "One-time support", description: "A voluntary contribution, unlocks nothing"),
    .init(locale: "tr", name: "Tek seferlik destek", description: "Gönüllü katkı, hiçbir şeyin kilidini açmaz"),
    .init(locale: "es-ES", name: "Apoyo único", description: "Aportación voluntaria, no desbloquea nada"),
    .init(locale: "fr-FR", name: "Soutien ponctuel", description: "Contribution volontaire, ne débloque rien"),
    .init(locale: "nl-NL", name: "Eenmalige steun", description: "Vrijwillige bijdrage, ontgrendelt niets"),
    .init(locale: "ar-SA", name: "دعم لمرة واحدة", description: "مساهمة طوعية لا تفتح أي ميزة"),
    .init(locale: "id", name: "Dukungan sekali", description: "Kontribusi sukarela, tidak membuka apa pun"),
    .init(locale: "ms", name: "Sokongan sekali", description: "Sumbangan sukarela, tidak membuka apa-apa"),
    .init(locale: "ru", name: "Разовая поддержка", description: "Добровольный вклад, ничего не открывает"),
    .init(locale: "it", name: "Sostegno una tantum", description: "Contributo volontario, non sblocca nulla"),
]
let monthlyTexts: [Localization] = [
    .init(locale: "de-DE", name: "Monatliche Unterstützung", description: "Jeden Monat; Dank: Abzeichen und goldenes Icon"),
    .init(locale: "en-US", name: "Monthly support", description: "Every month; thanks: badge and golden icon"),
    .init(locale: "en-GB", name: "Monthly support", description: "Every month; thanks: badge and golden icon"),
    .init(locale: "tr", name: "Aylık destek", description: "Her ay; teşekkür: rozet ve altın simge"),
    .init(locale: "es-ES", name: "Apoyo mensual", description: "Cada mes; gracias: insignia e icono dorado"),
    .init(locale: "fr-FR", name: "Soutien mensuel", description: "Chaque mois ; merci : badge et icône dorée"),
    .init(locale: "nl-NL", name: "Maandelijkse steun", description: "Elke maand; dank: badge en gouden icoon"),
    .init(locale: "ar-SA", name: "دعم شهري", description: "كل شهر؛ شكرًا: شارة وأيقونة ذهبية"),
    .init(locale: "id", name: "Dukungan bulanan", description: "Tiap bulan; terima kasih: lencana dan ikon emas"),
    .init(locale: "ms", name: "Sokongan bulanan", description: "Setiap bulan; terima kasih: lencana dan ikon emas"),
    .init(locale: "ru", name: "Ежемесячная поддержка", description: "Каждый месяц; спасибо: значок и золотая иконка"),
    .init(locale: "it", name: "Sostegno mensile", description: "Ogni mese; grazie: badge e icona dorata"),
]
/// Name der Abo-Gruppe je Sprache.
let groupReferenceName = "Unterstützung"
let groupTexts: [(locale: String, name: String)] = [
    ("de-DE", "Unterstützung"), ("en-US", "Support"), ("en-GB", "Support"), ("tr", "Destek"), ("es-ES", "Apoyo"),
    ("fr-FR", "Soutien"), ("nl-NL", "Steun"), ("ar-SA", "الدعم"), ("id", "Dukungan"), ("ms", "Sokongan"),
    ("ru", "Поддержка"), ("it", "Sostegno"),
]
/// Hinweis für die Prüfung (docs/APP-STORE.md, „Hinweis für die Prüfung der Käufe“).
let reviewNote = """
Vaqt is free; nothing in the app is locked. Settings › Support Vaqt offers voluntary support: a one-time purchase in \
fixed amounts (consumables; minus and plus step through the tiers, starting at €2.99) and a monthly subscription of \
€1.99. The purchases unlock no features. As a thank-you, subscribers get a "Supporter" badge, a golden heart in the top \
bar of the Prayers tab and an optional golden app icon (Settings › Style). Without a subscription, a small banner on the \
Times page reminds people every 10 days that they can support the app; it can be closed and never appears while a \
subscription is active. Restore Purchases and the subscription terms with links to the Terms of Use (Apple's standard \
EULA) and the Privacy Policy are on the same page.
"""

// MARK: - Argumente

struct Options {
    var mode = "plan"
    var includeHigh = false
    var excluded: Set<String> = []
    var screenshot: URL?
    var confirmed = false
}

func parse(_ arguments: [String]) -> Options {
    var options = Options()
    var rest = arguments[...]
    if let first = rest.first, !first.hasPrefix("-") {
        options.mode = first
        rest = rest.dropFirst()
    }
    while let argument = rest.popFirst() {
        switch argument {
        case "--include-high": options.includeHigh = true
        case "--yes": options.confirmed = true
        case "--exclude-territories":
            let list = rest.popFirst() ?? ""
            options.excluded = Set(list.split(separator: ",").map { $0.trimmingCharacters(in: .whitespaces).uppercased() })
        case "--screenshot":
            options.screenshot = rest.popFirst().map { URL(fileURLWithPath: $0) }
        default:
            fail("unbekanntes Argument \(argument)")
        }
    }
    guard ["plan", "status", "create"].contains(options.mode) else { fail("unbekannte Aufgabe \(options.mode) (plan, status, create)") }
    return options
}

func fail(_ message: String) -> Never {
    FileHandle.standardError.write(Data("asc-support-products: \(message)\n".utf8))
    exit(1)
}

// MARK: - Plan ausgeben

func printPlan(_ options: Options) {
    let tiers = onceCents.filter { options.includeHigh || $0 <= withoutApprovalUpToCents }
    print("App \(appID), Basisland \(baseTerritory), Familienfreigabe aus, Steuerkategorie wie die App")
    print("")
    print("Einmalig – Verbrauchsartikel (\(tiers.count) von \(onceCents.count)\(options.includeHigh ? "" : "; ohne die 13 hohen Stufen, dafür --include-high"))")
    for cents in onceCents {
        let high = cents > withoutApprovalUpToCents
        let mark = high ? (options.includeHigh ? "  hoch, braucht Apples Freigabe" : "  hoch – nicht in diesem Lauf") : ""
        print("  \(onceID(cents).padding(toLength: 52, withPad: " ", startingAt: 0)) \(euro(cents).padding(toLength: 12, withPad: " ", startingAt: 0)) „Einmalig \(euro(cents))“\(mark)")
    }
    print("")
    print("Monatlich – Abo mit automatischer Verlängerung, 1 Monat, Gruppe „\(groupReferenceName)“")
    print("  \(monthlyID.padding(toLength: 52, withPad: " ", startingAt: 0)) 1,99 €       „Monatlich 1,99 €“")
    print("")
    print("Texte im Kauf-Fenster (Name höchstens 35, Beschreibung höchstens 55 Zeichen):")
    for (once, monthly) in zip(onceTexts, monthlyTexts) {
        print("  \(once.locale.padding(toLength: 6, withPad: " ", startingAt: 0)) \(once.name) – \(once.description)")
        print("         \(monthly.name) – \(monthly.description)")
        if once.name.count > 35 || once.description.count > 55 || monthly.name.count > 35 || monthly.description.count > 55 {
            print("         ⚠︎ zu lang")
        }
    }
    print("")
    print("Länder: \(options.excluded.isEmpty ? "alle" : "alle außer \(options.excluded.sorted().joined(separator: ", "))")")
    print("Bildschirmfoto für die Prüfung: \(options.screenshot?.path ?? "keins (später von Hand)")")
    print("Hinweis für die Prüfung: \(reviewNote.count) Zeichen")
}

// MARK: - App Store Connect API

final class API: @unchecked Sendable {
    private let keyID: String
    private let issuerID: String
    private let key: P256.Signing.PrivateKey
    private var cachedToken: (value: String, expires: Date)?
    private let base = URL(string: "https://api.appstoreconnect.apple.com")!

    init() {
        let env = ProcessInfo.processInfo.environment
        guard let keyID = env["ASC_KEY_ID"], let issuerID = env["ASC_ISSUER_ID"], let path = env["ASC_KEY_PATH"],
              !keyID.isEmpty, !issuerID.isEmpty, !path.isEmpty
        else { fail("ASC_KEY_ID, ASC_ISSUER_ID und ASC_KEY_PATH setzen (siehe Kopf des Skripts)") }
        let repo = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent().standardizedFileURL.path
        let keyPath = URL(fileURLWithPath: (path as NSString).expandingTildeInPath).standardizedFileURL.path
        if keyPath.hasPrefix(repo + "/") { fail("der Schlüssel liegt im Repo – bitte außerhalb ablegen") }
        guard let pem = try? String(contentsOfFile: keyPath, encoding: .utf8),
              let key = try? P256.Signing.PrivateKey(pemRepresentation: pem)
        else { fail("Schlüssel unter ASC_KEY_PATH nicht lesbar") }
        self.keyID = keyID
        self.issuerID = issuerID
        self.key = key
    }

    /// JWT mit ES256, 19 Minuten gültig (Apple erlaubt höchstens 20).
    private func token() throws -> String {
        if let cached = cachedToken, cached.expires > Date().addingTimeInterval(60) { return cached.value }
        let now = Int(Date().timeIntervalSince1970)
        let header = try JSONSerialization.data(withJSONObject: ["alg": "ES256", "kid": keyID, "typ": "JWT"])
        let payload = try JSONSerialization.data(withJSONObject: [
            "iss": issuerID, "iat": now, "exp": now + 1_140, "aud": "appstoreconnect-v1",
        ] as [String: Any])
        let input = base64URL(header) + "." + base64URL(payload)
        let signature = try key.signature(for: Data(input.utf8)).rawRepresentation
        let value = input + "." + base64URL(signature)
        cachedToken = (value, Date().addingTimeInterval(1_140))
        return value
    }

    private func base64URL(_ data: Data) -> String {
        data.base64EncodedString().replacingOccurrences(of: "+", with: "-").replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "=", with: "")
    }

    @discardableResult
    func send(_ method: String, _ path: String, _ body: [String: Any]? = nil) async throws -> [String: Any] {
        let url = path.hasPrefix("http") ? URL(string: path)! : URL(string: path, relativeTo: base)!
        for attempt in 1...5 {
            var request = URLRequest(url: url)
            request.httpMethod = method
            request.setValue("Bearer \(try token())", forHTTPHeaderField: "Authorization")
            if let body {
                request.setValue("application/json", forHTTPHeaderField: "Content-Type")
                request.httpBody = try JSONSerialization.data(withJSONObject: body)
            }
            let (data, response) = try await URLSession.shared.data(for: request)
            let status = (response as? HTTPURLResponse)?.statusCode ?? 0
            if status == 429 || status >= 500 {
                // Zu viele Anfragen oder ein Fehler bei Apple: kurz warten und noch einmal.
                try await Task.sleep(for: .seconds(Double(attempt * 5)))
                continue
            }
            let json = (try? JSONSerialization.jsonObject(with: data)) as? [String: Any] ?? [:]
            guard (200..<300).contains(status) else {
                let errors = (json["errors"] as? [[String: Any]] ?? []).map { "\($0["title"] ?? ""): \($0["detail"] ?? "")" }
                throw NSError(domain: "ASC", code: status, userInfo: [
                    NSLocalizedDescriptionKey: "\(method) \(url.path) → \(status) \(errors.joined(separator: "; "))",
                ])
            }
            return json
        }
        throw NSError(domain: "ASC", code: 429, userInfo: [NSLocalizedDescriptionKey: "\(method) \(url.path): zu viele Versuche"])
    }

    /// Alle Seiten einer Liste (`links.next`).
    func all(_ path: String) async throws -> (data: [[String: Any]], included: [[String: Any]]) {
        var data: [[String: Any]] = []
        var included: [[String: Any]] = []
        var next: String? = path
        while let current = next {
            let page = try await send("GET", current)
            data += page["data"] as? [[String: Any]] ?? []
            included += page["included"] as? [[String: Any]] ?? []
            next = (page["links"] as? [String: Any])?["next"] as? String
        }
        return (data, included)
    }
}

func attributes(_ object: [String: Any]) -> [String: Any] { object["attributes"] as? [String: Any] ?? [:] }
func identifier(_ object: [String: Any]) -> String { object["id"] as? String ?? "" }
func relation(_ type: String, _ id: String) -> [String: Any] { ["data": ["type": type, "id": id]] }

// MARK: - Lesen

struct Existing {
    var purchases: [String: (id: String, state: String)] = [:]
    var group: (id: String, name: String)?
    var subscription: (id: String, state: String)?
}

func readExisting(_ api: API) async throws -> Existing {
    var existing = Existing()
    for purchase in try await api.all("/v1/apps/\(appID)/inAppPurchasesV2?limit=200").data {
        let attrs = attributes(purchase)
        if let productID = attrs["productId"] as? String {
            existing.purchases[productID] = (identifier(purchase), attrs["state"] as? String ?? "?")
        }
    }
    let groups = try await api.all("/v1/apps/\(appID)/subscriptionGroups?include=subscriptions&limit=200")
    if let group = groups.data.first(where: { attributes($0)["referenceName"] as? String == groupReferenceName }) {
        existing.group = (identifier(group), groupReferenceName)
    }
    if let subscription = groups.included.first(where: {
        $0["type"] as? String == "subscriptions" && attributes($0)["productId"] as? String == monthlyID
    }) {
        existing.subscription = (identifier(subscription), attributes(subscription)["state"] as? String ?? "?")
    }
    return existing
}

func printStatus(_ existing: Existing, _ options: Options) {
    print("In App Store Connect (App \(appID)):")
    var missing = 0
    for cents in onceCents {
        let id = onceID(cents)
        if let found = existing.purchases[id] {
            print("  \(id.padding(toLength: 52, withPad: " ", startingAt: 0)) \(found.state)")
        } else {
            missing += 1
            let later = cents > withoutApprovalUpToCents && !options.includeHigh ? " (hoch, später)" : ""
            print("  \(id.padding(toLength: 52, withPad: " ", startingAt: 0)) fehlt\(later)")
        }
    }
    print("  Gruppe „\(groupReferenceName)“: \(existing.group == nil ? "fehlt" : "vorhanden")")
    print("  \(monthlyID.padding(toLength: 52, withPad: " ", startingAt: 0)) \(existing.subscription?.state ?? "fehlt")")
    let others = existing.purchases.keys.filter { !$0.hasPrefix(prefix) }.sorted()
    if !others.isEmpty { print("  Andere Käufe der App: \(others.joined(separator: ", "))") }
    print("\(missing) Stufen fehlen.")
}

// MARK: - Anlegen

func territories(_ api: API, excluding excluded: Set<String>) async throws -> [String] {
    let all = try await api.all("/v1/territories?limit=200").data.map(identifier)
    let unknown = excluded.subtracting(all)
    if !unknown.isEmpty { fail("unbekannte Länder: \(unknown.sorted().joined(separator: ", "))") }
    return all.filter { !excluded.contains($0) }
}

/// Der Preispunkt im Basisland mit diesem Preis („2.99“).
func pricePoint(_ api: API, path: String, price: String) async throws -> String {
    let points = try await api.all("\(path)?filter%5Bterritory%5D=\(baseTerritory)&limit=200").data
    guard let point = points.first(where: { attributes($0)["customerPrice"] as? String == price }) else {
        throw NSError(domain: "ASC", code: 0, userInfo: [NSLocalizedDescriptionKey: "kein Preispunkt \(price) in \(baseTerritory) unter \(path)"])
    }
    return identifier(point)
}

/// Lädt das Bildschirmfoto für die Prüfung hoch (Reservieren, Teile hochladen, bestätigen).
func uploadScreenshot(_ api: API, file: URL, type: String, relationship: String, relatedType: String, relatedID: String) async throws {
    let bytes = try Data(contentsOf: file)
    let reserved = try await api.send("POST", "/v1/\(type)", ["data": [
        "type": type,
        "attributes": ["fileName": file.lastPathComponent, "fileSize": bytes.count],
        "relationships": [relationship: relation(relatedType, relatedID)],
    ]])
    guard let object = reserved["data"] as? [String: Any] else { return }
    for operation in attributes(object)["uploadOperations"] as? [[String: Any]] ?? [] {
        guard let urlString = operation["url"] as? String, let url = URL(string: urlString),
              let offset = operation["offset"] as? Int, let length = operation["length"] as? Int
        else { continue }
        var request = URLRequest(url: url)
        request.httpMethod = operation["method"] as? String ?? "PUT"
        for header in operation["requestHeaders"] as? [[String: String]] ?? [] {
            if let name = header["name"], let value = header["value"] { request.setValue(value, forHTTPHeaderField: name) }
        }
        let (_, response) = try await URLSession.shared.upload(for: request, from: bytes.subdata(in: offset..<offset + length))
        guard let http = response as? HTTPURLResponse, (200..<300).contains(http.statusCode) else {
            throw NSError(domain: "ASC", code: 0, userInfo: [NSLocalizedDescriptionKey: "Hochladen des Bildschirmfotos fehlgeschlagen"])
        }
    }
    let checksum = Insecure.MD5.hash(data: bytes).map { String(format: "%02x", $0) }.joined()
    try await api.send("PATCH", "/v1/\(type)/\(identifier(object))", ["data": [
        "type": type, "id": identifier(object), "attributes": ["uploaded": true, "sourceFileChecksum": checksum],
    ]])
}

func createOnce(_ api: API, cents: Int, territories: [String], options: Options) async throws {
    let created = try await api.send("POST", "/v2/inAppPurchases", ["data": [
        "type": "inAppPurchases",
        "attributes": [
            "name": "Einmalig \(euro(cents))", "productId": onceID(cents), "inAppPurchaseType": "CONSUMABLE",
            "reviewNote": reviewNote, "familySharable": false,
        ] as [String: Any],
        "relationships": ["app": relation("apps", appID)],
    ]])
    let id = identifier(created["data"] as? [String: Any] ?? [:])
    for text in onceTexts {
        try await api.send("POST", "/v1/inAppPurchaseLocalizations", ["data": [
            "type": "inAppPurchaseLocalizations",
            "attributes": ["locale": text.locale, "name": text.name, "description": text.description],
            "relationships": ["inAppPurchaseV2": relation("inAppPurchases", id)],
        ]])
    }
    // Preis im Basisland; die übrigen Länder gleicht Apple an.
    let point = try await pricePoint(api, path: "/v2/inAppPurchases/\(id)/pricePoints", price: apiPrice(cents))
    try await api.send("POST", "/v1/inAppPurchasePriceSchedules", [
        "data": [
            "type": "inAppPurchasePriceSchedules",
            "relationships": [
                "inAppPurchase": relation("inAppPurchases", id),
                "baseTerritory": relation("territories", baseTerritory),
                "manualPrices": ["data": [["type": "inAppPurchasePrices", "id": "${price}"]]],
            ],
        ],
        "included": [[
            "type": "inAppPurchasePrices", "id": "${price}",
            "attributes": ["startDate": NSNull()],
            "relationships": ["inAppPurchasePricePoint": relation("inAppPurchasePricePoints", point)],
        ]],
    ])
    try await api.send("POST", "/v1/inAppPurchaseAvailabilities", ["data": [
        "type": "inAppPurchaseAvailabilities",
        "attributes": ["availableInNewTerritories": options.excluded.isEmpty],
        "relationships": [
            "inAppPurchase": relation("inAppPurchases", id),
            "availableTerritories": ["data": territories.map { ["type": "territories", "id": $0] }],
        ],
    ]])
    if let screenshot = options.screenshot {
        try await uploadScreenshot(api, file: screenshot, type: "inAppPurchaseAppStoreReviewScreenshots",
                                   relationship: "inAppPurchaseV2", relatedType: "inAppPurchases", relatedID: id)
    }
}

func createMonthly(_ api: API, existing: Existing, territories: [String], options: Options) async throws {
    var groupID = existing.group?.id
    if groupID == nil {
        let group = try await api.send("POST", "/v1/subscriptionGroups", ["data": [
            "type": "subscriptionGroups", "attributes": ["referenceName": groupReferenceName],
            "relationships": ["app": relation("apps", appID)],
        ]])
        groupID = identifier(group["data"] as? [String: Any] ?? [:])
        for text in groupTexts {
            try await api.send("POST", "/v1/subscriptionGroupLocalizations", ["data": [
                "type": "subscriptionGroupLocalizations", "attributes": ["locale": text.locale, "name": text.name],
                "relationships": ["subscriptionGroup": relation("subscriptionGroups", groupID!)],
            ]])
        }
        print("  Gruppe „\(groupReferenceName)“ angelegt")
    }
    guard existing.subscription == nil, let groupID else { return }
    let created = try await api.send("POST", "/v1/subscriptions", ["data": [
        "type": "subscriptions",
        "attributes": [
            "name": "Monatlich 1,99 €", "productId": monthlyID, "familySharable": false,
            "subscriptionPeriod": "ONE_MONTH", "groupLevel": 1, "reviewNote": reviewNote,
        ] as [String: Any],
        "relationships": ["group": relation("subscriptionGroups", groupID)],
    ]])
    let id = identifier(created["data"] as? [String: Any] ?? [:])
    for text in monthlyTexts {
        try await api.send("POST", "/v1/subscriptionLocalizations", ["data": [
            "type": "subscriptionLocalizations",
            "attributes": ["locale": text.locale, "name": text.name, "description": text.description],
            "relationships": ["subscription": relation("subscriptions", id)],
        ]])
    }
    // 1,99 € im Basisland und der angeglichene Preis in jedem anderen Land, in dem es das Abo gibt.
    let point = try await pricePoint(api, path: "/v1/subscriptions/\(id)/pricePoints", price: "1.99")
    let equalized = try await api.all("/v1/subscriptionPricePoints/\(point)/equalizations?include=territory&limit=200").data
    var points: [(territory: String, point: String)] = [(baseTerritory, point)]
    for candidate in equalized {
        let territory = ((candidate["relationships"] as? [String: Any])?["territory"] as? [String: Any])
            .flatMap { ($0["data"] as? [String: Any])?["id"] as? String }
        if let territory, territories.contains(territory), territory != baseTerritory {
            points.append((territory, identifier(candidate)))
        }
    }
    for entry in points {
        try await api.send("POST", "/v1/subscriptionPrices", ["data": [
            "type": "subscriptionPrices",
            "attributes": ["startDate": NSNull(), "preserveCurrentPrice": false],
            "relationships": [
                "subscription": relation("subscriptions", id),
                "subscriptionPricePoint": relation("subscriptionPricePoints", entry.point),
                "territory": relation("territories", entry.territory),
            ],
        ]])
    }
    try await api.send("POST", "/v1/subscriptionAvailabilities", ["data": [
        "type": "subscriptionAvailabilities",
        "attributes": ["availableInNewTerritories": options.excluded.isEmpty],
        "relationships": [
            "subscription": relation("subscriptions", id),
            "availableTerritories": ["data": territories.map { ["type": "territories", "id": $0] }],
        ],
    ]])
    if let screenshot = options.screenshot {
        try await uploadScreenshot(api, file: screenshot, type: "subscriptionAppStoreReviewScreenshots",
                                   relationship: "subscription", relatedType: "subscriptions", relatedID: id)
    }
    print("  \(monthlyID) angelegt (\(points.count) Länder mit Preis)")
}

// MARK: - Ablauf

let options = parse(Array(CommandLine.arguments.dropFirst()))
do {
    switch options.mode {
    case "plan":
        printPlan(options)
        print("")
        print("Nichts angelegt. Stand in App Store Connect: `status`; anlegen: `create --yes` (siehe Kopf des Skripts).")
    case "status":
        let api = API()
        printStatus(try await readExisting(api), options)
    default:
        guard options.confirmed else {
            printPlan(options)
            fail("zum Anlegen --yes angeben – die Produkt-IDs sind danach endgültig")
        }
        if let screenshot = options.screenshot, !FileManager.default.fileExists(atPath: screenshot.path) {
            fail("Bildschirmfoto nicht gefunden: \(screenshot.path)")
        }
        let api = API()
        let existing = try await readExisting(api)
        let available = try await territories(api, excluding: options.excluded)
        print("Länder mit Käufen: \(available.count)")
        for cents in onceCents where options.includeHigh || cents <= withoutApprovalUpToCents {
            let id = onceID(cents)
            if existing.purchases[id] != nil {
                print("  \(id) vorhanden – übersprungen")
                continue
            }
            try await createOnce(api, cents: cents, territories: available, options: options)
            print("  \(id) angelegt (\(euro(cents)))")
        }
        try await createMonthly(api, existing: existing, territories: available, options: options)
        print("Fertig. Danach in App Store Connect prüfen: Status der Käufe, Bildschirmfotos, Texte.")
    }
} catch {
    fail(error.localizedDescription)
}
