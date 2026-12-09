#!/usr/bin/env bash
set -euo pipefail

RESET="\033[0m"
BOLD="\033[1m"
DIM="\033[2m"
CYAN="\033[36m"
SKY="\033[96m"
GREEN="\033[32m"
WHITE="\033[97m"
RED="\033[31m"

REPO_URL="https://github.com/FuzailFr/antigravity-essentials.git"
TARGET_DIR="${AGY_INSTALL_DIR:-$HOME/.gemini/config/plugins/antigravity-essentials}"
DISPLAY_PATH="${TARGET_DIR/#$HOME/~}"

if ! command -v git >/dev/null 2>&1; then
  printf " %b✗%b Git not found. Install Git first: https://git-scm.com\n" "$RED" "$RESET"
  exit 1
fi

printf "\n"
printf "  %b%bANTIGRAVITY ESSENTIALS%b  %bv1.2.0%b\n" "$BOLD" "$CYAN" "$RESET" "$DIM" "$RESET"
printf "  %bDeveloper powerpack by github.com/FuzailFr%b\n" "$DIM" "$RESET"
printf "\n"
printf " %b┌%b  %b%bSetup%b\n" "$DIM" "$RESET" "$BOLD" "$WHITE" "$RESET"

mkdir -p "$(dirname "$TARGET_DIR")"

if [ -d "$TARGET_DIR/.git" ]; then
  git -C "$TARGET_DIR" pull --ff-only --quiet
  printf " %b│%b  %b✓%b Updated repository at %b%s%b\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$CYAN" "$DISPLAY_PATH" "$RESET"
elif [ -d "$TARGET_DIR" ]; then
  rm -rf "$TARGET_DIR"
  git clone --quiet "$REPO_URL" "$TARGET_DIR"
  printf " %b│%b  %b✓%b Cloned repository to %b%s%b\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$CYAN" "$DISPLAY_PATH" "$RESET"
else
  git clone --quiet "$REPO_URL" "$TARGET_DIR"
  printf " %b│%b  %b✓%b Cloned repository to %b%s%b\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$CYAN" "$DISPLAY_PATH" "$RESET"
fi

if [ ! -f "$TARGET_DIR/plugin.json" ] || [ ! -d "$TARGET_DIR/skills" ] || [ ! -d "$TARGET_DIR/templates" ]; then
  printf " %b│%b  %b✗%b Manifest verification failed.\n" "$DIM" "$RESET" "$RED" "$RESET"
  exit 1
fi

SKILL_COUNT=$(find "$TARGET_DIR/skills" -mindepth 1 -maxdepth 1 -type d | wc -l | tr -d ' ')
TEMPLATE_COUNT=$(find "$TARGET_DIR/templates" -mindepth 1 -maxdepth 1 -type f | wc -l | tr -d ' ')

GEMINI_DIR="${GEMINI_CONFIG_DIR:-$HOME/.gemini}"
GEMINI_MD="$GEMINI_DIR/GEMINI.md"
mkdir -p "$GEMINI_DIR"
{
  cat "$TARGET_DIR/templates/CLAUDE.md"
  printf "\n\n## Modular Skills (On-Demand)\nFor specialized tasks, read \`%s/skills/<skill-name>/SKILL.md\` (e.g. \`jagoan\`, \`ui-ux-pro-max\`, \`ponytail\`, \`impeccable\`, \`scroll-craft\`, \`humanizer-indonesia\`).\n" "$DISPLAY_PATH"
} > "$GEMINI_MD"
GEMINI_DISPLAY="${GEMINI_MD/#$HOME/~}"

OPENCODE_DIR="${OPENCODE_CONFIG_DIR:-$HOME/.config/opencode}"
OPENCODE_SKILLS="$OPENCODE_DIR/skills"
mkdir -p "$OPENCODE_SKILLS"
cp "$TARGET_DIR/templates/CLAUDE.md" "$OPENCODE_DIR/AGENTS.md"
cp -r "$TARGET_DIR/skills/." "$OPENCODE_SKILLS/"
OPENCODE_DISPLAY="${OPENCODE_DIR/#$HOME/~}"

