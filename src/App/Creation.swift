import AppKit
import Shared

@MainActor
private final class CreationForm: NSObject {
    let name = NSTextField(string: "")
    let warning = NSTextField(wrappingLabelWithString: "")
    let type = NSPopUpButton()
    let custom = NSTextField(string: "")
    let save = NSButton(checkboxWithTitle: label("Save as template", "Şablon olarak kaydet"), target: nil, action: nil)

    func layout(directory: Bool) -> NSStackView {
        name.placeholderString = directory ? label("Folder Name", "Klasör Adı") : label("File Name", "Dosya Adı")
        warning.textColor = .systemRed
        type.addItems(withTitles: [label("Plain Text (.txt)", "Düz Metin (.txt)"), "Markdown (.md)",
                                   label("No Extension", "Uzantısız"), label("Custom", "Özel")])
        type.target = self
        type.action = #selector(changeType)
        custom.placeholderString = label("Extension", "Uzantı")
        custom.isEnabled = false
        let stack = NSStackView(views: directory ? [name, warning] : [name, warning, type, custom, save])
        stack.orientation = .vertical
        stack.alignment = .leading
        stack.spacing = 8
        stack.frame = NSRect(x: 0, y: 0, width: 340, height: directory ? 78 : 180)
        for field in [name, custom, warning] { field.widthAnchor.constraint(equalToConstant: 330).isActive = true }
        return stack
    }

    @objc private func changeType() { custom.isEnabled = type.indexOfSelectedItem == 3 }

    func filename(directory: Bool) throws -> String {
        let base = name.stringValue
        guard Files.valid(base) else { throw CocoaError(.fileWriteInvalidFileName) }
        if directory { return base }
        let trimmed = custom.stringValue.trimmingCharacters(in: CharacterSet(charactersIn: "."))
        let suffix = ["txt", "md", "", trimmed][type.indexOfSelectedItem]
        if type.indexOfSelectedItem == 3 && !Files.valid(suffix) { throw CocoaError(.fileWriteInvalidFileName) }
        return suffix.isEmpty || base.hasSuffix("." + suffix) ? base : base + "." + suffix
    }
}

extension Controller {
    func create(in folder: URL, directory: Bool) {
        let form = CreationForm()
        let alert = NSAlert()
        alert.messageText = directory ? Command.newFolder.title : Command.newFile.title
        alert.informativeText = folder.path
        alert.accessoryView = form.layout(directory: directory)
        alert.addButton(withTitle: label("Create", "Oluştur")).keyEquivalent = "\r"
        alert.addButton(withTitle: label("Cancel", "Vazgeç")).keyEquivalent = "\u{1b}"
        alert.window.initialFirstResponder = form.name
        NSApp.activate()
        while alert.runModal() == .alertFirstButtonReturn {
            do {
                let name = try form.filename(directory: directory)
                let url = try Files.create(in: folder, name: name, directory: directory)
                if !directory {
                    if form.save.state == .on && !prefs.templates.contains(name) { prefs.templates.append(name) }
                    reveal(url)
                }
                return
            } catch {
                form.warning.stringValue = (error as NSError).code == CocoaError.fileWriteFileExists.rawValue
                    ? label("Name already taken.", "Bu ad zaten kullanılıyor.") : error.localizedDescription
            }
        }
    }
}
