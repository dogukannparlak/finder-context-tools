**English** · [Türkçe](tr/README.tr.md)

# Finder Context Tools

<img width="96" alt="Finder Context Tools" src="docs/logo.svg">

A macOS utility with 11 Finder context-menu commands.

The app supports copying paths (full, shell-escaped, or name only), creating files (including saved templates) and subfolders, opening folders with auto-detected editors or pinned apps, opening a configured terminal, navigating to the parent folder, Cut & Move, moving items to favorite folders, toggling hidden files, opt-in permanent delete, and managing preferences (including per-extension rules) in a standard macOS settings window. See [the feature plan](future.md) for behavior and open design questions, and [the implementation roadmap](docs/roadmap.md) for the phased build order.

## Setup and verification

Requires macOS 15+, Xcode with Swift 6, XcodeGen and SwiftLint. Install tools with `brew install xcodegen swiftlint`.

1. Run `scripts/build.sh run` to generate the project, build, install in /Applications and launch. Installation stops if a copy already exists.
2. Enable Finder Context Tools in **General → Manage Extensions**. Use `scripts/fct status` to list registrations or `scripts/fct enable` to open System Settings.
3. In a temporary folder, right-click one item, empty space and multiple items. Try Copy Path and New File first.

Use `scripts/build.sh build` to compile only, `scripts/build.sh test` for Swift Testing, and `swiftlint lint --strict` for lint. Without Apple Development the script uses ad-hoc signing. Check App Group access and extension permissions separately in that configuration.

## Limits

- Finder Sync watches `/` and `/Volumes`. Menu placement and command delivery were verified under Documents. External volumes remain untested.
- Parent navigation uses Finder Automation. The hidden files shortcut may also require System Events and Accessibility. Terminal apps vary in how they handle opening directories.
- Moves are limited to one volume and preserve the source on conflicts. Permanent deletion is off by default.
- `scripts/release.sh` produces a local DMG and SHA256SUMS. Tag GitHub releases as `v<VERSION>`. The package is not notarized.

## Updates

From 0.1.0, open the [0.1.1 DMG](https://github.com/dogukannparlak/finder-context-tools/releases/tag/v0.1.1), quit the app and replace the copy in Applications.

Starting with 0.1.1 the app checks the latest stable GitHub release at launch when due and daily while running. Turn off **General → Check for updates daily** to use only manual checks. **Update and Restart** downloads the DMG, checks SHA-256, app identity, signing requirement and version, then replaces the app. A launch failure triggers rollback. The installation directory must be writable. Ad-hoc builds and changes in signing identity may require manual installation.
