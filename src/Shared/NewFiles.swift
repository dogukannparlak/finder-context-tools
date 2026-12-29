import Foundation

extension NewEntry {
    package func contents(resources: URL) throws -> Data {
        if let text { return Data(text.utf8) }
        switch suffix.lowercased() {
        case "docx", "xlsx", "pptx":
            return try Data(contentsOf: resources.appendingPathComponent("Blank." + suffix.lowercased()))
        case "zip":
            return Data([80, 75, 5, 6] + Array(repeating: 0, count: 18))
        case "ipynb":
            return Data(#"{"cells":[],"metadata":{},"nbformat":4,"nbformat_minor":5}"#.utf8)
        case "json": return Data("{}\n".utf8)
        case "xml": return Data("<?xml version=\"1.0\" encoding=\"UTF-8\"?>\n<root/>\n".utf8)
        default: return Data()
        }
    }
}

extension Files {
    package static func publish(in folder: URL, name: String, numbered: Bool = true,
                                writer: (URL) throws -> Void) throws -> URL {
        guard valid(name) else { throw CocoaError(.fileWriteInvalidFileName) }
        let manager = FileManager.default
        let staging = folder.appendingPathComponent(".fct-" + UUID().uuidString, isDirectory: true)
        try manager.createDirectory(at: staging, withIntermediateDirectories: false,
                                    attributes: [.posixPermissions: 0o700])
        defer { try? manager.removeItem(at: staging) }
        let source = staging.appendingPathComponent(name)
        try writer(source)
        let suffix = (name as NSString).pathExtension
        let stem = (name as NSString).deletingPathExtension
        for index in 1...10000 {
            let next = stem + " \(index)" + (suffix.isEmpty ? "" : "." + suffix)
            let destination = folder.appendingPathComponent(index == 1 ? name : next)
            if renamex_np(source.path, destination.path, UInt32(RENAME_EXCL)) == 0 { return destination }
            if errno != EEXIST { throw POSIXError(POSIXErrorCode(rawValue: errno) ?? .EIO) }
            if !numbered { throw CocoaError(.fileWriteFileExists) }
        }
        throw CocoaError(.fileWriteFileExists)
    }

    package static func make(_ entry: NewEntry, in folder: URL, resources: URL,
                             numbered: Bool = true) throws -> URL {
        try publish(in: folder, name: entry.filename, numbered: numbered) { url in
            if entry.id == "folder" {
                try FileManager.default.createDirectory(at: url, withIntermediateDirectories: false)
            } else {
                try entry.contents(resources: resources).write(to: url, options: .withoutOverwriting)
            }
        }
    }
}
