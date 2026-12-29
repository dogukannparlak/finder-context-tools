import AppKit
import Shared

@MainActor
private final class CreationForm: NSObject {
    let name = NSTextField(string: "")
    let warning = NSTextField(wrappingLabelWithString: "")
    let type = NSSegmentedControl(labels: [".txt", ".md", label("No Extension", "Uzantısız"), label("Custom", "Özel")],
                                  trackingMode: .selectOne, target: nil, action: nil)
    let custom = NSTextField(string: "")
    let save = NSButton(checkboxWithTitle: label("Save as template", "Şablon olarak kaydet"), target: nil, action: nil)

    func layout() -> NSStackView {
        name.placeholderString = label("File Name", "Dosya Adı")
        warning.textColor = .systemRed
        type.selectedSegment = 0
        type.setAccessibilityLabel(label("File Type", "Dosya Türü"))
        type.target = self
        type.action = #selector(changeType)
        custom.placeholderString = label("Extension", "Uzantı")
        custom.isEnabled = false
        let stack = NSStackView(views: [name, warning, type, custom, save])
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        stack.frame = NSRect(x: 0, y: 0, width: 340, height: 180)
        for field in [name, custom, warning] { field.widthAnchor.constraint(equalToConstant: 330).isActive = true }
        return stack
    }

    @objc private func changeType() { custom.isEnabled = type.selectedSegment == 3 }

    func entry() throws -> NewEntry {
        let ext: String?
        switch type.selectedSegment {
        case 0: ext = "txt"
        case 1: ext = "md"
        case 2: ext = nil
        default: ext = custom.stringValue.trimmingCharacters(in: .whitespacesAndNewlines)
        }
        return try NewEntry.named(name.stringValue, extension: ext)
    }
}

extension Controller {
    func createCustomFile(in folder: URL) {
        renameTask?.cancel()
        let form = CreationForm()
        let alert = NSAlert()
        alert.messageText = NewMenu.customTitle
        alert.informativeText = folder.path
        alert.accessoryView = form.layout()
        alert.addButton(withTitle: label("Create", "Oluştur")).keyEquivalent = "\r"
        alert.addButton(withTitle: label("Cancel", "Vazgeç")).keyEquivalent = "\u{1b}"
        alert.window.initialFirstResponder = form.name
        NSApp.activate()
        while alert.runModal() == .alertFirstButtonReturn {
            do {
                let entry = try form.entry()
                guard let resources = Bundle.main.resourceURL else { throw CocoaError(.fileNoSuchFile) }
                let url = try Files.make(entry, in: folder, resources: resources, numbered: false)
                if form.save.state == .on && !prefs.entries.contains(where: {
                    $0.group == .templates && $0.filename == entry.filename
                }) {
                    prefs.templates.append(entry.filename)
                }
                reveal(url)
                return
            } catch {
                form.warning.stringValue = (error as NSError).code == CocoaError.fileWriteFileExists.rawValue
                    ? label("Name already taken.", "Bu ad zaten kullanılıyor.") : error.localizedDescription
            }
        }
    }
}
