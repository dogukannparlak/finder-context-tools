import AppKit
import Shared

extension Controller {
    func create(_ key: String, in folder: URL) throws {
        switch key {
        case "/settings", "/templates", "/add":
            menuGroup = key == "/settings" ? .main : .templates
            section = 3
            settings()
            if key == "/add" { beginEntry(template: true) }
        case "/custom":
            if let entry = customType() { try createEntry(entry, in: folder) }
        default:
            guard let entry = prefs.entries.first(where: { $0.id == key }),
                  !prefs.layout.hidden.contains(key) else { return }
            try createEntry(entry, in: folder)
        }
    }

    func beginEntry(template: Bool) {
        editor = CustomEntry(title: "", filename: "", group: template ? .templates : .main,
                             symbol: nil, text: nil)
    }

    private func createEntry(_ entry: NewEntry, in folder: URL) throws {
        let url: URL
        if entry.id == "alias" {
            let panel = NSOpenPanel()
            panel.canChooseFiles = true
            panel.canChooseDirectories = true
            panel.message = label("Choose the original item", "Kısayolun hedefini seçin")
            NSApp.activate()
            guard panel.runModal() == .OK, let original = panel.url else { return }
            let bookmark = try original.bookmarkData(options: .suitableForBookmarkFile,
                                                     includingResourceValuesForKeys: nil, relativeTo: nil)
            let name = original.lastPathComponent + label(" alias", " kısayolu")
            url = try Files.publish(in: folder, name: name) { target in
                try URL.writeBookmarkData(bookmark, to: target)
            }
        } else {
            guard let resources = Bundle.main.resourceURL else { throw CocoaError(.fileNoSuchFile) }
            url = try Files.make(entry, in: folder, resources: resources)
        }
        revealForNaming(url)
    }

    private func customType() -> NewEntry? {
        let alert = NSAlert()
        alert.messageText = label("Custom Extension", "Özel Uzantı")
        let field = NSTextField(frame: NSRect(x: 0, y: 0, width: 240, height: 24))
        field.placeholderString = "rs, tsx, …"
        alert.accessoryView = field
        alert.window.initialFirstResponder = field
        alert.addButton(withTitle: label("Create", "Oluştur"))
        alert.addButton(withTitle: label("Cancel", "Vazgeç")).keyEquivalent = "\u{1b}"
        NSApp.activate()
        while alert.runModal() == .alertFirstButtonReturn {
            let value = field.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
            let ext = value.hasPrefix(".") ? String(value.dropFirst()) : value
            if let entry = try? NewEntry.oneOff(ext) { return entry }
            alert.informativeText = label("Enter one extension.", "Tek bir uzantı girin.")
        }
        return nil
    }

    private func revealForNaming(_ url: URL) {
        renameTask?.cancel()
        reveal(url)
        guard AXIsProcessTrusted() else { return }
        renameTask = Task {
            for _ in 0..<12 {
                try? await Task.sleep(for: .milliseconds(120))
                guard !Task.isCancelled else { return }
                guard let finder = NSWorkspace.shared.frontmostApplication,
                      finder.bundleIdentifier == "com.apple.finder" else { continue }
                // Yalnız Finder'da oluşturulan öğe tek başına seçiliyken Return gönder.
                let script = NSAppleScript(source: """
                tell application "Finder"
                    set itemsSelected to selection
                    if (count of itemsSelected) is 1 then return POSIX path of (item 1 of itemsSelected as alias)
                end tell
                """)
                var error: NSDictionary?
                let path = script?.executeAndReturnError(&error).stringValue
                if error != nil { return }
                guard let path, URL(fileURLWithPath: path).standardizedFileURL.path == url.standardizedFileURL.path,
                      finder.isActive, NSWorkspace.shared.frontmostApplication == finder else { continue }
                let process = AXUIElementCreateApplication(finder.processIdentifier)
                var focused: CFTypeRef?
                guard AXUIElementCopyAttributeValue(process, kAXFocusedUIElementAttribute as CFString,
                                                    &focused) == .success, let focused,
                      CFGetTypeID(focused) == AXUIElementGetTypeID() else { return }
                let element = unsafeDowncast(focused, to: AXUIElement.self)
                var role: CFTypeRef?
                AXUIElementCopyAttributeValue(element, kAXRoleAttribute as CFString, &role)
                guard let role = role as? String, ["AXOutline", "AXList", "AXTable", "AXBrowser",
                                                   "AXRow", "AXCell", "AXIcon",
                                                   "AXScrollArea", "AXGroup"].contains(role) else { return }
                for down in [true, false] {
                    CGEvent(keyboardEventSource: nil, virtualKey: 36, keyDown: down)?
                        .postToPid(finder.processIdentifier)
                }
                return
            }
        }
    }

    func tryMenu() {
        guard let folder = pick(application: false) else { return }
        let menu = NSMenu()
        NewMenu.fill(menu, preferences: prefs) { title, key, target in
            let item = target.addItem(withTitle: title, action: #selector(self.tryAction(_:)), keyEquivalent: "")
            item.target = self
            item.representedObject = (key, folder)
        }
        menu.popUp(positioning: nil, at: NSEvent.mouseLocation, in: nil)
    }

    @objc private func tryAction(_ sender: NSMenuItem) {
        guard let (key, url) = sender.representedObject as? (String, URL) else { return }
        do { try create(key, in: url) } catch { present(error) }
    }
}
