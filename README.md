# Antigravity Essentials

[![AgentRigs Guardrails](https://agentrigs.dev/badge/rig/FuzailFr/antigravity-essentials.svg)](https://agentrigs.dev/r/FuzailFr/antigravity-essentials)

![Antigravity Essentials](assets/social-preview.png)

Universal developer rules, plugin marketplace, and skill bundle for **Antigravity, Claude Code, Codex CLI, Gemini CLI, OpenCode, Cursor, Windsurf, Copilot, ChatGPT, and Gemini Web**. Focuses on token efficiency (Caveman Lite), pragmatic senior engineering, clean comment hygiene, trust-boundary security guardrails, reproducible ML/data pipelines, bespoke UI/UX craft, and natural language editing.

Compatible with free and paid tiers across web browsers, desktop apps, IDEs, and terminal CLIs.

---

## Before vs After

| Without `antigravity-essentials` | With `antigravity-essentials` |
| :--- | :--- |
| Long conversational intros and generic closing fluff burning free-tier quota | Direct root-cause diagnosis and targeted diff in minimal tokens (`Caveman Lite`) |
| Over-engineered abstractions and bloated boilerplate comments (`// loop items`) | Smallest effective fix (`YAGNI`) with comment hygiene and zero dead code |
| Generic security checklists with false alarms | Source-to-sink trust-boundary audit with self-verification (`[HIGH]` vs `[HARDENING]`) |
| Generic AI layouts and random UI styling picks | Tailored design systems, palettes, font pairings, and WCAG AA polish (`ui-ux-pro-max` & `impeccable`) |
| Unchecked destructive bash commands or accidental `.env` / key reads | Built-in `.claude/settings.json` deny/ask rules & `PreToolUse` bash guard (`guard-bash.mjs`) |
| Stiff, translated Indonesian prose (*kalke*) and predictable AI phrasing | Natural, readable Indonesian (`humanizer-indonesia` & `jagoan`) |

---

## Quick Install (Single Prompt)

Paste this instruction into **any AI agent, CLI, or IDE** (Antigravity, Cursor, Claude Code, Cline, Windsurf, etc.):

```text
Set up the developer rules and skills from https://github.com/FuzailFr/antigravity-essentials.git for this current environment:
1. If in Antigravity, Gemini CLI, OpenCode, Claude Code CLI, or Codex CLI: run the 1-line installer (install.ps1 on Windows or install.sh on macOS/Linux) to configure global rules and all 17 skills.
2. If in Cursor, Windsurf, or GitHub Copilot: fetch the matching rule file from 'templates/' (.cursorrules, .windsurfrules, or copilot-instructions.md) and place it in the project.
3. If in a general coding agent or browser chat: load the rules from 'templates/universal-system-prompt.md' into your active system prompt.
Verify that the configuration is active and summarize the loaded skills.
```

---

## Platform Support

| Environment | Supported Tools | Installation Method |
| :--- | :--- | :--- |
| **Agentic IDE** | Antigravity | Run 1-line installer (`install.ps1` / `install.sh`) or quick install prompt |
| **Claude Ecosystem** | Claude Desktop, Claude Code | Add as a custom **Plugin Marketplace** via `.claude-plugin/marketplace.json` |
| **Terminal CLIs** | Gemini CLI, OpenCode, Claude Code, Codex CLI | Run 1-line installer (`install.ps1` / `install.sh`) for global rules & 17 skills |
| **Code Editors** | Cursor, Windsurf, GitHub Copilot | Download project rule file from `templates/` |
| **Web Browsers** | ChatGPT, Claude.ai, Gemini Web (Free/Paid) | Paste Section 1 of `templates/universal-system-prompt.md` (`<1,400 chars`) |

---

## Setup by Platform

### 1. Claude Desktop & Claude Code (Plugin Marketplace)
This repository ships with native `.claude-plugin/marketplace.json` and `.claude-plugin/plugin.json` manifests.

* **Claude Desktop (UI):**
  1. Open **Plugins** -> **Add marketplace**.
  2. Enter `https://github.com/FuzailFr/antigravity-essentials`.
  3. Enable **Sync automatically** and click **Sync**.
  4. Install **Antigravity essentials** from Discover.
* **Claude Code (CLI):**
  ```bash
  /plugin marketplace add FuzailFr/antigravity-essentials
  /plugin install antigravity-essentials@antigravity-essentials
  ```
* **Claude.ai Free (Chat / Projects):** Copy [`templates/CLAUDE.md`](templates/CLAUDE.md) or [`templates/universal-system-prompt.md`](templates/universal-system-prompt.md) into **Project Instructions** or attach it directly to a chat.

### 2. ChatGPT & Gemini Web (Free/Paid)
1. Open [`templates/universal-system-prompt.md`](templates/universal-system-prompt.md).
2. Copy **Section 1 (Universal Single-Paste Prompt — `<1,400 chars`, fits in one paste)**:
   - **ChatGPT (*Settings* > *Personalization* > *Custom Instructions*):** Paste into *"How would you like ChatGPT to respond?"* (no link required).
   - **Gemini Web (*Settings* > *Instructions for Gemini* / *Saved Info*):** Paste into one **`+ Add`** entry (or paste **Section 2** into **Gemini Gems**).

### 3. All AI CLIs & Antigravity (One-Line Installer)
Automatically installs the plugin bundle for **Antigravity**, configures **Gemini CLI** (`~/.gemini/GEMINI.md`), **OpenCode** (`~/.config/opencode/`), **Claude Code CLI** (`~/.claude/`), and **Codex CLI** (`~/.codex/` & `~/.agents/skills/`):
* **Windows (PowerShell):**
  ```powershell
  irm https://raw.githubusercontent.com/FuzailFr/antigravity-essentials/main/install.ps1 | iex
  ```
* **Linux / macOS (Bash):**
  ```bash
  curl -fsSL https://raw.githubusercontent.com/FuzailFr/antigravity-essentials/main/install.sh | bash
  ```

### 4. Project-Level Rule Download (Cursor, Windsurf, GitHub Copilot)
For editors that read rules per project folder:
```bash
# Cursor
curl -fsSL https://raw.githubusercontent.com/FuzailFr/antigravity-essentials/main/templates/.cursorrules -o .cursorrules

# Windsurf
curl -fsSL https://raw.githubusercontent.com/FuzailFr/antigravity-essentials/main/templates/.windsurfrules -o .windsurfrules

# GitHub Copilot
mkdir -p .github && curl -fsSL https://raw.githubusercontent.com/FuzailFr/antigravity-essentials/main/templates/copilot-instructions.md -o .github/copilot-instructions.md
```

---

## Included Skills & Rules

- **jagoan**  
  Full-stack engineering, token compression (Caveman Lite), adaptive reasoning (Simple, Efficiency, Deep), trust-boundary security auditing, reproducible ML/data visualization, and clean Git workflows (Conventional Commits).  
  *Author:* [FuzailFr](https://github.com/FuzailFr)

- **ponytail suite** (`ponytail`, `ponytail-review`, `ponytail-audit`, `ponytail-debt`, `ponytail-gain`, `ponytail-help`)  
  Lazy senior dev mode. Forces the smallest change that fully solves the task: YAGNI, standard library first, zero bloat, and surgical code quality reviews.  
  *Author:* [Dietrich Gebert](https://github.com/DietrichGebert/ponytail)

- **anti-slop suite** (`antislop`, `antislop-code`, `antislop-ui`, `antislop-human`, `antislop-layoutmobile`, `antislop-copywriting`)  
  Rule sets enforcing code comment hygiene (no obvious comment filler), accessible human UI, responsive mobile layouts, and natural copy.  
  *Author:* [Miqdad Badjuber](https://github.com/miqdadbadjuber/anti-slop)

- **impeccable**  
  Design language and UX review standard. Polishes visual hierarchy, typography, design tokens, color contrast, and eliminates generic AI aesthetics.  
  *Author:* [Paul Bakaus](https://github.com/pbakaus/impeccable)

- **ui-ux-pro-max**  
  Searchable design intelligence engine with 80 UI styles, 194 color palettes, 74 font pairings, 141 UX guidelines, 25 chart types, and 23 stack specs via local Python CLI (`scripts/search.py`).  
  *Author:* [NextLevelBuilder](https://github.com/nextlevelbuilder/ui-ux-pro-max-skill)

- **scroll-craft**  
  Builds premium scroll-driven landing pages with layered heroes, dimensional visual planes, restrained motion, and bespoke mobile composition.  
  *Author:* [Nate Herk](https://github.com/nateherkai/scroll-craft)

- **humanizer-indonesia**  
  Indonesian prose and technical writing editor. Removes translation artifacts (*kalke*), robotic AI syntax, and preserves natural author voice.  
  *Author:* [Adhi Pribadi](https://github.com/adhiprib/humanizer-indonesia)

---

## Repository Structure

```text
antigravity-essentials/
├── README.md
├── CHANGELOG.md
├── CLAUDE.md                  # Root safety & engineering directives
├── LICENSE
├── .gitignore
├── .gitattributes
├── .claude/
│   ├── settings.json          # Deny/ask guardrails & PreToolUse hook config
│   └── hooks/
│       └── guard-bash.mjs     # Blocks destructive bash commands (exit 2)
├── assets/
│   └── social-preview.png     # 1280x640 GitHub Social Preview banner
├── install.ps1                # Windows PowerShell installer (custom CLI UI)
├── install.sh                 # macOS / Linux Bash installer (custom CLI UI)
├── plugin.json                # Native Antigravity plugin manifest
├── .claude-plugin/
│   ├── marketplace.json       # Claude Plugin Marketplace manifest
│   └── plugin.json            # Claude Plugin manifest
├── templates/
│   ├── .cursorrules           # For Cursor IDE
│   ├── CLAUDE.md              # For Claude Code CLI / Desktop
│   ├── .windsurfrules         # For Windsurf IDE
│   ├── copilot-instructions.md# For GitHub Copilot
│   └── universal-system-prompt.md # For ChatGPT, Claude.ai, Gemini Web
└── skills/
    ├── antislop/
    ├── antislop-code/
    ├── antislop-copywriting/
    ├── antislop-human/
    ├── antislop-layoutmobile/
    ├── antislop-ui/
    ├── humanizer-indonesia/
    ├── impeccable/
    ├── jagoan/
    ├── ponytail/
    ├── ponytail-audit/
    ├── ponytail-debt/
    ├── ponytail-gain/
    ├── ponytail-help/
    ├── ponytail-review/
    ├── scroll-craft/
    └── ui-ux-pro-max/
```

---

## Updates & Notifications

- **Get Notified:** Click **Watch -> Custom -> Releases** on this GitHub repository to receive notifications whenever a new version is published. See [CHANGELOG.md](CHANGELOG.md) for release notes.
- **Terminal Users:** Re-run the 1-line `install.ps1` or `install.sh` command above to pull the latest changes automatically.
- **Claude Marketplace Users:** Keep **Sync automatically** enabled in your Marketplace settings.

---

## License

Distributed under the [MIT License](LICENSE). Individual skill modules remain under the copyright and license of their respective authors.
