**English** · [Türkçe](future.tr.md)

# Finder context menu

Commands appear directly in Finder’s main context menu. **Copy Path** appears only when a single item is selected. A prototype will verify the commands’ placement and whether they appear in the folder background.

## Folder

[Reference screenshot](docs/references/finder-folder-context-menu.png)

- **Open With ›** — Lists applications that can open the selected folder, sorted by name. **Other…** opens the application picker. The chosen application opens the folder.
- **Copy Path** — Copies the selected folder’s full path to the clipboard as plain text.
- **New File…** — Creates a file inside the folder that was right-clicked. The [file creation dialog](#file-creation-dialog) shows the destination folder.
- **New Folder Inside…** — Opens a naming dialog that shows the destination folder. **Create** adds the subfolder and closes the dialog. Finder stays at the current location. If the name is already taken, the dialog stays open and shows a warning below the name field. For example, right-clicking `Tasarım` and entering `Taslaklar` creates `Tasarım/Taslaklar`.

## Folder Background

[Reference screenshot](docs/references/finder-background-context-menu.png)

- **New File…** — Creates a file in the open folder whose background was right-clicked.
- **Open Terminal** — Opens Terminal with the open folder as its working directory.

### File creation dialog

The dialog shows the destination folder and focuses the **File Name** field. The **Type** options are Plain Text (.txt), Markdown (.md), No Extension, and Custom. Choosing **Custom** reveals an extension field. **Create** saves the file to the destination folder and selects it in Finder. Return creates the file and Esc cancels. If the name is already taken, the dialog stays open and shows a warning below the name field.

## File

[Reference screenshot](docs/references/finder-file-context-menu.png)

- **Copy Path** — Copies the selected file’s full path to the clipboard as plain text.
- **Open Terminal** — Opens Terminal in the folder containing the file.
