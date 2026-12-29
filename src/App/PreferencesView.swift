import SwiftUI
import FinderSync
import ServiceManagement
import Shared

struct PreferencesView: View {
    @ObservedObject var model: Controller
    @State private var enabled = FIFinderSyncController.isExtensionEnabled
    @State private var login = SMAppService.mainApp.status == .enabled
    @State private var name = ""
    @AppStorage("automaticUpdates") private var automatic = true
    @State private var checking = false

    var body: some View {
        TabView(selection: $model.section) {
            Tab(label("General", "Genel"), systemImage: "gearshape", value: 0) { general }
            Tab(label("Commands", "Komutlar"), systemImage: "contextualmenu.and.cursorarrow", value: 1) {
                commands
            }
            Tab(Command.openWith.title, systemImage: "app", value: 2) {
                list($model.prefs.pinned, display: Applications.name) {
                    Button(label("Pin Application…", "Uygulama Sabitle…")) { choose(true) }
                    Menu(label("Editors", "Editörler")) {
                        ForEach(Applications.installed(Applications.editors), id: \.self) { app in
                            Button(Applications.name(app)) { pin(app) }
                        }
                    }
                }
            }
            Tab(label("Templates", "Şablonlar"), systemImage: "doc", value: 3) {
                list($model.prefs.templates, display: templateName) {
                    TextField("notes.md", text: $name)
                    Button(label("Add", "Ekle")) { model.prefs.templates.append(name); name = "" }
                        .disabled(!Files.valid(name) || model.prefs.templates.contains(name))
                }
            }
            Tab(label("Destinations", "Hedefler"), systemImage: "folder", value: 4) {
                list($model.prefs.favorites, display: folderPath) {
                    Button(label("Add Folder…", "Klasör Ekle…")) { choose(false) }
                }
            }
        }
        .padding()
        .frame(minWidth: 680, idealWidth: 720, minHeight: 510, idealHeight: 560)
        .onReceive(NotificationCenter.default.publisher(for: NSApplication.didBecomeActiveNotification)) { _ in
            enabled = FIFinderSyncController.isExtensionEnabled
            login = SMAppService.mainApp.status == .enabled
        }
    }

    private var general: some View {
        Form {
            Section("Finder Sync") {
                LabeledContent {
                    Button(label("Manage Extensions…", "Uzantıları Yönet…")) {
                        FIFinderSyncController.showExtensionManagementInterface()
                    }
                } label: {
                    Label(enabled ? label("Enabled", "Etkin") : label("Disabled", "Kapalı"),
                          systemImage: enabled ? "checkmark.circle.fill" : "exclamationmark.circle")
                        .foregroundStyle(enabled ? Color.green : Color.orange)
                }
                Toggle(label("Launch at login", "Oturum açıldığında başlat"), isOn: $login)
                    .onChange(of: login) { _, value in changeLogin(value) }
            }
            Section {
                Picker(label("Default terminal", "Varsayılan terminal"), selection: $model.prefs.terminal) {
                    ForEach(Applications.installed(Applications.terminals), id: \.self) { url in
                        Text(Applications.name(url)).tag(Bundle(url: url)?.bundleIdentifier ?? "")
                    }
                }
                if let item = model.prefs.queued {
                    LabeledContent(item.url.lastPathComponent) {
                        Button(label("Cancel Cut", "Kesmeyi İptal Et")) { model.prefs.queued = nil }
                    }
                }
            }
            Section {
                Toggle(label("Check for updates daily", "Güncellemeleri her gün denetle"), isOn: $automatic)
                    .onChange(of: automatic) { _, enabled in
                        if enabled { Updates.start() } else { Updates.stop() }
                    }
                LabeledContent("Finder Context Tools " + Updates.version) {
                    Button(label("Check for Updates…", "Güncellemeleri Denetle…")) {
                        checking = true
                        Task {
                            defer { checking = false }
                            do { try await Updates.check() } catch { model.present(error) }
                        }
                    }.disabled(checking)
                }
            }
        }.formStyle(.grouped)
    }

    private func changeLogin(_ value: Bool) {
        let service = SMAppService.mainApp
        guard value != (service.status == .enabled) else { return }
        do {
            if value { try service.register() } else { try service.unregister() }
            if service.status == .requiresApproval { SMAppService.openSystemSettingsLoginItems() }
        } catch { model.present(error) }
        login = service.status == .enabled
    }

    private var commands: some View {
        Form {
            Section(label("Menu visibility", "Menü görünürlüğü")) {
                ForEach(Command.allCases, id: \.self) { command in
                    Toggle(command.title, isOn: Binding(get: { !model.prefs.disabled.contains(command) }, set: {
                        if $0 { model.prefs.disabled.remove(command) } else { model.prefs.disabled.insert(command) }
                    }))
                }
            }
            Section(label("File rules · leave blank for all", "Dosya kuralları · tümü için boş bırakın")) {
                ForEach(Command.allCases.filter(\.fileAction), id: \.self) { command in
                    let rule = Binding<Rule>(
                        get: { model.prefs.rules[command] ?? Rule() },
                        set: { model.prefs.rules[command] = $0 }
                    )
                    HStack {
                        Picker(command.title, selection: rule.exclude) {
                            Text(label("Only", "Yalnızca")).tag(false)
                            Text(label("Except", "Hariç")).tag(true)
                        }
                        TextField("txt, md", text: rule.extensions).frame(width: 170)
                    }
                }
            }
        }.formStyle(.grouped)
    }

    private func templateName(_ value: String) -> String { value }
    private func folderPath(_ value: URL) -> String { value.path }

    private func pin(_ url: URL) {
        if !model.prefs.pinned.contains(url) { model.prefs.pinned.append(url) }
    }

    private func choose(_ application: Bool) {
        guard let url = model.pick(application: application) else { return }
        if application { pin(url) } else if !model.prefs.favorites.contains(url) { model.prefs.favorites.append(url) }
    }

    private func list<Value: Hashable>(_ values: Binding<[Value]>, display: @escaping (Value) -> String,
                                       @ViewBuilder controls: () -> some View) -> some View {
        VStack {
            List {
                ForEach(values.wrappedValue, id: \.self) { value in
                    if let index = values.wrappedValue.firstIndex(of: value) {
                        HStack {
                            Text(display(value)).lineLimit(1).truncationMode(.middle)
                            Spacer()
                            Button(label("Up", "Yukarı"), systemImage: "arrow.up") {
                                values.wrappedValue.swapAt(index, index - 1)
                            }.disabled(index == 0)
                            Button(label("Down", "Aşağı"), systemImage: "arrow.down") {
                                values.wrappedValue.swapAt(index, index + 1)
                            }.disabled(index + 1 == values.wrappedValue.count)
                            Button(label("Remove", "Kaldır"), systemImage: "minus.circle") {
                                values.wrappedValue.remove(at: index)
                            }
                        }.labelStyle(.iconOnly).buttonStyle(.borderless)
                    }
                }
            }.overlay {
                if values.wrappedValue.isEmpty {
                    ContentUnavailableView(label("No items yet", "Henüz öğe yok"), systemImage: "tray")
                }
            }
            HStack { controls(); Spacer() }
        }.padding()
    }
}