CLAUDE_DIR="${CLAUDE_CONFIG_DIR:-$HOME/.claude}"
CLAUDE_SKILLS="$CLAUDE_DIR/skills"
mkdir -p "$CLAUDE_SKILLS"
cp "$TARGET_DIR/templates/CLAUDE.md" "$CLAUDE_DIR/CLAUDE.md"
cp -r "$TARGET_DIR/skills/." "$CLAUDE_SKILLS/"
CLAUDE_DISPLAY="${CLAUDE_DIR/#$HOME/~}"

CODEX_DIR="${CODEX_CONFIG_DIR:-$HOME/.codex}"
AGENTS_SKILLS="${AGENTS_SKILLS_DIR:-$HOME/.agents/skills}"
mkdir -p "$CODEX_DIR" "$AGENTS_SKILLS"
cp "$TARGET_DIR/templates/CLAUDE.md" "$CODEX_DIR/AGENTS.md"
cp -r "$TARGET_DIR/skills/." "$AGENTS_SKILLS/"
CODEX_DISPLAY="${CODEX_DIR/#$HOME/~}"

printf " %b│%b  %b✓%b Verified %b%s%b skill modules & %b%s%b multi-platform templates\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$WHITE" "$SKILL_COUNT" "$RESET" "$WHITE" "$TEMPLATE_COUNT" "$RESET"
printf " %b│%b  %b✓%b Configured Gemini CLI  at %b%s%b\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$CYAN" "$GEMINI_DISPLAY" "$RESET"
printf " %b│%b  %b✓%b Configured OpenCode    at %b%s%b\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$CYAN" "$OPENCODE_DISPLAY" "$RESET"
printf " %b│%b  %b✓%b Configured Claude Code at %b%s%b\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$CYAN" "$CLAUDE_DISPLAY" "$RESET"
printf " %b│%b  %b✓%b Configured Codex CLI   at %b%s%b\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$CYAN" "$CODEX_DISPLAY" "$RESET"
printf " %b│%b\n" "$DIM" "$RESET"
printf " %b├%b  %b%bLoaded Modules%b\n" "$DIM" "$RESET" "$BOLD" "$WHITE" "$RESET"
printf " %b│%b  %b•%b %bjagoan v2.1%b    %b—  Full-stack, security audit, ML & git%b\n" "$DIM" "$RESET" "$SKY" "$RESET" "$WHITE" "$RESET" "$DIM" "$RESET"
printf " %b│%b  %b•%b %bponytail%b       %b—  YAGNI & pragmatic review%b\n" "$DIM" "$RESET" "$SKY" "$RESET" "$WHITE" "$RESET" "$DIM" "$RESET"
printf " %b│%b  %b•%b %banti-slop%b      %b—  Code & UI hygiene%b\n" "$DIM" "$RESET" "$SKY" "$RESET" "$WHITE" "$RESET" "$DIM" "$RESET"
printf " %b│%b  %b•%b %bimpeccable%b     %b—  UI/UX & accessibility polish%b\n" "$DIM" "$RESET" "$SKY" "$RESET" "$WHITE" "$RESET" "$DIM" "$RESET"
printf " %b│%b  %b•%b %bui-ux-pro-max%b  %b—  Searchable design system generator%b\n" "$DIM" "$RESET" "$SKY" "$RESET" "$WHITE" "$RESET" "$DIM" "$RESET"
printf " %b│%b  %b•%b %bscroll-craft%b   %b—  Scroll-driven landing pages%b\n" "$DIM" "$RESET" "$SKY" "$RESET" "$WHITE" "$RESET" "$DIM" "$RESET"
printf " %b│%b  %b•%b %bhumanizer-id%b   %b—  Natural Indonesian prose%b\n" "$DIM" "$RESET" "$SKY" "$RESET" "$WHITE" "$RESET" "$DIM" "$RESET"
printf " %b│%b\n" "$DIM" "$RESET"
printf " %b└%b  %bReady.%b Open a new Antigravity session to apply.  %bgithub.com/FuzailFr%b\n" "$DIM" "$RESET" "$GREEN" "$RESET" "$DIM" "$RESET"
printf "\n"
