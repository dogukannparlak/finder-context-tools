**English** · [Türkçe](tr/AGENTS.tr.md)

# Finder Context Tools

## Purpose

A macOS utility (`FinderSync` extension + Settings window) for Finder context-menu actions. See [future.md](future.md) for the current feature scope and [docs/similar-apps.md](docs/similar-apps.md) for reference research.

## Repository layout

- English docs live at the repository root (`README.md`, `future.md`, `AGENTS.md`, `CHANGELOG.md`) and under `docs/` (`docs/similar-apps.md`, `docs/references/`).
- Turkish counterparts live under `tr/` (`tr/*.tr.md`) with cross-language links at the top of each document.

## Project phase

- The repository contains design and research documents.
- Add app, `FinderSync` extension, and test targets when implementation is requested.
- Document build, run, and test commands once those targets exist.

## Contributions

- Follow the [proje-baslat skill](../../../.agents/skills/proje-baslat/SKILL.md) for project structure, documentation, versioning, and Git conventions.
- Update the English and Turkish versions of each document in the same change.
- Run the [agents-md-updater skill](../../../.agents/skills/agents-md-updater/SKILL.md) after structural changes (new targets, folders, build/test commands, or repo rules).
- Use English identifiers and Turkish code comments when comments are needed.
- Record user-facing changes under `[Unreleased]` in [CHANGELOG.md](CHANGELOG.md).
- Verify local documentation links. Run the relevant build and tests after code changes.
- Keep secrets and personal data out of Git.

## Git and file changes

- Use Conventional Commits.
- Get explicit permission before pushing or merging.
- Ask Doğukan before deleting or overwriting files.
