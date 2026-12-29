import Foundation
import OSLog

package let log = Logger(subsystem: "com.dogukannparlak.FinderContextTools", category: "Actions")

package func label(_ english: String, _ turkish: String) -> String {
    Locale.preferredLanguages.first?.hasPrefix("tr") == true ? turkish : english
}

package enum Context: String, Codable {
    case file, folder, background

    package static func item(_ urls: [URL]) -> Context? {
        guard urls.count == 1, let url = urls.first, url.isFileURL else { return nil }
        let info = try? url.resourceValues(forKeys: [.isDirectoryKey, .isPackageKey, .isSymbolicLinkKey])
        return info?.isDirectory == true && info?.isPackage != true && info?.isSymbolicLink != true ? .folder : .file
    }
}

package enum Command: String, Codable, CaseIterable, Sendable {
    case openWith, copy, newFile, newFolder, terminal, parent, cut, paste, favorite, hidden, delete

    package var title: String {
        switch self {
        case .openWith: label("Open With", "Birlikte Aç")
        case .copy: label("Copy Path", "Yolu Kopyala")
        case .newFile: label("New", "Yeni")
        case .newFolder: label("New Folder Inside…", "İçinde Yeni Klasör…")
        case .terminal: label("Open Terminal", "Terminal Aç")
        case .parent: label("Go to Parent Folder", "Üst Klasöre Git")
        case .cut: label("Cut", "Kes")
        case .paste: label("Move Cut Item Here", "Kesilen Öğeyi Buraya Taşı")
        case .favorite: label("Move to Favorite", "Sık Kullanılana Taşı")
        case .hidden: label("Show/Hide Hidden Files", "Gizli Dosyaları Göster/Gizle")
        case .delete: label("Delete Permanently…", "Kalıcı Olarak Sil…")
        }
    }

    package var fileAction: Bool { [.copy, .cut, .favorite, .delete].contains(self) }
}

package struct Rule: Codable {
    package var exclude = false
    package var extensions = ""
    package init() {}

    package func allows(_ url: URL) -> Bool {
        let values = extensions.lowercased().split { ", .\n".contains($0) }
        return values.isEmpty || values.contains(Substring(url.pathExtension.lowercased())) != exclude
    }
}

package struct Preferences: Codable {
    package var disabled: Set<Command> = [.delete]
    package var terminal = "com.apple.Terminal"
    package var pinned: [URL] = []
    package var favorites: [URL] = []
    package var templates: [String] = []
    var menuLayout: MenuLayout?
    package var rules: [Command: Rule] = [:]
    package var queued: Item?
    package init() {}

    package func visible(_ command: Command, at url: URL, in context: Context) -> Bool {
        guard !disabled.contains(command) else { return false }
        if context == .file {
            return command.fileAction && (rules[command]?.allows(url) ?? true)
        }
        switch command {
        case .parent: return context == .background && url.path != "/"
        case .hidden: return context == .background
        case .paste: return queued != nil
        case .newFolder: return false
        case .cut, .favorite, .delete: return context == .folder
        default: return true
        }
    }
}

package struct Item: Codable, Equatable {
    package let url: URL
    private let inode: UInt64
    private let device: UInt64
    package init(_ url: URL) throws {
        guard url.isFileURL, url.standardizedFileURL.path != "/" else { throw CocoaError(.fileNoSuchFile) }
        let attributes = try FileManager.default.attributesOfItem(atPath: url.path)
        guard let number = attributes[.systemFileNumber] as? NSNumber,
              let volume = attributes[.systemNumber] as? NSNumber else { throw CocoaError(.fileReadUnknown) }
        self.url = url
        inode = number.uint64Value
        device = volume.uint64Value
    }

    package func verify() throws {
        guard try Item(url) == self else { throw CocoaError(.fileNoSuchFile) }
    }

    package func move(into folder: URL) throws {
        try verify()
        let target = folder.appendingPathComponent(url.lastPathComponent)
        guard !target.resolvingSymlinksInPath().path.hasPrefix(url.resolvingSymlinksInPath().path + "/")
        else { throw CocoaError(.fileWriteInvalidFileName) }
        guard renamex_np(url.path, target.path, UInt32(RENAME_EXCL)) == 0 else {
            throw POSIXError(POSIXErrorCode(rawValue: errno) ?? .EIO)
        }
    }
}

package enum Files {
    package static func valid(_ name: String) -> Bool {
        !name.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty &&
        name != "." && name != ".." && !name.contains(where: { "/:\0\n\r".contains($0) })
    }

    @discardableResult
    package static func create(in folder: URL, name: String, directory: Bool = false,
                               numbered: Bool = false) throws -> URL {
        guard valid(name) else { throw CocoaError(.fileWriteInvalidFileName) }
        let suffix = (name as NSString).pathExtension
        let stem = (name as NSString).deletingPathExtension
        for index in 1...10000 {
            let next = stem + " \(index)" + (suffix.isEmpty ? "" : "." + suffix)
            let url = folder.appendingPathComponent(index == 1 ? name : next)
            if directory {
                try FileManager.default.createDirectory(at: url, withIntermediateDirectories: false)
                return url
            }
            let descriptor = open(url.path, O_CREAT | O_EXCL | O_WRONLY, 0o644)
            if descriptor >= 0 {
                close(descriptor)
                return url
            }
            if errno != EEXIST { throw POSIXError(POSIXErrorCode(rawValue: errno) ?? .EIO) }
            if !numbered { throw CocoaError(.fileWriteFileExists) }
        }
        throw CocoaError(.fileWriteFileExists)
    }
}

package struct Request: Codable {
    package var date = Date.now
    package var command: Command
    package var target: URL
    package var argument: String?
    package var item: Item?
    package init(_ command: Command, _ target: URL, _ argument: String? = nil) {
        self.command = command
        self.target = target
        self.argument = argument
        self.item = try? Item(target)
    }
}

package enum Store {
    private static func location(_ key: String) throws -> URL {
        guard let group = Bundle.main.object(forInfoDictionaryKey: "FCTGroup") as? String,
              let root = FileManager.default.containerURL(forSecurityApplicationGroupIdentifier: group)
        else { throw CocoaError(.fileReadNoPermission) }
        return root.appendingPathComponent(key)
    }

    package static func save<T: Encodable>(_ value: T, key: String = "preferences.json") throws {
        try JSONEncoder().encode(value).write(to: location(key), options: .atomic)
    }

    package static func read() throws -> Preferences {
        let url = try location("preferences.json")
        guard FileManager.default.fileExists(atPath: url.path) else { return Preferences() }
        return try JSONDecoder().decode(Preferences.self, from: Data(contentsOf: url))
    }

    package static func consume(_ token: UUID) throws -> Request {
        let url = try location(token.uuidString)
        let data = try Data(contentsOf: url)
        try FileManager.default.removeItem(at: url)
        let request = try JSONDecoder().decode(Request.self, from: data)
        guard abs(request.date.timeIntervalSinceNow) < 60, request.target.isFileURL else {
            throw CocoaError(.fileReadCorruptFile)
        }
        return request
    }
}

package enum Build {
    package static var preview: Bool { Bundle.main.bundleIdentifier?.contains(".Preview") == true }
    package static var scheme: String { preview ? "fct-preview" : "fct-action" }
}
