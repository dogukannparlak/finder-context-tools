**English** · [Türkçe](tr/future.tr.md)

# Finder context menu

Commands appear directly in Finder’s main context menu. All item commands appear only for a single selected item and are hidden when multiple items are selected.

## Command overview

| Command | Folder | Folder Background | File |
| --- | :---: | :---: | :---: |
| **Open With ›** | Yes | Yes | — |
| **Copy Path ›** | Yes | Yes | Yes |
| **New File…** | Yes | Yes | — |
| **New Folder Inside…** | Yes | — | — |
| **Open Terminal** | Yes | Yes | — |
| **Move to Favorite ›** | Yes | — | Yes |
| **Show/Hide Hidden Files** | — | Yes | — |

## Folder

[Reference screenshot](docs/references/finder-folder-context-menu.png)

- **Open With ›** — Lists pinned favorite applications (from Settings) and applications that can open the selected folder, sorted by name. **Other…** opens the application picker. The chosen application opens the folder.
- **Copy Path ›** — Submenu with **Full Path**, **Shell-Escaped Path**, and **Name Only**; copies the chosen format to the clipboard as plain text.
- **New File…** — Creates a file inside the folder that was right-clicked. Opens the [file creation dialog](#file-creation-dialog) targeting that folder.
- **New Folder Inside…** — Opens the [new folder dialog](#new-folder-dialog) targeting the right-clicked folder.
- **Open Terminal** — Opens the configured terminal (defaulting to Terminal.app) with the selected folder as its working directory.
- **Move to Favorite ›** — Lists favorite destination folders configured in Settings and moves the selected folder into the chosen destination.

## Folder Background

[Reference screenshot](docs/references/finder-background-context-menu.png)

- **Open With ›** — Lists pinned favorite applications and applications that can open the open folder. **Other…** opens the application picker.
- **Copy Path ›** — Submenu with **Full Path**, **Shell-Escaped Path**, and **Name Only** for the open folder.
- **New File…** — Creates a file in the open folder whose background was right-clicked. Opens the [file creation dialog](#file-creation-dialog).
- **Open Terminal** — Opens the configured terminal (defaulting to Terminal.app) with the open folder as its working directory.
- **Show/Hide Hidden Files** — Toggles visibility of hidden files (such as `.env` and `.gitignore`) in Finder.

## File

[Reference screenshot](docs/references/finder-file-context-menu.png)

- **Copy Path ›** — Submenu with **Full Path**, **Shell-Escaped Path**, and **Name Only** for the selected file.
- **Move to Favorite ›** — Lists favorite destination folders configured in Settings and moves the selected file into the chosen destination.

## Dialogs

### File creation dialog

The dialog shows the destination folder and focuses the **File Name** field. The **Type** options are Plain Text (.txt), Markdown (.md), No Extension, and Custom. Choosing **Custom** reveals an extension field. **Create** saves the file to the destination folder and selects it in Finder. Return creates the file and Esc cancels. If the name is already taken, the dialog stays open and shows a warning below the name field.

### New folder dialog

The dialog shows the destination folder and focuses the folder name field. **Create** adds the subfolder and closes the dialog. Finder stays at the current location. Return creates the folder and Esc cancels. If the name is already taken, the dialog stays open and shows a warning below the name field. For example, right-clicking `Design` and entering `Drafts` creates `Design/Drafts`.

## Settings app

Configuration lives in a standard macOS app window (no menu bar icon, since the Finder Sync extension runs independently in the background):

- **Menu visibility:** Toggle individual context-menu commands on or off.
- **Default terminal:** Choose the terminal application launched by **Open Terminal** (defaults to `Terminal.app`).
- **Pinned apps for Open With:** Manage favorite applications shown in **Open With ›**.
- **Favorite destinations:** Add, remove, and reorder destination folders for **Move to Favorite ›**.

## Open questions

- **Menu placement and background support:** A prototype will verify whether `FinderSync` (`FIFinderSync`) places commands directly in the main context menu and shows them on the folder background as expected.
- **Monitored scope:** Determine which root directories `FinderSync` needs to watch so commands appear reliably across user folders.
- **Hidden files toggle mechanism:** Verify the cleanest sandbox-compatible way to toggle Finder’s hidden-files setting without disrupting open Finder windows.
