**English** · [Türkçe](tr/future.tr.md)

# Finder context menu

Commands appear directly in Finder’s main context menu. All item commands appear only for a single selected item and are hidden when multiple items are selected.

## Command overview

| Command | Folder | Folder Background | File |
| --- | :---: | :---: | :---: |
| **Open With ›** | Yes | Yes | — |
| **Copy Path ›** | Yes | Yes | Yes |
| **New ›** | Yes | Yes | — |
| **Open Terminal** | Yes | Yes | — |
| **Go to Parent Folder** | — | Yes | — |
| **Cut** | Yes | — | Yes |
| **Move Cut Item Here** | Yes* | Yes* | — |
| **Move to Favorite ›** | Yes | — | Yes |
| **Show/Hide Hidden Files** | — | Yes | — |
| **Delete Permanently…** | Yes† | — | Yes† |

\* Shown only while an item is queued via **Cut**.  
† Disabled by default in Settings.

## Folder

[Reference screenshot](docs/references/finder-folder-context-menu.png)

- **Open With ›** — Lists pinned favorite applications (from Settings), auto-detected installed code editors/IDEs (e.g., VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains IDEs), and other applications that can open the selected folder, sorted by name. **Other…** opens the application picker. The chosen application opens the folder.
- **Copy Path ›** — Submenu with **Full Path**, **Shell-Escaped Path**, and **Name Only**; copies the chosen format to the clipboard as plain text.
- **New ›** — Creates an item inside the selected folder.
- **Open Terminal** — Opens the configured terminal (defaulting to `Terminal.app`, with installed terminals auto-detected in Settings) with the selected folder as its working directory.
- **Cut** — Queues the selected folder in the app’s internal move buffer without modifying the filesystem yet.
- **Move Cut Item Here** — Appears only when an item is queued via **Cut**; moves the queued item into the right-clicked folder and clears the move buffer. Does not overwrite on name conflicts.
- **Move to Favorite ›** — Lists favorite destination folders configured in Settings and moves the selected folder into the chosen destination.
- **Delete Permanently…** — Disabled by default in Settings. Opens a confirmation dialog warning that the action cannot be undone, then deletes the folder directly without moving it to the Trash.

## Folder Background

[Reference screenshot](docs/references/finder-background-context-menu.png)

- **Open With ›** — Lists pinned favorite applications, auto-detected editors/IDEs, and applications that can open the open folder. **Other…** opens the application picker.
- **Copy Path ›** — Submenu with **Full Path**, **Shell-Escaped Path**, and **Name Only** for the open folder.
- **New ›** — Creates an item in the open folder.
- **Open Terminal** — Opens the configured terminal (defaulting to `Terminal.app`) with the open folder as its working directory.
- **Go to Parent Folder** — Navigates the current Finder window up one directory level, even when Finder’s native Back button is disabled (for example, windows opened via `open .`). Hidden at the filesystem root (`/`).
- **Move Cut Item Here** — Appears only when an item is queued via **Cut**; moves the queued item into the open folder and clears the move buffer.
- **Show/Hide Hidden Files** — Toggles visibility of hidden files (such as `.env` and `.gitignore`) in Finder.

## File

[Reference screenshot](docs/references/finder-file-context-menu.png)

- **Copy Path ›** — Submenu with **Full Path**, **Shell-Escaped Path**, and **Name Only** for the selected file.
- **Cut** — Queues the selected file in the app’s internal move buffer without modifying the filesystem yet.
- **Move to Favorite ›** — Lists favorite destination folders configured in Settings and moves the selected file into the chosen destination.
- **Delete Permanently…** — Disabled by default in Settings. Opens a confirmation dialog warning that the action cannot be undone, then deletes the file directly without moving it to the Trash.

> File commands can be restricted to specific file extensions using [per-extension visibility rules](#settings-app).

## Type first, name last

**New** offers folders, aliases, text, Markdown, Word, Excel, PowerPoint and ZIP. Code, configuration and templates have submenus. Aliases require a target. Custom File… accepts a name and extension and can save the name as a template.

Finder selects the created item and starts editing when permissions and focus allow. Return confirms the name and Escape keeps the default. Conflicts use automatic numbering. Templates can include initial text. Usage frequency never changes the ordering.

## Settings app

Configuration lives in a standard macOS app window (no menu bar icon, since the Finder Sync extension runs independently in the background):

- **Menu visibility:** Toggle individual context-menu commands on or off (including opt-in **Delete Permanently…**).
- **Per-extension visibility rules:** Optionally restrict selected file commands to specific file extensions (or hide them for given extensions).
- **Default terminal:** Auto-detects installed terminals (Ghostty, iTerm2, Warp, WezTerm, kitty, Alacritty, `Terminal.app`) and lets the user choose the default for **Open Terminal** (defaults to `Terminal.app`).
- **Pinned apps for Open With:** Auto-detects installed editors/IDEs (VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains IDEs, etc.) and manages pinned favorites shown in **Open With ›**.
- **New** manages ordering, pins, visibility, custom file types and templates.
- **Favorite destinations:** Add, remove, and reorder destination folders for **Move to Favorite ›**.

## Open questions

- **Menu placement and background support:** A prototype will verify whether `FinderSync` (`FIFinderSync`) places commands directly in the main context menu and shows them on the folder background as expected.
- **Monitored scope:** Determine which root directories `FinderSync` needs to watch so commands appear reliably across user folders.
- **Hidden files toggle & parent navigation:** Verify the cleanest sandbox-compatible mechanisms for toggling Finder’s hidden-files setting and navigating the active Finder window to its parent folder.
- **Shared state:** Confirm App Group storage for syncing Settings, templates, and the **Cut** move buffer between the Settings app and the `FinderSync` extension.
