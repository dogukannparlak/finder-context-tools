import AppKit

package enum Applications {
    package static let terminals = [
        "com.apple.Terminal", "com.mitchellh.ghostty", "com.googlecode.iterm2",
        "dev.warp.Warp-Stable", "com.github.wez.wezterm", "net.kovidgoyal.kitty", "org.alacritty"
    ]
    package static let editors = [
        "com.microsoft.VSCode", "com.todesktop.230313mzl4w4u92", "com.exafunction.windsurf",
        "dev.zed.Zed", "com.apple.dt.Xcode", "com.jetbrains.intellij", "com.jetbrains.intellij.ce",
        "com.jetbrains.pycharm", "com.jetbrains.pycharm.ce", "com.jetbrains.WebStorm",
        "com.jetbrains.goland", "com.jetbrains.CLion", "com.jetbrains.rider", "com.jetbrains.PhpStorm"
    ]

    package static func installed(_ ids: [String]) -> [URL] {
        ids.compactMap { NSWorkspace.shared.urlForApplication(withBundleIdentifier: $0) }
    }

    package static func name(_ url: URL) -> String { url.deletingPathExtension().lastPathComponent }

    package static func options(_ folder: URL, pins: [URL]) -> [URL] {
        let other = NSWorkspace.shared.urlsForApplications(toOpen: folder)
        var seen = Set<URL>()
        return [pins, installed(editors), other].flatMap { group in
            group.filter { seen.insert($0.standardizedFileURL).inserted }
                .sorted { name($0).localizedStandardCompare(name($1)) == .orderedAscending }
        }
    }

    package static func escaped(_ path: String) -> String {
        "'" + path.replacingOccurrences(of: "'", with: "'\\''") + "'"
    }
}
