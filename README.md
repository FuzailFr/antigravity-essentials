# Antigravity Essentials

Universal developer rules, plugin marketplace, and skill bundle for **Antigravity, Claude Desktop, Claude Code, Cursor, Windsurf, Copilot, ChatGPT, and Gemini**. Focuses on token efficiency (Caveman Lite), pragmatic senior engineering, clean comment hygiene, reproducible ML/data pipelines, git discipline, bespoke UI/UX craft, and natural language editing.

Compatible with free and paid tiers across web browsers, desktop apps, IDEs, and terminal CLIs.

---

## Quick Install (Single Prompt)

Paste this instruction into **any AI agent, CLI, or IDE** (Antigravity, Cursor, Claude Code, Cline, Windsurf, etc.):

```text
Set up the developer rules and skills from https://github.com/FuzailFr/antigravity-essentials.git for this current environment:
1. If in Antigravity: clone this repository to the global plugins directory (~/.gemini/config/plugins/antigravity-essentials).
2. If in Cursor, Claude Code, Windsurf, or Copilot: fetch the matching rule file from the 'templates/' directory (.cursorrules, CLAUDE.md, .windsurfrules, or copilot-instructions.md) and place it at the project root.
3. If in a general coding agent or workspace: load the instructions from 'templates/universal-system-prompt.md' into your active system prompt.
Verify that the configuration is active and summarize the loaded skills.
```

---

## Platform Support

| Environment | Supported Tools | Installation Method |
| :--- | :--- | :--- |
| **Agentic IDE** | Antigravity | Run quick install prompt or `git clone` to plugins directory |
| **Claude Ecosystem** | Claude Desktop, Claude Code | Add as a custom **Plugin Marketplace** via `.claude-plugin/marketplace.json` |
| **Code Editors** | Cursor, Windsurf, Copilot | Copy corresponding file from `templates/` to project root |
| **Terminal CLI** | Claude Code, Aider, Gemini CLI | Use `templates/CLAUDE.md` or set as system prompt |
| **Web Browsers** | ChatGPT, Claude.ai, Gemini (Free/Paid) | Paste `templates/universal-system-prompt.md` into Custom Instructions |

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
2. Copy the prompt block.
3. Paste into your platform's custom instruction field:
   - **ChatGPT:** *Settings* > *Personalization* > *Custom Instructions* ("How would you like ChatGPT to respond?"). No link required.
   - **Gemini:** *Gemini Gems* > *Instructions*.

### 3. Google Antigravity (Terminal)
* Linux / macOS:
  ```bash
  git clone https://github.com/FuzailFr/antigravity-essentials.git "$HOME/.gemini/config/plugins/antigravity-essentials"
  ```
* Windows (PowerShell):
  ```powershell
  git clone https://github.com/FuzailFr/antigravity-essentials.git "$env:USERPROFILE\.gemini\config\plugins\antigravity-essentials"
  ```

### 4. Direct Rule Download (Cursor, Claude Code, Windsurf)
```bash
# Cursor
curl -fsSL https://raw.githubusercontent.com/FuzailFr/antigravity-essentials/main/templates/.cursorrules -o .cursorrules

# Claude Code
curl -fsSL https://raw.githubusercontent.com/FuzailFr/antigravity-essentials/main/templates/CLAUDE.md -o CLAUDE.md

# Windsurf
curl -fsSL https://raw.githubusercontent.com/FuzailFr/antigravity-essentials/main/templates/.windsurfrules -o .windsurfrules
```

---

## Included Skills & Rules

- **jagoan**  
  Full-stack engineering, token compression (Caveman Lite), adaptive reasoning (Simple, Efficiency, Deep), and zero-tool assumption for constrained web environments.  
  *Author:* [FuzailFr](https://github.com/FuzailFr)

- **ponytail suite** (`ponytail`, `ponytail-review`, `ponytail-audit`, `ponytail-debt`, `ponytail-gain`, `ponytail-help`)  
  Lazy senior dev mode. Forces the smallest change that fully solves the task: YAGNI, standard library first, zero bloat, and surgical code quality reviews.  
  *Author:* [Dietrich Gebert](https://github.com/DietrichGebert/ponytail)

- **anti-slop suite** (`antislop`, `antislop-code`, `antislop-ui`, `antislop-human`, `antislop-layoutmobile`, `antislop-copywriting`)  
  Rule sets enforcing code comment hygiene (no obvious comment filler), accessible human UI, responsive mobile layouts, and natural copy.  
  *Author:* [Miqdad Badjuber](https://github.com/miqdadbadjuber/anti-slop)

- **data-craft**  
  Reproducible Python ML pipelines, strict train/test leakage prevention, statistical significance testing, and publication-ready `matplotlib`/`seaborn` charts.  
  *Author:* [FuzailFr](https://github.com/FuzailFr)

- **git-hygiene**  
  Safe pre-commit inspection, Conventional Commits formatting without emoji slop, atomic commits, and diff-grounded PR summaries.  
  *Author:* [FuzailFr](https://github.com/FuzailFr)

- **impeccable**  
  Design language and UX review standard. Polishes visual hierarchy, typography, design tokens, color contrast, and eliminates generic AI aesthetics.  
  *Author:* [Paul Bakaus](https://github.com/pbakaus/impeccable)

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
├── LICENSE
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
    ├── data-craft/
    ├── git-hygiene/
    ├── humanizer-indonesia/
    ├── impeccable/
    ├── jagoan/
    ├── ponytail/
    ├── ponytail-audit/
    ├── ponytail-debt/
    ├── ponytail-gain/
    ├── ponytail-help/
    ├── ponytail-review/
    └── scroll-craft/
```

---

## License

Distributed under the [MIT License](LICENSE). Individual skill modules remain under the copyright and license of their respective authors.
