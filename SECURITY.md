# Security Policy

## Scope
This policy covers the executable and configuration components of **Antigravity Essentials**, including:
- Terminal installers (`install.ps1`, `install.sh`)
- Claude Code guardrails (`.claude/settings.json`, `.claude/hooks/guard-bash.mjs`)
- Bundled utility scripts (such as `skills/ui-ux-pro-max/scripts/` and `skills/antislop-human/`)

## Reporting a Vulnerability
Please **do not** open a public GitHub Issue for security vulnerabilities (such as command-injection risks in installers, guardrail bypasses, or unsafe script execution).

Instead, report privately via **GitHub Security Advisories**:
1. Go to the **Security** tab of `FuzailFr/antigravity-essentials`.
2. Click **Report a vulnerability** (or open `https://github.com/FuzailFr/antigravity-essentials/security/advisories/new`).
3. Include a clear reproduction steps or proof-of-concept and suggested fix if available.

We aim to acknowledge reports within 72 hours and ship a verified fix promptly.
