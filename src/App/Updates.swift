import AppKit
import OSLog
import Shared

@MainActor
enum Updates {
    static let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "0.0.0"
    private static let repository = "dogukannparlak/finder-context-tools"

    private static var scheduler: Task<Void, Never>?
    private static var busy = false

    static func start() {
        stop()
        guard UserDefaults.standard.object(forKey: "automaticUpdates") as? Bool ?? true else { return }
        scheduler = Task {
            while !Task.isCancelled {
                let last = UserDefaults.standard.object(forKey: "lastUpdateCheck") as? Date
                if Release.due(last: last) {
                    do { try await check(automatic: true) } catch {
                        log.error("Update check failed: \(error.localizedDescription, privacy: .private)")
                    }
                }
                try? await Task.sleep(for: .seconds(3600))
            }
        }
    }

    static func stop() {
        scheduler?.cancel()
        scheduler = nil
    }

    private struct Metadata: Decodable {
        let tagName: String
    }

    private static func fetch(_ path: String, allowMissing: Bool = false) async throws -> Data? {
        guard let url = URL(string: path) else { throw URLError(.badURL) }
        let (data, response) = try await URLSession.shared.data(from: url)
        let status = (response as? HTTPURLResponse)?.statusCode
        if allowMissing && status == 404 { return nil }
        guard status == 200 else { throw URLError(.badServerResponse) }
        return data
    }

    static func check(automatic: Bool = false) async throws {
        guard !busy else { return }
        busy = true
        defer { busy = false }
        let alert = NSAlert()
        let api = "https://api.github.com/repos/\(repository)/releases/latest"
        guard let info = try await fetch(api, allowMissing: true) else {
            if automatic { return }
            alert.messageText = label("No published releases.", "Henüz yayımlanmış sürüm yok.")
            alert.runModal()
            return
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let tag = try decoder.decode(Metadata.self, from: info).tagName
        let latest = tag.hasPrefix("v") ? String(tag.dropFirst()) : tag
        try Task.checkCancellation()
        UserDefaults.standard.set(Date.now, forKey: "lastUpdateCheck")
        guard Release.newer(latest, than: version) else {
            if automatic { return }
            alert.messageText = label("Up to date", "Uygulama güncel")
            alert.runModal()
            return
        }
        NSApp.activate()
        alert.messageText = "Finder Context Tools \(latest)"
        alert.informativeText = label("Download, verify, install and restart?",
                                      "Güncelleme indirilip doğrulansın, kurulsun ve uygulama yeniden başlatılsın mı?")
        alert.addButton(withTitle: label("Update and Restart", "Güncelle ve Yeniden Başlat"))
        alert.addButton(withTitle: label("Cancel", "Vazgeç"))
        guard alert.runModal() == .alertFirstButtonReturn else { return }
        do { try await install(tag: tag, latest: latest) } catch {
            NSApp.activate()
            NSAlert(error: error).runModal()
        }
    }

    private static func install(tag: String, latest: String) async throws {
        let base = "https://github.com/\(repository)/releases/download/\(tag)/"
        let name = "FinderContextTools-\(latest).dmg"
        guard let manifest = try await fetch(base + "SHA256SUMS"),
              let text = String(data: manifest, encoding: .utf8),
              let data = try await fetch(base + name),
              Release.matches(data: data, name: name, manifest: text)
        else { throw CocoaError(.fileReadCorruptFile) }
        let installed = Bundle.main.bundleURL
        let staged = try await Task.detached(priority: .userInitiated) {
            try Installer.prepare(data: data, installed: installed, version: latest)
        }.value
        var preserveBackup = false
        defer {
            if !preserveBackup { try? FileManager.default.removeItem(at: staged.deletingLastPathComponent()) }
        }
        try Task.checkCancellation()
        try Installer.swap(installed, staged)
        preserveBackup = true
        let config = NSWorkspace.OpenConfiguration()
        config.createsNewApplicationInstance = true
        do {
            _ = try await NSWorkspace.shared.openApplication(at: installed, configuration: config)
        } catch {
            try Installer.swap(installed, staged)
            preserveBackup = false
            throw error
        }
        try? FileManager.default.removeItem(at: staged.deletingLastPathComponent())
        NSApp.terminate(nil)
    }
}
