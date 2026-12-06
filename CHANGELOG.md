# Changelog

All notable changes to **Antigravity Essentials** are documented in this file.

## [1.2.1] - 2026-12-07

### Added
- Built-in Claude Code safety guardrails in `.claude/settings.json` (denies reading/editing `.env*`, `*.pem`, `*.key`, `~/.ssh`, `~/.aws`, `~/.npmrc`, `~/.netrc`, and blocks 22 destructive command patterns).
- `PreToolUse` bash screening hook (`.claude/hooks/guard-bash.mjs`) exiting `2` on dangerous commands.
- Concise root `CLAUDE.md` with explicit deletion, secrets, git, and production directives.

### Changed
- Updated `README.md` with AgentRigs Guardrails badge, safety row in *Before vs After*, and updated repository tree.

## [1.2.0] - 2026-12-02

### Added
- Bundled `ui-ux-pro-max` skill by NextLevelBuilder (80 UI styles, 194 palettes, 74 font pairings, 141 UX guidelines, and local Python design-system generator).
- Unified single-paste (`<1,500 chars`) English & Indonesian system prompts in `templates/universal-system-prompt.md` for ChatGPT Free and Gemini Web (*Instructions for Gemini*).
- Added `.gitignore` to exclude Python `__pycache__/`, OS thumbnails, and cache artifacts.

### Changed
- Refreshed `assets/social-preview.png` (`1280x640`), `install.ps1`, and `install.sh` to `v1.2.0` (`17` skill modules) with an Obsidian/Cyan/Emerald palette (purple-free).
- Replaced `fuzailfr16@gmail.com` with GitHub noreply email in `.claude-plugin/` manifests.
- Updated `README.md`, `plugin.json`, and Claude manifests to `1.2.0`.

## [1.1.0] - 2026-11-30

### Added
- Cross-platform 1-line terminal installers (`install.ps1` for Windows PowerShell and `install.sh` for macOS/Linux Bash) with Style 1 CLI rail UI and automatic `git pull` updates.
- `.gitattributes` enforcing LF line endings on shell scripts (`*.sh`).
- Trust-boundary, source-first security audit methodology with self-challenge anti-false-positive gate in `skills/jagoan/references/security.md` (`jagoan v2.1`).
- Reproducible ML/visualization standards (`skills/jagoan/references/data-science-ml.md`) and clean Git / Conventional Commits workflows (`skills/jagoan/references/git-workflow.md`) merged into `jagoan`.

### Changed
- Updated `jagoan` (`SKILL.md` v2.1) with unified Full-Stack, Data/ML, Git, and Security Audit workflows plus explicit author attribution (`FuzailFr`).
- Updated `.claude-plugin/marketplace.json` (fixed `$schema` key, bumped to `1.1.0`) and `.claude-plugin/plugin.json` (`1.1.0`).
- Expanded `README.md` with Claude Plugin Marketplace, ChatGPT Web Free Custom Instructions, and 1-line terminal installer guides.

## [1.0.0] - 2026-11-28

### Added
- Native Anthropic Claude Code Marketplace and plugin manifests (`.claude-plugin/marketplace.json`, `.claude-plugin/plugin.json`).
- Curated multi-platform rule templates (`templates/.cursorrules`, `CLAUDE.md`, `.windsurfrules`, `copilot-instructions.md`, `universal-system-prompt.md`).
- Bundled core skills: `jagoan`, `ponytail` suite, `anti-slop` suite, `impeccable`, `scroll-craft`, and `humanizer-indonesia`.
