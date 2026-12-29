import FinderSync
import UniformTypeIdentifiers
import Shared
import OSLog

final class FinderExtension: FIFinderSync {
    private var requests: [Int: Request] = [:]
    private var sequence = 0

    override init() {
        super.init()
        FIFinderSyncController.default().directoryURLs = [URL(fileURLWithPath: "/"), URL(fileURLWithPath: "/Volumes")]
        log.info("Finder Sync started")
    }

    override func menu(for kind: FIMenuKind) -> NSMenu? {
        let controller = FIFinderSyncController.default()
        let context: Context
        let url: URL
        switch kind {
        case .contextualMenuForItems:
            let selected = controller.selectedItemURLs() ?? []
            guard let item = Context.item(selected), let first = selected.first else { return nil }
            context = item
            url = first
        case .contextualMenuForContainer:
            guard let folder = controller.targetedURL(), folder.isFileURL else { return nil }
            context = .background
            url = folder
        default: return nil
        }
        log.debug("Finder menu \(context.rawValue, privacy: .public) \(url.path, privacy: .private)")
        let prefs = (try? Store.read()) ?? Preferences()
        requests.removeAll(keepingCapacity: true)
        let menu = NSMenu()
        for command in Command.allCases where prefs.visible(command, at: url, in: context) {
            if !Build.preview || command == .newFile { populate(menu, command, url, prefs) }
        }
        return menu.items.isEmpty ? nil : menu
    }

    private func populate(_ menu: NSMenu, _ command: Command, _ url: URL, _ prefs: Preferences) {
        let sub = NSMenu()
        func add(_ title: String, _ value: String? = nil, to parent: NSMenu) {
            let entry = parent.addItem(withTitle: title, action: #selector(performAction(_:)), keyEquivalent: "")
            entry.target = self
            // Finder menü öğesini süreçler arasında kopyalarken Swift nesnesini korumayabilir.
            sequence += 1
            entry.tag = sequence
            requests[sequence] = Request(command, url, value)
        }
        switch command {
        case .copy:
            add(label("Full Path", "Tam Yol"), url.path, to: sub)
            add(label("Shell-Escaped Path", "Kabuk İçin Kaçışlı Yol"), Applications.escaped(url.path), to: sub)
            add(label("Name Only", "Yalnızca Ad"), url.lastPathComponent, to: sub)
        case .openWith:
            for app in Applications.options(url, pins: prefs.pinned) {
                add(Applications.name(app), app.path, to: sub)
            }
            sub.addItem(.separator())
            add(label("Other…", "Diğer…"), to: sub)
        case .newFile:
            let title = command.title + (Build.preview ? label(" (Preview)", " (Önizleme)") : "")
            let parent = menu.addItem(withTitle: title, action: nil, keyEquivalent: "")
            parent.image = NSImage(systemSymbolName: "plus.circle", accessibilityDescription: nil)
            parent.submenu = sub
            NewMenu.fill(sub, preferences: prefs) { title, key, target in
                add(title, key, to: target)
            }
            return
        case .favorite:
            for folder in prefs.favorites { add(folder.path, folder.path, to: sub) }
            if prefs.favorites.isEmpty { add(label("Add Destination…", "Hedef Ekle…"), to: sub) }
        default:
            add(command.title, to: menu)
            return
        }
        menu.addItem(withTitle: command.title, action: nil, keyEquivalent: "").submenu = sub
    }

    @objc private func performAction(_ sender: NSMenuItem) {
        guard let request = requests[sender.tag] else {
            log.error("Missing menu action for tag \(sender.tag)")
            return
        }
        log.notice("Dispatching \(request.command.rawValue, privacy: .public)")
        if request.command == .copy, let text = request.argument {
            NSPasteboard.general.clearContents()
            NSPasteboard.general.setString(text, forType: .string)
            return
        }
        do {
            let token = UUID()
            try Store.save(request, key: token.uuidString)
            guard let link = URL(string: Build.scheme + "://run/" + token.uuidString) else { return }
            let host = Bundle.main.bundleURL.deletingLastPathComponent()
                .deletingLastPathComponent().deletingLastPathComponent()
            NSWorkspace.shared.open([link], withApplicationAt: host, configuration: .init()) { _, error in
                if let error { log.error("\(error.localizedDescription, privacy: .private)") }
            }
        } catch { log.error("\(error.localizedDescription, privacy: .private)") }
    }
}
