**English** · [Türkçe](tr/future.tr.md)

# Finder context menu

Commands appear directly in Finder’s main context menu. All item commands appear only for a single selected item and are hidden when multiple items are selected.

## Command overview

| Command | Folder | Folder Background | File |
| --- | :---: | :---: | :---: |
| **Open With ›** | Yes | Yes | — |
| **Copy Path ›** | Yes | Yes | Yes |
| **New File… / ›** | Yes | Yes | — |
| **New Folder Inside…** | Yes | — | — |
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
- **New File… / ›** — Creates a file inside the right-clicked folder. Shows as a single **New File…** item when no templates are saved, or as a **New File ›** submenu once templates exist (see [New File templates](#new-file-templates)).
- **New Folder Inside…** — Opens the [new folder dialog](#new-folder-dialog) targeting the right-clicked folder.
- **Open Terminal** — Opens the configured terminal (defaulting to `Terminal.app`, with installed terminals auto-detected in Settings) with the selected folder as its working directory.
- **Cut** — Queues the selected folder in the app’s internal move buffer without modifying the filesystem yet.
- **Move Cut Item Here** — Appears only when an item is queued via **Cut**; moves the queued item into the right-clicked folder and clears the move buffer. Does not overwrite on name conflicts.
- **Move to Favorite ›** — Lists favorite destination folders configured in Settings and moves the selected folder into the chosen destination.
- **Delete Permanently…** — Disabled by default in Settings. Opens a confirmation dialog warning that the action cannot be undone, then deletes the folder directly without moving it to the Trash.

## Folder Background

[Reference screenshot](docs/references/finder-background-context-menu.png)

- **Open With ›** — Lists pinned favorite applications, auto-detected editors/IDEs, and applications that can open the open folder. **Other…** opens the application picker.
- **Copy Path ›** — Submenu with **Full Path**, **Shell-Escaped Path**, and **Name Only** for the open folder.
- **New File… / ›** — Creates a file in the open folder whose background was right-clicked, using the [file creation dialog](#file-creation-dialog) or a saved template.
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

## Dialogs

### File creation dialog

The dialog shows the destination folder and focuses the **File Name** field. The **Type** options are Plain Text (.txt), Markdown (.md), No Extension, and Custom. Choosing **Custom** reveals an extension field. Ticking **Save as template** also saves the resulting file name to the template list (ignoring duplicates). **Create** saves the file to the destination folder and selects it in Finder. Return creates the file and Esc cancels. If the name is already taken, the dialog stays open and shows a warning below the name field.

### New File templates

When at least one template is saved, **New File…** becomes a **New File ›** submenu:

1. **New File…** at the top to open the file creation dialog.
2. Saved templates (e.g., `notes.md`, `.env`, `README.md`, `todo.txt`) — clicking a template creates an empty file in one click and selects it in Finder. If the name is already taken, Finder-style numbering is used (`notes 2.md`, or `.env 2` for extensionless/dot files).
3. **Manage Templates…** at the bottom to open the template management section in Settings.

### New folder dialog

The dialog shows the destination folder and focuses the folder name field. **Create** adds the subfolder and closes the dialog. Finder stays at the current location. Return creates the folder and Esc cancels. If the name is already taken, the dialog stays open and shows a warning below the name field. For example, right-clicking `Design` and entering `Drafts` creates `Design/Drafts`.

## Settings app

Configuration lives in a standard macOS app window (no menu bar icon, since the Finder Sync extension runs independently in the background):

- **Menu visibility:** Toggle individual context-menu commands on or off (including opt-in **Delete Permanently…**).
- **Per-extension visibility rules:** Optionally restrict selected file commands to specific file extensions (or hide them for given extensions).
- **Default terminal:** Auto-detects installed terminals (Ghostty, iTerm2, Warp, WezTerm, kitty, Alacritty, `Terminal.app`) and lets the user choose the default for **Open Terminal** (defaults to `Terminal.app`).
- **Pinned apps for Open With:** Auto-detects installed editors/IDEs (VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains IDEs, etc.) and manages pinned favorites shown in **Open With ›**.
- **File templates:** Add, remove, and reorder templates shown under **New File ›**.
- **Favorite destinations:** Add, remove, and reorder destination folders for **Move to Favorite ›**.

## Open questions

- **Menu placement and background support:** A prototype will verify whether `FinderSync` (`FIFinderSync`) places commands directly in the main context menu and shows them on the folder background as expected.
- **Monitored scope:** Determine which root directories `FinderSync` needs to watch so commands appear reliably across user folders.
- **Hidden files toggle & parent navigation:** Verify the cleanest sandbox-compatible mechanisms for toggling Finder’s hidden-files setting and navigating the active Finder window to its parent folder.
- **Shared state:** Confirm App Group storage for syncing Settings, templates, and the **Cut** move buffer between the Settings app and the `FinderSync` extension.
