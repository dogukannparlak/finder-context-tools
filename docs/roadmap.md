**English** · [Türkçe](../tr/roadmap.tr.md)

# Implementation Roadmap

Phased implementation order for `finder-context-tools`, derived from [future.md](../future.md) and [similar-apps.md](similar-apps.md). Phases are ordered to resolve technical and sandboxing risks first, deliver a usable daily MVP early, and layer higher-risk filesystem and Finder integrations incrementally.

## Phase 0 — Technical Spike & Project Scaffold

Validate the open questions in [future.md](../future.md#open-questions) before building full features.

- [ ] Create the Xcode project structure: host app (`FinderContextTools`), `FinderSync` extension, shared core module (`Shared`), `Swift Testing` target, and a single-command build/install script (`scripts/build.sh`).
- [ ] Verify `FIFinderSync` behavior in a prototype:
  - [ ] Main context-menu placement for folders, files, and folder backgrounds (`contextualMenuForContainer` / `contextualMenuForItems`).
  - [ ] Hiding item commands on multi-item selections.
  - [ ] Monitored root scope (`/`, `~`, `/Volumes`).
  - [ ] Host app ↔ extension communication and shared state (App Group vs. file/URL-scheme fallback, especially under ad-hoc vs. Apple Development signing).
- [ ] Set up `os.Logger` (with private path masking) and bilingual (EN/TR) localization infrastructure.

## Phase 1 — Zero-Dialog Core Commands (MVP)

Deliver daily-value commands that execute directly from the context menu without modal dialogs.

- [ ] **Copy Path ›** — Full Path, Shell-Escaped Path, and Name Only (folder, folder background, file).
- [ ] **Open Terminal** — Open in the configured terminal (defaulting to `Terminal.app`) with auto-detection for installed terminals (Ghostty, iTerm2, Warp, WezTerm, kitty, Alacritty, Terminal).
- [ ] **Open With ›** — Auto-detected editors/IDEs (VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains IDEs), other apps able to open folders, and **Other…** application picker.
- [ ] *(Recommended)* Introduce a minimal Settings window here so terminal and pinned-app preferences can be tested live from Phase 1 onward.

## Phase 2 — Creation Dialogs & Templates

Add host-app dialogs triggered from the `FinderSync` extension.

- [ ] **New File…** dialog — Target folder display, focused filename field, Type selector (`.txt`, `.md`, No Extension, Custom), duplicate-name warning, Return/Esc shortcuts, and revealing/selecting the created file in Finder.
- [ ] **New File ›** templates — **Save as template** checkbox, one-click empty file creation, Finder-style conflict numbering (`notes 2.md`, `.env 2`), and **Manage Templates…**.
- [ ] **New Folder Inside…** dialog — Creates a subfolder inside the right-clicked folder without navigating away, with duplicate-name validation.

## Phase 3 — Move Operations & Opt-In Permanent Delete

Implement stateful and destructive filesystem operations with strict conflict safety.

- [ ] **Cut** & **Move Cut Item Here** — Shared internal move buffer, conditional menu visibility while queued, non-destructive conflict handling (never overwrite), and clearing the buffer after move.
- [ ] **Move to Favorite ›** — One-click move into favorite destination folders configured in Settings, with conflict protection.
- [ ] **Delete Permanently…** — Disabled by default in Settings (opt-in), irreversible confirmation dialog, deletes directly without moving to Trash.

## Phase 4 — Finder System Integrations

Add commands that interact with Finder’s own window state and preferences (may require AppleEvent / Automation permissions).

- [ ] **Go to Parent Folder** — Folder background only, hidden at `/`, navigates up one directory even when Finder’s native Back button is disabled (e.g., windows opened via `open .`).
- [ ] **Show/Hide Hidden Files** — Folder background only, toggles hidden files (`.env`, `.gitignore`, etc.) and refreshes Finder’s view cleanly.

## Phase 5 — Full Settings App & Per-Extension Rules

Complete the standard macOS Settings window (no menu bar icon; always reachable via Dock).

- [ ] Per-command menu visibility toggles (including opt-in **Delete Permanently…**).
- [ ] **Per-extension visibility rules** — Restrict or hide selected file commands by file extension.
- [ ] Management UI for default terminal, **Open With ›** pinned favorites, file templates (add/remove/reorder), and favorite move destinations (add/remove/reorder).
- [ ] Extension enablement status indicator and optional launch-at-login (`SMAppService.mainApp`, disabled by default).

## Phase 6 — Quality, Packaging & Distribution

- [ ] Core logic unit tests and missing-translation checks with `Swift Testing`, clean `SwiftLint`, and visual checks in light/dark themes across EN and TR.
- [ ] `GitHub Actions` macOS CI, DMG + `SHA256SUMS` release script, in-app SHA-256 verified updater (no Sparkle), and optional CLI helper (`enable` / `status`).
- [ ] Update [README.md](../README.md), [AGENTS.md](../AGENTS.md), [CHANGELOG.md](../CHANGELOG.md), and their `tr/` counterparts with build, run, and test commands.

## Key Risks to Track Early

- **Signing & App Groups:** Without an Apple Development certificate, ad-hoc signing changes code identity on each build, which can reset Finder extension permissions and break App Group entitlements. Validate this in Phase 0.
- **Incremental Settings UI:** Building the Settings window incrementally from Phase 1 (adding one tab/section per phase) avoids testing blind until Phase 5.
