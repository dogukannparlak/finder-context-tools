**English** · [Türkçe](tr/future.tr.md)

# Finder context menu

Commands appear directly in Finder’s main context menu. All item commands appear only for a single selected item and are hidden when multiple items are selected.

## Command overview

| Command | Folder | Folder Background | File |
| --- | :---: | :---: | :---: |
| **Open With ›** | Yes | — | Yes |
| **Copy Path** | Yes | Yes | Yes |
| **New File…** | Yes | Yes | — |
| **New Folder Inside…** | Yes | — | — |
| **Open Terminal** | Yes | Yes | — |

## Folder

[Reference screenshot](docs/references/finder-folder-context-menu.png)

- **Open With ›** — Lists applications that can open the selected folder, sorted by name. **Other…** opens the application picker. The chosen application opens the folder.
- **Copy Path** — Copies the selected folder’s full path to the clipboard as plain text.
- **New File…** — Creates a file inside the folder that was right-clicked. Opens the [file creation dialog](#file-creation-dialog) targeting that folder.
- **New Folder Inside…** — Opens the [new folder dialog](#new-folder-dialog) targeting the right-clicked folder.
- **Open Terminal** — Opens the configured terminal (defaulting to Terminal.app) with the selected folder as its working directory.

## Folder Background

[Reference screenshot](docs/references/finder-background-context-menu.png)

- **Copy Path** — Copies the open folder’s full path to the clipboard as plain text.
- **New File…** — Creates a file in the open folder whose background was right-clicked. Opens the [file creation dialog](#file-creation-dialog).
- **Open Terminal** — Opens the configured terminal (defaulting to Terminal.app) with the open folder as its working directory.

## File

[Reference screenshot](docs/references/finder-file-context-menu.png)

- **Open With ›** — Lists applications that can open the selected file, sorted by name. **Other…** opens the application picker. The chosen application opens the file.
- **Copy Path** — Copies the selected file’s full path to the clipboard as plain text.

## Dialogs

### File creation dialog

The dialog shows the destination folder and focuses the **File Name** field. The **Type** options are Plain Text (.txt), Markdown (.md), No Extension, and Custom. Choosing **Custom** reveals an extension field. **Create** saves the file to the destination folder and selects it in Finder. Return creates the file and Esc cancels. If the name is already taken, the dialog stays open and shows a warning below the name field.

### New folder dialog

The dialog shows the destination folder and focuses the folder name field. **Create** adds the subfolder and closes the dialog. Finder stays at the current location. Return creates the folder and Esc cancels. If the name is already taken, the dialog stays open and shows a warning below the name field. For example, right-clicking `Design` and entering `Drafts` creates `Design/Drafts`.

## Open questions

- **Menu placement and background support:** A prototype will verify whether `FinderSync` (`FIFinderSync`) places commands directly in the main context menu and shows them on the folder background as expected.
- **Monitored scope:** Determine which root directories `FinderSync` needs to watch so commands appear reliably across user folders.
- **Terminal selection UI:** Decide how the user picks their preferred terminal application (e.g., settings window or menu bar app).
