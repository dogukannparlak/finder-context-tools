import SwiftUI
import Shared

struct MenuSettings: View {
    @ObservedObject var model: Controller

    @State private var trusted = AXIsProcessTrusted()

    private var rows: [NewEntry] {
        model.prefs.entries.filter {
            $0.group == model.menuGroup || (model.menuGroup == .main && model.prefs.layout.pinned.contains($0.id))
        }
    }

    var body: some View {
        VStack(spacing: 12) {
            Picker("", selection: $model.menuGroup) {
                ForEach(NewGroup.allCases, id: \.self) { group in
                    Text(group == .main ? label("Top Level", "Ana Menü") : group.title).tag(group)
                }
            }.pickerStyle(.segmented).labelsHidden()
            List {
                ForEach(rows) { entry in
                    row(entry)
                }.onMove(perform: move)
            }
            .listStyle(.bordered)
            HStack {
                Menu(label("Add", "Ekle"), systemImage: "plus") {
                    Button(label("File Type…", "Dosya Türü…")) { model.beginEntry(template: false) }
                    Button(label("Template…", "Şablon…")) { model.beginEntry(template: true) }
                }.fixedSize()
                Spacer()
                Button(label("Try in Folder…", "Klasörde Dene…"), systemImage: "folder") { model.tryMenu() }
            }
            HStack {
                Label(trusted ? label("Accessibility allowed", "Erişilebilirlik izni açık")
                      : label("Manual naming · Return", "Elle adlandırma · Return"),
                      systemImage: trusted ? "checkmark.circle" : "keyboard")
                Spacer()
                Button(label("Naming permissions…", "Adlandırma izinleri…")) {
                    let options = ["AXTrustedCheckOptionPrompt": true] as CFDictionary
                    trusted = AXIsProcessTrustedWithOptions(options)
                    let path = "x-apple.systempreferences:com.apple.preference.security?Privacy_Accessibility"
                    if let url = URL(string: path) {
                        NSWorkspace.shared.open(url)
                    }
                }
            }.font(.callout)
            Text(label("Drag to reorder. Pin items to the top level. Press Return in Finder if naming is inactive.",
                       "Sürükleyip sıralayın. Raptiye ana menüye sabitler. Ad alanı açılmazsa Return’e basın."))
                .font(.caption).foregroundStyle(.secondary).frame(maxWidth: .infinity, alignment: .leading)
        }
        .padding()
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in
            trusted = AXIsProcessTrusted()
        }
        .sheet(item: $model.editor) { entry in EntryEditor(model: model, entry: entry) }
    }

    private func row(_ entry: NewEntry) -> some View {
        HStack(spacing: 10) {
            Image(systemName: "line.3.horizontal").foregroundStyle(.tertiary)
            Image(nsImage: entry.icon).resizable().scaledToFit().frame(width: 21, height: 21)
            Text(entry.title).lineLimit(1)
            if !entry.suffix.isEmpty && entry.title != entry.filename {
                Text("." + entry.suffix).font(.system(.caption, design: .monospaced)).foregroundStyle(.secondary)
            }
            Spacer()
            if let custom = model.prefs.layout.custom.first(where: { $0.id == entry.id }) {
                Button(label("Edit", "Düzenle"), systemImage: "pencil") { model.editor = custom }
                Button(label("Remove", "Kaldır"), systemImage: "minus.circle") { remove(entry) }
            } else if entry.group == .templates {
                Button(label("Edit", "Düzenle"), systemImage: "pencil") {
                    var draft = CustomEntry(title: entry.title, filename: entry.filename, group: .templates,
                                            symbol: nil, text: nil)
                    draft.id = entry.id
                    model.editor = draft
                }
                if model.prefs.templates.contains(entry.filename) {
                    Button(label("Remove", "Kaldır"), systemImage: "minus.circle") { remove(entry) }
                }
            }
            if entry.group != .main {
                let pinned = model.prefs.layout.pinned.contains(entry.id)
                Button(pinned ? label("Unpin", "Sabitlemeyi Kaldır") : label("Pin", "Sabitle"),
                       systemImage: pinned ? "pin.fill" : "pin") {
                    if pinned {
                        model.prefs.layout.pinned.remove(entry.id)
                    } else {
                        model.prefs.layout.pinned.insert(entry.id)
                    }
                }.foregroundStyle(pinned ? Color.accentColor : Color.secondary)
            }
            Toggle(label("Visible", "Görünür"), isOn: Binding(get: {
                !model.prefs.layout.hidden.contains(entry.id)
            }, set: { enabled in
                if enabled {
                    model.prefs.layout.hidden.remove(entry.id)
                } else {
                    model.prefs.layout.hidden.insert(entry.id)
                }
            })).toggleStyle(.switch).labelsHidden().controlSize(.small)
        }
        .buttonStyle(.borderless).labelStyle(.iconOnly).padding(.vertical, 3)
    }

    private func move(from source: IndexSet, to offset: Int) {
        var ids = rows.map(\.id)
        let visible = Set(ids)
        ids.move(fromOffsets: source, toOffset: offset)
        var iterator = ids.makeIterator()
        model.prefs.layout.order = model.prefs.entries.map {
            visible.contains($0.id) ? iterator.next() ?? $0.id : $0.id
        }
    }

    private func remove(_ entry: NewEntry) {
        var prefs = model.prefs
        if entry.id.hasPrefix("template/") && !prefs.layout.custom.contains(where: { $0.id == entry.id }) {
            prefs.templates.removeAll { $0 == entry.filename }
        }
        prefs.layout.custom.removeAll { $0.id == entry.id }
        prefs.layout.order.removeAll { $0 == entry.id }
        prefs.layout.pinned.remove(entry.id)
        prefs.layout.hidden.remove(entry.id)
        model.prefs = prefs
    }
}

