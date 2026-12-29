**English** · [Türkçe](tr/CHANGELOG.tr.md)

# Changelog

## [Unreleased]

## [0.1.2] - 2026-12-29

- **General → Language** offers System, Turkish and English for both the app and its Finder commands.

- **➕ New** replaces **New File**. The original dialog is available under **Custom File…** in the submenu.

- **New** menu with type-first creation and naming in Finder. Includes folders, aliases, Office documents, ZIP, code and configuration files, reordering, pins, text templates and an isolated preview.

## [0.1.1] - 2026-12-29

### Added

- Daily automatic update checks with a switch in General.
- Confirmed download, SHA-256 and signature validation, in-place installation and restart.
- A folder and pointer app icon.

## [0.1.0] - 2026-12-29

### Added

- Swift 6 app, 11 Finder commands, bilingual Settings, Swift Testing, macOS CI and SHA-256 verified DMG updates.

- Initial repository structure and bilingual READMEs.
- Design notes for Copy Path, New File, Open With, and Open Terminal.
- Context-menu layout and interaction details for each Finder selection.
- A command to create a subfolder inside the right-clicked folder.
- Missing language counterparts for the feature plan, agent instructions, and changelog.
- Copy Path in the folder background menu, a command overview table, and an open questions section in the feature plan.
- Open With in the folder background menu, Copy Path submenu (Full Path, Shell-Escaped Path, Name Only), Move to Favorite, Show/Hide Hidden Files, and a standard macOS Settings window for customization.
- Research notes on similar Finder context-menu apps and candidate features in `docs/similar-apps.md` and `tr/similar-apps.tr.md`.
- New File templates (`Save as template`, `New File ›` submenu, Finder-style conflict numbering, `Manage Templates…`), Go to Parent Folder, auto-detected terminals/editors, Cut & Move, opt-in Permanent Delete, and per-extension visibility rules in the feature plan.
- Phased implementation roadmap in `docs/roadmap.md` and `tr/roadmap.tr.md`.

### Changed

- All item commands apply only to single-item selections and are hidden for multi-item selections.
- Open Terminal supports a configurable terminal application (defaulting to Terminal.app) and is available for folders and folder backgrounds (removed from files).
- Planned app commands appear directly in Finder’s context menu.
- Refined the folder, background, and file menus using screenshots of the current Finder setup.
- Organized planned commands by folder, background, and file context, moved dialog specifications to a top-level section, and omitted existing Finder commands from the feature plan.
- Moved Turkish documentation into `tr/` and updated cross-language and reference links.
