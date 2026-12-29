import AppKit
import UniformTypeIdentifiers

extension NewEntry {
    package var icon: NSImage {
        if let symbol, let image = NSImage(systemSymbolName: symbol, accessibilityDescription: nil) { return image }
        let type = UTType(filenameExtension: suffix) ?? .plainText
        let image = NSWorkspace.shared.icon(for: type)
        image.size = NSSize(width: 16, height: 16)
        return image
    }
}

package enum NewMenu {
    package static var customTitle: String { label("Custom File…", "Özel Dosya…") }

    package static func fill(_ menu: NSMenu, preferences: Preferences,
                             add: (String, String, NSMenu) -> Void) {
        func insert(_ entry: NewEntry, into target: NSMenu) {
            add(entry.menuTitle, entry.id, target)
            target.items.last?.image = entry.icon
        }
        for entry in preferences.rows(in: .main) {
            if entry.id == "txt", menu.items.last?.title == label("Alias…", "Kısayol (Alias)…") {
                menu.addItem(.separator())
            }
            insert(entry, into: menu)
        }
        if !menu.items.isEmpty { menu.addItem(.separator()) }
        for group in [NewGroup.code, .config, .templates] {
            let entries = preferences.rows(in: group)
            guard !entries.isEmpty || group == .templates else { continue }
            let submenu = NSMenu()
            let parent = menu.addItem(withTitle: group.title, action: nil, keyEquivalent: "")
            parent.image = NSImage(systemSymbolName: group.symbol, accessibilityDescription: nil)
            parent.submenu = submenu
            for entry in entries { insert(entry, into: submenu) }
            if group == .templates {
                if !entries.isEmpty { submenu.addItem(.separator()) }
                add(label("Add Template…", "Şablon Ekle…"), "/add", submenu)
                add(label("Manage Templates…", "Şablonları Yönet…"), "/templates", submenu)
            }
        }
        add(customTitle, "/custom", menu)
        menu.items.last?.image = NSImage(systemSymbolName: "doc.badge.gearshape", accessibilityDescription: nil)
        menu.addItem(.separator())
        add(label("Edit Menu…", "Menüyü Düzenle…"), "/settings", menu)
        menu.items.last?.image = NSImage(systemSymbolName: "gearshape", accessibilityDescription: nil)
    }
}
