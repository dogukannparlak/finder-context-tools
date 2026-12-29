import Foundation

package enum NewGroup: String, Codable, CaseIterable, Sendable {
    case main, code, config, templates

    package var title: String {
        switch self {
        case .main: label("New", "Yeni")
        case .code: label("Code File", "Kod Dosyası")
        case .config: label("Configuration File", "Yapılandırma Dosyası")
        case .templates: label("My Templates", "Şablonlarım")
        }
    }

    package var symbol: String {
        switch self {
        case .main: "plus.circle"
        case .code: "chevron.left.forwardslash.chevron.right"
        case .config: "gearshape.2"
        case .templates: "star"
        }
    }
}

package struct NewEntry: Identifiable, Sendable {
    package let id: String
    package let title: String
    package let group: NewGroup
    package let filename: String
    package var symbol: String?
    package var text: String?
    package var suffix: String { (filename as NSString).pathExtension }

    package var menuTitle: String {
        if suffix.isEmpty || group == .templates || title == filename { return title }
        return title + "  ." + suffix
    }

    private static func file(_ ext: String, _ name: String, _ group: NewGroup = .main) -> Self {
        let base = label("New ", "Yeni ") + name
        return Self(id: ext, title: name, group: group, filename: base + "." + ext)
    }

    static let types: [Self] = [
        Self(id: "folder", title: label("Folder", "Klasör"), group: .main,
             filename: label("New Folder", "Yeni Klasör"), symbol: "folder"),
        Self(id: "alias", title: label("Alias…", "Kısayol (Alias)…"), group: .main,
             filename: "", symbol: "arrowshape.turn.up.right"),
        file("txt", label("Text Document", "Metin Belgesi")),
        file("md", "Markdown"),
        file("docx", label("Word Document", "Word Belgesi")),
        file("xlsx", label("Excel Workbook", "Excel Çalışma Kitabı")),
        file("pptx", label("PowerPoint Presentation", "PowerPoint Sunusu")),
        file("py", "Python", .code), file("swift", "Swift", .code),
        file("js", "JavaScript", .code), file("ts", "TypeScript", .code),
        file("html", "HTML", .code), file("css", "CSS", .code),
        file("c", "C", .code), file("cpp", "C++", .code), file("java", "Java", .code),
        file("sh", "Shell Script", .code), file("ipynb", "Jupyter Notebook", .code),
        file("sql", "SQL", .code), file("json", "JSON", .config),
        file("yaml", "YAML", .config), file("toml", "TOML", .config),
        file("xml", "XML", .config), file("csv", "CSV", .config),
        file("zip", label("ZIP Archive", "ZIP Arşivi"))
    ] + [".env", ".gitignore", "Dockerfile", "Makefile"].map {
        Self(id: $0, title: $0, group: .config, filename: $0)
    }

    static func template(_ name: String) -> Self {
        Self(id: "template/" + name, title: name, group: .templates, filename: name)
    }

    static func custom(_ custom: CustomEntry) -> Self {
        Self(id: custom.id, title: custom.title, group: custom.group, filename: custom.filename,
             symbol: custom.symbol, text: custom.text)
    }

    package static func named(_ base: String, extension raw: String?) throws -> Self {
        guard Files.valid(base) else { throw CocoaError(.fileWriteInvalidFileName) }
        guard let raw else { return template(base) }
        let ext = raw.hasPrefix(".") ? String(raw.dropFirst()) : raw
        guard validExtension(ext) else { throw CocoaError(.fileWriteInvalidFileName) }
        let suffix = "." + ext
        return template(base.lowercased().hasSuffix(suffix.lowercased()) ? base : base + suffix)
    }

    package static func validExtension(_ ext: String) -> Bool {
        !ext.isEmpty && ext.count <= 64 && ext.split(separator: ".", omittingEmptySubsequences: false).allSatisfy {
            !$0.isEmpty && $0.allSatisfy { $0.isLetter || $0.isNumber || "-_+".contains($0) }
        }
    }
}

package struct CustomEntry: Codable, Identifiable, Sendable {
    package var id = UUID().uuidString
    package var title: String
    package var filename: String
    package var group: NewGroup
    package var symbol: String?
    package var text: String?

    package init(title: String, filename: String, group: NewGroup, symbol: String?, text: String?) {
        self.title = title
        self.filename = filename
        self.group = group
        self.symbol = symbol
        self.text = text
    }
}

package struct MenuLayout: Codable, Sendable {
    package var order: [String] = []
    package var hidden: Set<String> = []
    package var pinned: Set<String> = []
    package var custom: [CustomEntry] = []
    package init() {}
}

extension Preferences {
    package var layout: MenuLayout {
        get { menuLayout ?? MenuLayout() }
        set { menuLayout = newValue }
    }

    package var entries: [NewEntry] {
        var names = templates
        for name in ["README.md", "AGENTS.md", "CLAUDE.md", "CHANGELOG.md", "future.md"]
        where !names.contains(name) { names.append(name) }
        let layout = layout
        let customIDs = Set(layout.custom.map(\.id))
        let standard = names.map(NewEntry.template).filter { !customIDs.contains($0.id) }
        let values = NewEntry.types + standard + layout.custom.map(NewEntry.custom)
        var seen = Set<String>()
        return (layout.order.compactMap { key in values.first { $0.id == key } } + values)
            .filter { seen.insert($0.id).inserted }
    }

    package func rows(in group: NewGroup) -> [NewEntry] {
        let layout = layout
        return entries.filter {
            let placement = layout.pinned.contains($0.id) ? NewGroup.main : $0.group
            return placement == group && !layout.hidden.contains($0.id)
        }
    }
}
