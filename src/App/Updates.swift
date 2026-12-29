import AppKit
import Shared

@MainActor
enum Updates {
    static let version = Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "0.0.0"
    private static let repository = "dogukannparlak/finder-context-tools"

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

    static func check() async throws {
        let alert = NSAlert()
        let api = "https://api.github.com/repos/\(repository)/releases/latest"
        guard let info = try await fetch(api, allowMissing: true) else {
            alert.messageText = label("No published releases.", "Henüz yayımlanmış sürüm yok.")
            alert.runModal()
            return
        }
        let decoder = JSONDecoder()
        decoder.keyDecodingStrategy = .convertFromSnakeCase
        let tag = try decoder.decode(Metadata.self, from: info).tagName
        let latest = tag.hasPrefix("v") ? String(tag.dropFirst()) : tag
        guard Release.newer(latest, than: version) else {
            alert.messageText = label("Up to date", "Uygulama güncel")
            alert.runModal()
            return
        }
        alert.messageText = "Finder Context Tools \(latest)"
        alert.informativeText = label("Download and verify the installer?", "Kurulum dosyası indirilip doğrulansın mı?")
        alert.addButton(withTitle: label("Download", "İndir"))
        alert.addButton(withTitle: label("Cancel", "Vazgeç"))
        guard alert.runModal() == .alertFirstButtonReturn else { return }
        let base = "https://github.com/\(repository)/releases/download/\(tag)/"
        let name = "FinderContextTools-\(latest).dmg"
        guard let manifest = try await fetch(base + "SHA256SUMS"),
              let text = String(data: manifest, encoding: .utf8),
              let data = try await fetch(base + name),
              Release.matches(data: data, name: name, manifest: text)
        else { throw CocoaError(.fileReadCorruptFile) }
        let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
        try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: false)
        let image = folder.appendingPathComponent(name)
        try data.write(to: image, options: .withoutOverwriting)
        guard NSWorkspace.shared.open(image) else { throw CocoaError(.fileReadUnknown) }
    }
}
