import AppKit
import SwiftUI
import Shared
import OSLog

@main
@MainActor
final class Controller: NSObject, NSApplicationDelegate, ObservableObject {
    static func main() {
        let delegate = Controller()
        NSApplication.shared.delegate = delegate
        withExtendedLifetime(delegate) { NSApplication.shared.run() }
    }

    @Published var prefs = Preferences() {
        didSet {
            if prefs.language != oldValue.language {
                prefs.language.apply()
                configureMenu()
                window?.title = windowTitle
            }
            do { try Store.save(prefs) } catch { present(error) }
        }
    }
    @Published var section = Build.preview ? 3 : 0
    @Published var menuGroup = NewGroup.main
    @Published var editor: CustomEntry?
    var renameTask: Task<Void, Never>?
    private var window: NSWindow?
    private var receivedAction = false
    private var pending = [Request]()
    private var processing = false

    func applicationWillFinishLaunching(_ notification: Notification) {
        do { prefs = try Store.read() } catch { present(error) }
        configureMenu()
    }

    private var windowTitle: String {
        Build.preview ? "Finder Context Tools · " + label("Preview") : "Finder Context Tools"
    }

    private func configureMenu() {
        let main = NSMenu()
        let menu = NSMenu()
        main.addItem(withTitle: "", action: nil, keyEquivalent: "").submenu = menu
        menu.addItem(withTitle: label("Settings…"), action: #selector(settings), keyEquivalent: ",")
            .target = self
        menu.addItem(withTitle: label("Quit"), action: #selector(NSApplication.terminate(_:)),
                     keyEquivalent: "q")
        let edit = NSMenu(title: label("Edit Menu Title"))
        main.addItem(withTitle: edit.title, action: nil, keyEquivalent: "").submenu = edit
        for (title, selector, key) in [(label("Cut"), "cut:", "x"), (label("Copy"), "copy:", "c"),
                                        (label("Paste"), "paste:", "v"),
                                        (label("Select All"), "selectAll:", "a")] {
            edit.addItem(withTitle: title,
                         action: NSSelectorFromString(selector), keyEquivalent: key)
        }
        NSApp.mainMenu = main
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        if !receivedAction { settings() }
        if !Build.preview { Updates.start() }
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        settings()
        return true
    }

    @objc func settings() {
        if window == nil {
            let panel = NSWindow(contentViewController: NSHostingController(rootView: PreferencesView(model: self)))
            panel.title = windowTitle
            panel.isReleasedWhenClosed = false
            panel.center()
            window = panel
        }
        window?.makeKeyAndOrderFront(nil)
        NSApp.activate()
    }

    func present(_ error: Error) {
        log.error("\(error.localizedDescription, privacy: .private)")
        NSApp.activate()
        NSAlert(error: error).runModal()
    }

    func application(_ application: NSApplication, open urls: [URL]) {
        for url in urls where url.scheme == Build.scheme && url.host == "run" {
            guard let token = UUID(uuidString: url.lastPathComponent),
                  let request = try? Store.consume(token) else {
                log.error("Unrecognized or expired action")
                continue
            }
            log.notice("Received \(request.command.rawValue, privacy: .public)")
            receivedAction = true
            pending.append(request)
        }
        guard !processing else { return }
        processing = true
        defer { processing = false }
        while !pending.isEmpty {
            do { try execute(pending.removeFirst()) } catch { present(error) }
        }
    }
}
