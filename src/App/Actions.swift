import AppKit
import Shared
import UniformTypeIdentifiers

extension Controller {
    func execute(_ request: Request) throws {
        let folder = request.target
        guard !prefs.disabled.contains(request.command) else { return }
        try request.item?.verify()
        switch request.command {
        case .copy: break
        case .cut:
            prefs.queued = try Item(folder)
        case .paste:
            guard let source = prefs.queued else { return }
            try source.move(into: folder)
            prefs.queued = nil
        case .favorite:
            guard let path = request.argument, let destination = prefs.favorites.first(where: { $0.path == path })
            else { section = 4; settings(); return }
            try Item(folder).move(into: destination)
        case .delete:
            try confirmDeletion(Item(folder))
        case .newFolder:
            create(in: folder, directory: true)
        case .newFile:
            if let name = request.argument {
                guard prefs.templates.contains(name) else { section = 3; settings(); return }
                reveal(try Files.create(in: folder, name: name, numbered: true))
            } else { create(in: folder, directory: false) }
        case .openWith:
            let app = request.argument.map { URL(fileURLWithPath: $0) } ?? pick(application: true)
            if let app { launch(app, folder) }
        case .terminal:
            guard let app = Applications.installed([prefs.terminal]).first else { throw CocoaError(.fileNoSuchFile) }
            launch(app, folder)
        case .parent, .hidden:
            try finder(request)
        }
    }

    func pick(application: Bool) -> URL? {
        NSApp.activate()
        let panel = NSOpenPanel()
        panel.canChooseFiles = application
        panel.canChooseDirectories = !application
        if application {
            panel.allowedContentTypes = [.application]
            panel.directoryURL = URL(fileURLWithPath: "/Applications")
        }
        return panel.runModal() == .OK ? panel.url : nil
    }

    func reveal(_ url: URL) {
        NSWorkspace.shared.activateFileViewerSelecting([url])
    }

    private func launch(_ app: URL, _ folder: URL) {
        NSWorkspace.shared.open([folder], withApplicationAt: app, configuration: .init()) { _, error in
            if let error { Task { @MainActor in self.present(error) } }
        }
    }

    private func confirmDeletion(_ item: Item) throws {
        NSApp.activate()
        let alert = NSAlert()
        alert.alertStyle = .critical
        alert.messageText = Command.delete.title
        alert.informativeText = item.url.path + "\n\n" +
            label("This bypasses Trash and cannot be undone.", "Çöp Sepeti atlanır. Bu işlem geri alınamaz.")
        alert.addButton(withTitle: label("Cancel", "Vazgeç"))
        alert.addButton(withTitle: label("Delete Permanently", "Kalıcı Olarak Sil")).hasDestructiveAction = true
        guard alert.runModal() == .alertSecondButtonReturn, !prefs.disabled.contains(.delete) else { return }
        try item.verify()
        try FileManager.default.removeItem(at: item.url)
    }

    private func finder(_ request: Request) throws {
        let script: String
        if request.command == .parent {
            guard request.target.path != "/" else { return }
            let path = request.target.path.replacingOccurrences(of: "\\", with: "\\\\")
                .replacingOccurrences(of: "\"", with: "\\\"")
            script = """
            set originalFolder to POSIX file "\(path)" as alias
            tell application "Finder"
                if (count of Finder windows) = 0 then error "No Finder window"
                if (target of front Finder window as alias) is not originalFolder then error "Folder changed"
                set target of front Finder window to container of originalFolder
            end tell
            """
        } else {
            script = """
            tell application "Finder" to activate
            tell application "System Events"
                if frontmost of process "Finder" then
                    keystroke "." using {command down, shift down}
                else
                    error "Finder is not active"
                end if
            end tell
            """
        }
        var failure: NSDictionary?
        NSAppleScript(source: script)?.executeAndReturnError(&failure)
        if let failure {
            throw NSError(domain: "Finder", code: 1, userInfo: [
                NSLocalizedDescriptionKey: failure[NSAppleScript.errorMessage] as? String ??
                    label("Check permissions.", "Otomasyon ve Erişilebilirlik izinlerini kontrol edin.")
            ])
        }
    }
}
