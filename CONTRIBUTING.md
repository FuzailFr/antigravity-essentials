# Contributing to Antigravity Essentials

Contributions are welcome—whether fixing a bug in the installers, tightening guardrail patterns, or improving a skill.

## Guidelines
1. **Keep context lean:** Skill `description` fields in `SKILL.md` frontmatter must stay concise (under ~230 characters) so per-turn token overhead stays low.
2. **Avoid bloat:** Follow YAGNI and avoid adding redundant dependencies or generic AI-slop prose.
3. **Preserve upstream credit:** If updating or adding a third-party skill, keep its original `LICENSE` and author attribution in `README.md`.
4. **Verify before opening a PR:**
   - Validate any modified JSON manifests (`plugin.json`, `.claude-plugin/*.json`, `.claude/settings.json`).
   - Test `install.ps1` / `install.sh` or `guard-bash.mjs` if you modified installer or hook logic.
   - Keep `install.sh` with LF line endings and `install.ps1` in ASCII without UTF-8 BOM.

## Pull Request Process
1. Fork the repository and create a focused branch (`fix/...`, `feat/...`, or `docs/...`).
2. Use clear, imperative commit messages following Conventional Commits.
3. Open a Pull Request describing what changed and why.
