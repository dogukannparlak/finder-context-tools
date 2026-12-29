import Foundation
import Shared
import Testing

@Test func initialLayoutAndLegacyTemplates() throws {
    let data = Data("""
    {"disabled":["delete"],"terminal":"com.apple.Terminal","pinned":[],"favorites":[],
     "templates":["notes.md","AGENTS.md"],"rules":[]}
    """.utf8)
    var prefs = try JSONDecoder().decode(Preferences.self, from: data)
    #expect(prefs.rows(in: .templates).filter { $0.filename == "AGENTS.md" }.count == 1)
    #expect(prefs.rows(in: .templates).first?.filename == "notes.md")
    #expect(prefs.rows(in: .code).count == 12)
    #expect(prefs.rows(in: .config).count == 9)
    #expect(prefs.rows(in: .main).first?.id == "folder")
    prefs.layout.pinned.insert("py")
    prefs.layout.hidden.insert("md")
    prefs.layout.order = ["py", "txt"]
    let saved = try JSONEncoder().encode(prefs)
    let restored = try JSONDecoder().decode(Preferences.self, from: saved)
    #expect(restored.rows(in: .main).prefix(2).map(\.id) == ["py", "txt"])
    #expect(!restored.rows(in: .code).contains { $0.id == "py" })
    #expect(!restored.rows(in: .main).contains { $0.id == "md" })
}

@Test(arguments: ["", "..", "./x", "/tmp/test", "x y", "md.", "a..b", "a:b", "x\n"])
func invalidExtension(_ value: String) {
    #expect(throws: (any Error).self) { try NewEntry.named("test", extension: value) }
}

@Test func createMenuFiles() throws {
    let manager = FileManager.default
    let root = manager.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try manager.createDirectory(at: root, withIntermediateDirectories: false)
    defer { try? manager.removeItem(at: root) }
    let resources = URL(fileURLWithPath: #filePath).deletingLastPathComponent()
        .deletingLastPathComponent().appendingPathComponent("src/App/Blanks")
    var prefs = Preferences()
    let custom = CustomEntry(title: "Notes.md", filename: "Notes.md", group: .templates,
                             symbol: "star", text: "# Title")
    prefs.layout.custom.append(custom)
    for entry in prefs.entries where entry.id != "alias" {
        let file = try Files.make(entry, in: root, resources: resources)
        #expect(file.lastPathComponent == entry.filename)
        let duplicate = try Files.make(entry, in: root, resources: resources)
        #expect(duplicate.lastPathComponent.contains(" 2"))
        if entry.id == "folder" {
            #expect(try file.resourceValues(forKeys: [.isDirectoryKey]).isDirectory == true)
            continue
        }
        let data = try Data(contentsOf: file)
        if ["docx", "xlsx", "pptx", "zip"].contains(entry.id) {
            #expect(data.starts(with: [80, 75]))
        } else if entry.id == "ipynb" {
            let notebook = try JSONSerialization.jsonObject(with: data) as? [String: Any]
            #expect(notebook?["nbformat"] as? Int == 4)
        } else if entry.id == custom.id {
            #expect(String(data: data, encoding: .utf8) == "# Title")
        }
    }
    let count = try manager.contentsOfDirectory(atPath: root.path).count
    #expect(throws: (any Error).self) {
        try Files.publish(in: root, name: "failure") { _ in throw CocoaError(.fileWriteUnknown) }
    }
    #expect(try manager.contentsOfDirectory(atPath: root.path).count == count)
}

@Test func editDefaultTemplate() throws {
    var prefs = Preferences()
    let original = try #require(prefs.entries.first { $0.filename == "README.md" })
    var draft = CustomEntry(title: original.title, filename: original.filename, group: .templates,
                            symbol: "book", text: "# Readme")
    draft.id = original.id
    prefs.layout.custom.append(draft)
    let entries = prefs.rows(in: .templates).filter { $0.filename == "README.md" }
    #expect(entries.count == 1)
    #expect(entries.first?.text == "# Readme")
}

@Test func customFilenames() throws {
    #expect(try NewEntry.named("notes", extension: "txt").filename == "notes.txt")
    #expect(try NewEntry.named("Notes.MD", extension: "md").filename == "Notes.MD")
    #expect(try NewEntry.named("Dockerfile", extension: nil).filename == "Dockerfile")
    #expect(try NewEntry.named("app", extension: ".test.js").filename == "app.test.js")
    #expect(throws: (any Error).self) { try NewEntry.named("../escape", extension: "txt") }
}

@Test func customConflictPreservesContents() throws {
    let manager = FileManager.default
    let folder = manager.temporaryDirectory.appendingPathComponent(UUID().uuidString)
    try manager.createDirectory(at: folder, withIntermediateDirectories: false)
    defer { try? manager.removeItem(at: folder) }
    let entry = try NewEntry.named("notes", extension: "md")
    let file = try Files.make(entry, in: folder, resources: folder, numbered: false)
    try Data("original".utf8).write(to: file)
    #expect(throws: CocoaError(.fileWriteFileExists)) {
        try Files.make(entry, in: folder, resources: folder, numbered: false)
    }
    #expect(try Data(contentsOf: file) == Data("original".utf8))
    #expect(try manager.contentsOfDirectory(atPath: folder.path) == ["notes.md"])
}
