**English** · [Türkçe](tr/AGENTS.tr.md)

# Finder Context Tools

## Purpose

A macOS utility (`FinderSync` extension + Settings window) for Finder context-menu actions. See [future.md](future.md) for the current feature scope and [docs/similar-apps.md](docs/similar-apps.md) for reference research.

## Repository layout

- English docs live at the repository root (`README.md`, `future.md`, `AGENTS.md`, `CHANGELOG.md`) and under `docs/` (`docs/similar-apps.md`, `docs/references/`).
- Turkish counterparts live under `tr/` (`tr/*.tr.md`) with cross-language links at the top of each document.

## Environment and commands

- Regenerate `src/App/AppIcon.icns` after editing `docs/logo.svg` with `brew install librsvg` and `scripts/icon.sh`.
- `scripts/build.sh preview` isolates the bundle identity and App Group. Keep the installed release intact during previews. Blank Office documents live under `src/App/Blanks`.
- macOS 15+, Swift 6, XcodeGen. Sources live in `src/App`, `src/Extension`, `src/Shared` and `tests`.
- Keep shared app and Finder strings in sync in `src/Localization/{en,tr}.lproj/Localizable.strings`. Permission strings live under `src/App`.
- Run `scripts/build.sh build`, `scripts/build.sh test` and `swiftlint lint --strict`. Use `scripts/build.sh run` for first installation and launch.
- Follow macos-uygulamasi and write-swift. Edit `project.yml` for generated project and plist changes. Read the version from `VERSION`.
- Test deletion and moves only on disposable test fixtures. Identify pending live Finder checks in the roadmap.

## Contributions

- Follow the [proje-baslat skill](../../../.agents/skills/proje-baslat/SKILL.md) for project structure, documentation, versioning, and Git conventions.
- Update the English and Turkish versions of each document in the same change.
- Run the [agents-md skill](../../../.agents/skills/agents-md/SKILL.md) after structural changes (new targets, folders, build/test commands, or repo rules).
- Use English identifiers and Turkish code comments when comments are needed.
- Record user-facing changes under `[Unreleased]` in [CHANGELOG.md](CHANGELOG.md).
- Verify local documentation links. Run the relevant build and tests after code changes.
- Keep secrets and personal data out of Git.

## Git and file changes

- Use Conventional Commits.
- Get explicit permission before pushing or merging.
- Ask Doğukan before deleting or overwriting files.