private struct EntryEditor: View {
    @ObservedObject var model: Controller
    @State var entry: CustomEntry
    @Environment(\.dismiss) private var dismiss

    private var isTemplate: Bool { entry.group == .templates }
    private var suffix: String { (entry.filename as NSString).pathExtension.lowercased() }
    private var binary: Bool { ["docx", "xlsx", "pptx", "zip", "ipynb"].contains(suffix) }
    private var valid: Bool {
        guard Files.valid(entry.filename), Files.valid(entry.title) else { return false }
        return !model.prefs.entries.contains {
            $0.id != entry.id && ($0.filename == entry.filename || $0.menuTitle == entry.title)
        }
    }

    var body: some View {
        VStack(alignment: .leading, spacing: 14) {
            Text(isTemplate ? label("Template", "Şablon") : label("File Type", "Dosya Türü")).font(.title2.bold())
            Form {
                if isTemplate {
                    TextField(label("Filename", "Dosya adı"), text: $entry.filename, prompt: Text("Notes.md"))
                        .onChange(of: entry.filename) { _, name in entry.title = name }
                } else {
                    TextField(label("Menu name", "Menü adı"), text: $entry.title, prompt: Text("Rust"))
                    TextField(label("Extension", "Uzantı"), text: Binding(get: {
                        entry.filename.split(separator: ".", maxSplits: 1).dropFirst().first.map(String.init) ?? ""
                    }, set: { value in
                        let ext = value.hasPrefix(".") ? String(value.dropFirst()) : value
                        entry.filename = label("New File.", "Yeni Dosya.") + ext
                    }), prompt: Text("rs"))
                    Picker(label("Section", "Bölüm"), selection: $entry.group) {
                        ForEach([NewGroup.main, .code, .config], id: \.self) { group in
                            Text(group.title).tag(group)
                        }
                    }
                }
                Picker(label("Icon", "Simge"), selection: $entry.symbol) {
                    Text(label("Automatic", "Otomatik")).tag(String?.none)
                    ForEach(["doc", "star", "terminal", "hammer", "note", "book", "gear", "curlybraces"],
                            id: \.self) { symbol in
                        Label(symbol, systemImage: symbol).tag(Optional(symbol))
                    }
                }
            }
            if isTemplate && !binary {
                Text(label("Initial content", "Başlangıç içeriği")).font(.headline)
                TextEditor(text: Binding(get: { entry.text ?? "" }, set: { entry.text = $0 }))
                    .font(.system(.body, design: .monospaced)).frame(height: 160)
                    .border(.separator)
            }
            HStack {
                Spacer()
                Button(label("Cancel", "Vazgeç")) { dismiss() }.keyboardShortcut(.cancelAction)
                Button(label("Save", "Kaydet")) { save() }
                    .disabled(!valid || (!isTemplate && !validSuffix)).keyboardShortcut(.defaultAction)
            }
        }.padding(24).frame(width: 440)
    }

    private var validSuffix: Bool {
        let parts = entry.filename.split(separator: ".", maxSplits: 1)
        return parts.count == 2 && NewEntry.validExtension(String(parts[1]))
    }

    private func save() {
        if binary { entry.text = nil }
        var layout = model.prefs.layout
        if let index = layout.custom.firstIndex(where: { $0.id == entry.id }) {
            layout.custom[index] = entry
        } else { layout.custom.append(entry) }
        model.prefs.layout = layout
        model.menuGroup = entry.group
        dismiss()
    }
}
