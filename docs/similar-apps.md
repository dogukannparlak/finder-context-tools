**English** · [Türkçe](../tr/similar-apps.tr.md)

# Similar Finder Context-Menu Apps & Research

A reference list of open-source repositories and commercial macOS apps that extend Finder’s right-click menu, plus candidate features to consider for `finder-context-tools`.

## Open-source repositories

| Project | Source | Notable features | Architecture notes |
| --- | --- | --- | --- |
| **finder-menu** | https://github.com/nikgrbn/finder-menu | New File… with **Save as template** submenu (`notes 2.md` conflict naming), **Open Terminal Here** (auto-detects iTerm2, Ghostty, Warp, WezTerm, kitty, Alacritty, Terminal), **Open Folder With ›** (auto-detects IDEs/editors), **Copy Path / Copy Name**, **Go to Parent Folder**, CLI (`finder-menu enable`) & Homebrew tap. | Compact Swift app + `FinderSync` extension; maps template IDs safely (`Templates.swift`) instead of passing raw file names over URL schemes. |
| **RClick** | https://github.com/wflixu/RClick | New File templates, Open in Terminal/IDE, Copy Path, toggle hidden files, zip/unzip, permanent delete, quick-access pinned folders, SF Symbols + dark/light support. | SwiftUI management app + native `FinderSync` extension. |
| **OpenInTerminal** | https://github.com/Ji4n1ng/OpenInTerminal | Dedicated launcher for opening the current Finder folder in Terminal, iTerm2, Hyper, Alacritty, VS Code, etc., via menu or keyboard shortcut. | Lightweight Finder integration focused strictly on terminal/editor opening. |
| **finder-actions** | https://github.com/bbeny123/finder-actions | New File, Open in Terminal (e.g., Ghostty), editor shortcuts, archive compression/extraction. | Lightweight Swift Finder extension / service. |
| **FileMint** | https://github.com/FileMintApp/FileMint | New File templates, batch renaming, checksum verification, image compression. | Native Swift Finder extension. |
| **new-file-context-menu** | https://github.com/ashuvssut/new-file-context-menu | Focused helper strictly for adding New File to Finder’s context menu. | Minimal single-purpose Finder helper. |

## Commercial / App Store apps

| App | Source / Reference | Notable features |
| --- | --- | --- |
| **MouseBoost** | https://mouseboost.com | 60+ actions: Cut & Paste, New File templates, multi-terminal launcher, batch image conversion/resizing/background removal, custom Shell/AppleScript actions. |
| **Menuist** *(formerly RightMenu Master)* | Mac App Store (search *Menuist*) | New File templates, Copy Path, folder icon colors, file/folder locking, custom scripts, menu bar quick folder navigation, code preview. |
| **PowerClick** | https://getpowerclick.app | Lightweight New File templates, basic batch rename and format conversion. |
| **iRightMouse** | Mac App Store (search *iRightMouse*) | Developer-focused context menu: quick open in terminals and JetBrains IDEs, Copy Path, hide/lock files, per-extension action filtering. |

## Candidate features for `finder-context-tools`

### High fit (lightweight, daily value)
1. **New File templates** *(from `finder-menu`, `RClick`, `FileMint`)* — Tick **Save as template** in the New File dialog to add one-click empty file entries under **New File ›**, auto-number conflicts like Finder (`notes 2.md`), and manage templates in Settings.
2. **Go to Parent Folder** *(from `finder-menu`)* — Jump up one directory from the folder background even when Finder’s native Back button is disabled (e.g., windows opened via `open .`).
3. **Auto-detected terminals & editors** *(from `finder-menu`, `OpenInTerminal`)* — Automatically detect installed terminals (Ghostty, iTerm2, Warp, WezTerm, kitty, Alacritty, Terminal) and editors/IDEs (VS Code, Cursor, Windsurf, Zed, Xcode, JetBrains, etc.) in Settings and **Open With ›**.
4. **CLI helper + Homebrew distribution** *(from `finder-menu`)* — Simple `brew install` plus an `enable` / `status` CLI subcommand to guide Finder extension activation.

### Optional / later phase
5. **Copy Checksum (SHA-256)** *(from `FileMint`)* — Single-click file checksum copy to clipboard for developers.
6. **Cut & Paste in Finder** *(from `MouseBoost`)* — Explicit Cut / Move Here workflow for users coming from Windows/Linux file managers.
7. **Permanent Delete (skip Trash)** *(from `RClick`)* — Confirmation-gated direct delete (disabled by default in Settings).
8. **Custom Shell / AppleScript actions** *(from `MouseBoost`, `Menuist`)* — Let power users define their own context-menu commands in Settings.
9. **Per-extension visibility rules** *(from `iRightMouse`)* — Show certain actions only for specific file extensions.
