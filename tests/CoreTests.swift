import Testing
import Foundation
import Shared

private func temporaryFolder(_ body: (URL) throws -> Void) throws {
    let folder = FileManager.default.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try FileManager.default.createDirectory(at: folder, withIntermediateDirectories: false)
    defer { try? FileManager.default.removeItem(at: folder) }
    try body(folder)
}

@Test func selectionAndVisibility() throws {
    let root = URL(fileURLWithPath: "/")
    #expect(Context.item([]) == nil)
    #expect(Context.item([root, root]) == nil)
    #expect(Context.item([root]) == .folder)
    var prefs = Preferences()
    #expect(!prefs.visible(.parent, at: root, in: .background))
    #expect(!prefs.visible(.delete, at: root, in: .file))
    #expect(!prefs.visible(.paste, at: root, in: .folder))
    try temporaryFolder { url in
        prefs.queued = try Item(url)
        #expect(prefs.visible(.paste, at: url, in: .background))
        #expect(prefs.visible(.paste, at: url, in: .folder))
        #expect(prefs.visible(.parent, at: url, in: .background))
        #expect(!prefs.visible(.newFolder, at: url, in: .background))
        #expect(!prefs.visible(.hidden, at: url, in: .folder))
        #expect(!prefs.visible(.terminal, at: url, in: .file))
        let data = try JSONEncoder().encode(prefs)
        #expect(try JSONDecoder().decode(Preferences.self, from: data).queued == prefs.queued)
    }
}

@Test func fileRules() {
    let url = URL(fileURLWithPath: "/tmp/A.MD")
    var prefs = Preferences()
    prefs.rules[.cut, default: Rule()].extensions = "txt, .md"
    #expect(prefs.visible(.cut, at: url, in: .file))
    prefs.rules[.cut]?.exclude = true
    #expect(!prefs.visible(.cut, at: url, in: .file))
    #expect(prefs.visible(.cut, at: url, in: .folder))
}

@Test(arguments: ["", "  ", ".", "..", "../x", "a/b", "bad:name", "\0"])
func invalidNames(_ value: String) { #expect(!Files.valid(value)) }

@Test func templatesAndConflicts() throws {
    try temporaryFolder { folder in
        for (name, next) in [("notes.md", "notes 2.md"), (".env", ".env 2"), ("LICENSE", "LICENSE 2")] {
            let url = try Files.create(in: folder, name: name)
            try Data("original".utf8).write(to: url)
            #expect(throws: (any Error).self) { try Files.create(in: folder, name: name) }
            #expect(try Files.create(in: folder, name: name, numbered: true).lastPathComponent == next)
            #expect(try String(contentsOf: url, encoding: .utf8) == "original")
        }
    }
}

@Test func exclusiveMove() throws {
    try temporaryFolder { folder in
        let destination = try Files.create(in: folder, name: "target", directory: true)
        let file = try Files.create(in: folder, name: "item")
        let item = try Item(file)
        try Files.create(in: destination, name: "item")
        #expect(throws: (any Error).self) { try item.move(into: destination) }
        try item.verify()
        let other = try Files.create(in: folder, name: "other", directory: true)
        try item.move(into: other)
        #expect(FileManager.default.fileExists(atPath: other.appendingPathComponent("item").path))
        try Files.create(in: folder, name: "item")
        #expect(throws: (any Error).self) { try item.verify() }
        #expect(throws: (any Error).self) { try Item(folder).move(into: other) }
    }
}

@Test func escaping() {
    #expect(Applications.escaped("/a b/'$") == "'/a b/'\\''$'")
}

@Test func releaseChecks() {
    let digest = "e3b0c44298fc1c149afbf4c8996fb92427ae41e4649b934ca495991b7852b855  test.dmg"
    #expect(Release.matches(data: Data(), name: "test.dmg", manifest: digest))
    #expect(!Release.matches(data: Data([1]), name: "test.dmg", manifest: digest))
    #expect(!Release.matches(data: Data(), name: "other.dmg", manifest: digest))
    #expect(Release.newer("0.10.0", than: "0.9.1"))
    #expect(!Release.newer("../1.1", than: "0.9.1"))
}

@Test func translations() throws {
    let root = URL(fileURLWithPath: #filePath).deletingLastPathComponent().deletingLastPathComponent()
    let source = root.appendingPathComponent("src")
    let files = try #require(FileManager.default.enumerator(at: source, includingPropertiesForKeys: nil))
    let pattern = try NSRegularExpression(pattern: #"\blabel\("([^"]+)"\)"#)
    var keys = Set<String>()
    for case let url as URL in files where url.pathExtension == "swift" {
        let text = try String(contentsOf: url, encoding: .utf8)
        for match in pattern.matches(in: text, range: NSRange(text.startIndex..., in: text)) {
            keys.insert((text as NSString).substring(with: match.range(at: 1)))
        }
    }
    #expect(keys.contains("Language"))
    for locale in ["en", "tr"] {
        let catalog = source.appendingPathComponent("Localization/\(locale).lproj/Localizable.strings")
        let plist = try PropertyListSerialization.propertyList(from: Data(contentsOf: catalog), format: nil)
        let strings = try #require(plist as? [String: String])
        #expect(Set(strings.keys) == keys)
        #expect(strings.values.allSatisfy { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty })
        #expect(strings["New"] == (locale == "tr" ? "Yeni" : "New"))
        let path = source.appendingPathComponent("App/\(locale).lproj/InfoPlist.strings")
        let data = try Data(contentsOf: path)
        let values = try PropertyListSerialization.propertyList(from: data, format: nil) as? [String: String]
        #expect(values?["NSAppleEventsUsageDescription"]?.isEmpty == false)
    }
}

@Test func updateSchedule() {
    let now = Date.now
    #expect(Release.due(last: nil))
    #expect(!Release.due(last: now.addingTimeInterval(-86_399), now: now))
    #expect(Release.due(last: now.addingTimeInterval(-86_400), now: now))
    #expect(Release.due(last: now.addingTimeInterval(60), now: now))
}

@Test(arguments: ["0.1.1-beta", "+2.0.0", "01.0.0", "1.0", "1.0.0/other", "0.1.0", "0.0.9"])
func rejectInvalidOrOldVersions(_ version: String) {
    #expect(!Release.newer(version, than: "0.1.0"))
}

@Test func installerRollback() throws {
    try temporaryFolder { folder in
        let installed = try Files.create(in: folder, name: "installed")
        let candidate = try Files.create(in: folder, name: "candidate")
        try Data("previous".utf8).write(to: installed)
        try Data("current".utf8).write(to: candidate)
        try Installer.swap(installed, candidate)
        #expect(try String(contentsOf: installed, encoding: .utf8) == "current")
        try Installer.swap(installed, candidate)
        #expect(try String(contentsOf: installed, encoding: .utf8) == "previous")
    }
}

@Test func languageSelection() throws {
    #expect(AppLanguage.system.code(preferred: ["tr-TR"]) == "tr")
    #expect(AppLanguage.system.code(preferred: ["en-US", "tr"]) == "en")
    #expect(AppLanguage.system.code(preferred: ["fr"]) == "en")
    #expect(AppLanguage.system.code(preferred: []) == "en")
    #expect(AppLanguage.english.code(preferred: ["tr"]) == "en")
    #expect(AppLanguage.turkish.code(preferred: ["en"]) == "tr")
    var prefs = Preferences()
    #expect(prefs.language == .system)
    prefs.language = .turkish
    let data = try JSONEncoder().encode(prefs)
    #expect(try JSONDecoder().decode(Preferences.self, from: data).language == .turkish)
}
