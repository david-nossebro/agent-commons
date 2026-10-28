#!/usr/bin/env bash
# agent-commons setup — links shared instructions and skills to each AI agent globally
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SHARED_AGENTS="$REPO_DIR/shared/AGENTS.md"
SHARED_SKILLS="$REPO_DIR/shared/skills"

# ── Colors ────────────────────────────────────────────────────────────────────
BOLD='\033[1m'
DIM='\033[2m'
RST='\033[0m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'

# ── State ─────────────────────────────────────────────────────────────────────
YES=0
SUMMARY=()
MENU_IDS=(1 2 3 4 5 6 7 8 9)
MENU_LABELS=(
  "Claude Code"
  "Kimi Code"
  "OpenCode"
  "Windsurf"
  "Continue.dev"
  "Cline"
  "Cursor"
  "GitHub Copilot CLI"
  "Codex"
)
MENU_DETAILS=(
  "symlink shared/skills → ~/.claude/skills"
  "symlink shared/skills → ~/.kimi/skills"
  "symlink AGENTS.md → ~/.config/opencode/AGENTS.md"
  "symlink AGENTS.md → ~/.codeium/windsurf/memories/"
  "symlink AGENTS.md → ~/.continue/rules/"
  "symlink AGENTS.md → ~/Documents/Cline/Rules/"
  "copy AGENTS.md → ~/.cursor/rules/ (no symlink support)"
  "symlink AGENTS.md + shared/skills → ~/.copilot/"
  "symlink AGENTS.md → ~/.codex/AGENTS.md + shared/skills → ~/.agents/skills"
)
MENU_SELECTED=(0 0 0 0 0 0 0 0 0)
TUI_ACTIVE=0
TUI_LINES=0

# ── Argument Parsing ──────────────────────────────────────────────────────────
while [[ $# -gt 0 ]]; do
  case "$1" in
    --yes|-y)
      YES=1
      shift
      ;;
    --help|-h)
      echo "Usage: ./setup.sh [--yes]"
      echo ""
      echo "Interactive mode: checkbox UI with arrow keys, Space, and Enter"
      echo "  --yes    Non-interactive: configure all agents, skip conflicts"
      exit 0
      ;;
    *)
      echo -e "${RED}Unknown argument: $1${RST}"
      exit 1
      ;;
  esac
done

# ── Guard ─────────────────────────────────────────────────────────────────────
if [ ! -f "$SHARED_AGENTS" ]; then
  echo -e "${RED}Error:${RST} shared/AGENTS.md not found. Run this script from the repo root."
  exit 1
fi

# ── Helpers ───────────────────────────────────────────────────────────────────

# Brief spinner animation — visual feedback for fast operations
spin() {
  local msg="$1"
  local frames=('⠋' '⠙' '⠹' '⠸' '⠼' '⠴' '⠦' '⠧' '⠇' '⠏')
  local i=0 n
  for n in 1 2 3 4 5 6 7; do
    printf "\r  ${CYAN}%s${RST}  %s" "${frames[$((i % 10))]}" "$msg"
    sleep 0.07
    i=$((i + 1))
  done
  printf "\r\033[K"
}

# Prompt user to confirm overwrite. Returns 0=yes, 1=no.
ask_overwrite() {
  local name="$1" reason="$2"
  if [ "$YES" = "1" ]; then
    echo -e "  ${DIM}[skip]${RST}  $name — $reason"
    return 1
  fi
  echo -e "  ${YELLOW}⚠${RST}   $name — $reason"
  printf "       Overwrite? [y/N] "
  read -r reply
  [[ "$reply" =~ ^[Yy]$ ]]
}

# Create symlink SRC → DEST. Idempotent: skips if already correct, prompts on conflict.
link_or_ask() {
  local src="$1" dest="$2" label="${3:-$(basename "$dest")}"
  if [ -L "$dest" ]; then
    if [ "$(readlink "$dest")" = "$src" ]; then
      echo -e "  ${DIM}[skip]${RST}  $label — already linked correctly"
      return
    fi
    ask_overwrite "$label" "symlink points elsewhere" || return
    rm "$dest"
  elif [ -e "$dest" ]; then
    local reason="file already exists"
    if [ -d "$dest" ]; then
      reason="directory already exists"
    fi
    ask_overwrite "$label" "$reason" || return
    if [ -d "$dest" ]; then
      rm -rf "$dest"
    else
      rm -f "$dest"
    fi
  fi
  mkdir -p "$(dirname "$dest")"
  ln -s "$src" "$dest"
  echo -e "  ${GREEN}✓${RST}   $label"
}

# Copy SRC to DEST. Idempotent: skips if identical, prompts if content differs.
copy_or_ask() {
  local src="$1" dest="$2" label="${3:-$(basename "$dest")}"
  mkdir -p "$(dirname "$dest")"
  if [ -f "$dest" ]; then
    local h1 h2
    h1="$(md5 -q "$src" 2>/dev/null || md5sum "$src" | cut -d' ' -f1)"
    h2="$(md5 -q "$dest" 2>/dev/null || md5sum "$dest" | cut -d' ' -f1)"
    if [ "$h1" = "$h2" ]; then
      echo -e "  ${DIM}[skip]${RST}  $label — already up-to-date"
      return
    fi
    ask_overwrite "$label" "file has different content" || return
  fi
  cp "$src" "$dest"
  echo -e "  ${GREEN}✓${RST}   $label"
}

section() {
  echo ""
  echo -e "  ${BOLD}${BLUE}▸ $1${RST}"
}

restore_tui() {
  if [ "${TUI_ACTIVE:-0}" = "1" ]; then
    printf '\033[?25h'
    TUI_ACTIVE=0
  fi
  TUI_LINES=0
}

clear_tui_render() {
  local i
  if [ "${TUI_LINES:-0}" -le 0 ]; then
    return
  fi

  for ((i = 0; i < TUI_LINES; i++)); do
    printf '\r\033[2K'
    if [ "$i" -lt $((TUI_LINES - 1)) ]; then
      printf '\033[1A'
    fi
  done
  printf '\r'
  TUI_LINES=0
}

begin_tui() {
  if [ "$TUI_ACTIVE" = "1" ]; then
    return
  fi
  printf '\033[?25l'
  TUI_ACTIVE=1
}

reset_menu_selection() {
  local i
  for ((i = 0; i < ${#MENU_SELECTED[@]}; i++)); do
    MENU_SELECTED[$i]=0
  done
}

set_all_menu_selection() {
  local value="$1" i
  for ((i = 0; i < ${#MENU_SELECTED[@]}; i++)); do
    MENU_SELECTED[$i]="$value"
  done
}

toggle_all_menu_selection() {
  local i
  for ((i = 0; i < ${#MENU_SELECTED[@]}; i++)); do
    if [ "${MENU_SELECTED[$i]}" = "0" ]; then
      set_all_menu_selection 1
      return
    fi
  done
  set_all_menu_selection 0
}

menu_selected_count() {
  local count=0 i
  for ((i = 0; i < ${#MENU_SELECTED[@]}; i++)); do
    if [ "${MENU_SELECTED[$i]}" = "1" ]; then
      count=$((count + 1))
    fi
  done
  printf '%s' "$count"
}

toggle_menu_item() {
  local index="$1"
  if [ "${MENU_SELECTED[$index]}" = "1" ]; then
    MENU_SELECTED[$index]=0
  else
    MENU_SELECTED[$index]=1
  fi
}

supports_checkbox_tui() {
  [ -t 0 ] && [ -t 1 ] && [ "${TERM:-}" != "dumb" ]
}

render_checkbox_menu() {
  local cursor="$1" status="${2:-}" i prefix checkbox

  clear_tui_render

  echo -e "  ${BOLD}Select agents to configure:${RST}"
  echo ""
  echo -e "  ${DIM}Use ↑/↓ to move, Space to toggle, 1-9 shortcuts, Enter to confirm, a to toggle all, q to quit.${RST}"
  echo ""

  for ((i = 0; i < ${#MENU_IDS[@]}; i++)); do
    if [ "$i" -eq "$cursor" ]; then
      prefix="${CYAN}›${RST}"
    else
      prefix=" "
    fi

    if [ "${MENU_SELECTED[$i]}" = "1" ]; then
      checkbox="${GREEN}[x]${RST}"
    else
      checkbox="[ ]"
    fi

    printf "  %b %b ${DIM}%s.${RST} %-20s  %s\n" \
      "$prefix" \
      "$checkbox" \
      "${MENU_IDS[$i]}" \
      "${MENU_LABELS[$i]}" \
      "${MENU_DETAILS[$i]}"
  done

  echo ""
  if [ -n "$status" ]; then
    echo -e "  ${YELLOW}${status}${RST}"
  else
    echo ""
  fi

  TUI_LINES=$(( ${#MENU_IDS[@]} + 6 ))
}

select_agents_with_tui() {
  local cursor=0 key extra1 extra2 status=""

  reset_menu_selection
  begin_tui

  while true; do
    render_checkbox_menu "$cursor" "$status"
    status=""

    IFS= read -rsn1 key
    if [ "$key" = $'\x1b' ]; then
      extra1=""
      extra2=""
      IFS= read -rsn1 -t 1 extra1 || true
      if [ "$extra1" = "[" ]; then
        IFS= read -rsn1 -t 1 extra2 || true
      fi
      key+="$extra1$extra2"
    fi

    case "$key" in
      $'\x1b[A'|k|K)
        if [ "$cursor" -eq 0 ]; then
          cursor=$((${#MENU_IDS[@]} - 1))
        else
          cursor=$((cursor - 1))
        fi
        ;;
      $'\x1b[B'|j|J)
        cursor=$((cursor + 1))
        if [ "$cursor" -ge "${#MENU_IDS[@]}" ]; then
          cursor=0
        fi
        ;;
      ' ')
        toggle_menu_item "$cursor"
        ;;
      a|A)
        toggle_all_menu_selection
        ;;
      [1-9])
        toggle_menu_item $((key - 1))
        ;;
      ""|$'\n'|$'\r')
        if [ "$(menu_selected_count)" -gt 0 ]; then
          clear_tui_render
          restore_tui
          return 0
        fi
        status="Select at least one agent before continuing."
        ;;
      q|Q|$'\x1b')
        clear_tui_render
        restore_tui
        return 1
        ;;
    esac
  done
}

select_agents_with_prompt() {
  local selection local_sel item i matched

  reset_menu_selection

  echo -e "  ${BOLD}Select agents to configure:${RST}"
  echo ""
  echo -e "  ${DIM}Checkbox UI unavailable in this terminal, using prompt fallback.${RST}"
  echo ""

  for ((i = 0; i < ${#MENU_IDS[@]}; i++)); do
    printf "  [${BOLD}%s${RST}] %-22s  %s\n" \
      "${MENU_IDS[$i]}" \
      "${MENU_LABELS[$i]}" \
      "${MENU_DETAILS[$i]}"
  done

  echo ""
  echo -e "  [${BOLD}a${RST}] All agents   [${BOLD}q${RST}] Quit"
  echo ""
  printf "  Enter choices (e.g. ${BOLD}1 2 3${RST} or ${BOLD}a${RST}): "
  read -r selection

  local_sel="$(printf '%s' "$selection" | tr '[:upper:]' '[:lower:]')"

  case "$local_sel" in
    q|"")
      return 1
      ;;
    a)
      set_all_menu_selection 1
      return 0
      ;;
  esac

  local_sel="${local_sel//,/ }"
  for item in $local_sel; do
    matched=0
    for ((i = 0; i < ${#MENU_IDS[@]}; i++)); do
      if [ "$item" = "${MENU_IDS[$i]}" ]; then
        MENU_SELECTED[$i]=1
        matched=1
        break
      fi
    done
  done

  if [ "$(menu_selected_count)" -eq 0 ]; then
    return 1
  fi

  return 0
}

run_selected_agents() {
  local i
  for ((i = 0; i < ${#MENU_IDS[@]}; i++)); do
    if [ "${MENU_SELECTED[$i]}" = "1" ]; then
      run_agent "${MENU_IDS[$i]}"
    fi
  done
}

trap 'restore_tui' EXIT
trap 'restore_tui; printf "\n"; exit 130' INT TERM

# ── Agent Setup Functions ─────────────────────────────────────────────────────

setup_claude_code() {
  section "Claude Code"
  if [ ! -d "$HOME/.claude" ]; then
    echo -e "  ${DIM}[skip]${RST}  ~/.claude not found — Claude Code not installed"
    SUMMARY+=("  ${DIM}⊝${RST}  Claude Code      — not installed")
    return
  fi
  mkdir -p "$HOME/.claude"
  spin "Linking skills directory"
  if link_or_ask "$SHARED_SKILLS" "$HOME/.claude/skills" "skills"; then
    SUMMARY+=("  ${GREEN}✓${RST}  Claude Code      — skills directory linked")
  else
    SUMMARY+=("  ${DIM}⊝${RST}  Claude Code      — skills directory skipped")
  fi
}

setup_kimi_code() {
  section "Kimi Code"
  if [ ! -d "$HOME/.kimi" ]; then
    echo -e "  ${DIM}[skip]${RST}  ~/.kimi not found — Kimi Code not installed"
    SUMMARY+=("  ${DIM}⊝${RST}  Kimi Code        — not installed")
    return
  fi
  mkdir -p "$HOME/.kimi"
  spin "Linking skills directory"
  if link_or_ask "$SHARED_SKILLS" "$HOME/.kimi/skills" "skills"; then
    SUMMARY+=("  ${GREEN}✓${RST}  Kimi Code        — skills directory linked")
  else
    SUMMARY+=("  ${DIM}⊝${RST}  Kimi Code        — skills directory skipped")
  fi
}

setup_opencode() {
  section "OpenCode"
  mkdir -p "$HOME/.config/opencode"
  spin "Linking AGENTS.md"
  local instructions_status="AGENTS.md skipped"
  if link_or_ask "$SHARED_AGENTS" "$HOME/.config/opencode/AGENTS.md" "AGENTS.md"; then
    instructions_status="AGENTS.md linked"
  fi
  SUMMARY+=("  ${GREEN}✓${RST}  OpenCode         — $instructions_status")
}

setup_windsurf() {
  section "Windsurf"
  if [ ! -d "$HOME/.codeium" ] && [ ! -d "$HOME/.windsurf" ]; then
    echo -e "  ${DIM}[skip]${RST}  ~/.codeium and ~/.windsurf not found — Windsurf not installed"
    SUMMARY+=("  ${DIM}⊝${RST}  Windsurf         — not installed")
    return
  fi
  local dir="$HOME/.codeium/windsurf/memories"
  mkdir -p "$dir"
  spin "Linking global_rules.md"
  local instructions_status="global_rules.md skipped"
  if link_or_ask "$SHARED_AGENTS" "$dir/global_rules.md" "global_rules.md"; then
    instructions_status="global_rules.md linked"
  fi
  SUMMARY+=("  ${GREEN}✓${RST}  Windsurf         — $instructions_status")
}

setup_continue() {
  section "Continue.dev"
  mkdir -p "$HOME/.continue/rules"
  spin "Linking agent-commons.md"
  local instructions_status="agent-commons.md skipped"
  if link_or_ask "$SHARED_AGENTS" "$HOME/.continue/rules/agent-commons.md" "agent-commons.md"; then
    instructions_status="agent-commons.md linked"
  fi
  SUMMARY+=("  ${GREEN}✓${RST}  Continue.dev     — $instructions_status")
}

setup_cline() {
  section "Cline"
  local rules_dir="$HOME/Documents/Cline/Rules"
  mkdir -p "$rules_dir"
  spin "Linking agent-commons.md"
  local instructions_status="agent-commons.md skipped"
  if link_or_ask "$SHARED_AGENTS" "$rules_dir/agent-commons.md" "agent-commons.md"; then
    instructions_status="agent-commons.md linked"
  fi
  SUMMARY+=("  ${GREEN}✓${RST}  Cline            — $instructions_status")
}

setup_cursor() {
  section "Cursor"
  echo -e "  ${DIM}ℹ${RST}   Cursor doesn't support symlinks — copying instead"
  mkdir -p "$HOME/.cursor/rules"
  spin "Copying agent-commons.mdc"
  local instructions_status="agent-commons.mdc skipped"
  if copy_or_ask "$SHARED_AGENTS" "$HOME/.cursor/rules/agent-commons.mdc" "agent-commons.mdc"; then
    instructions_status="agent-commons.mdc copied"
  fi
  SUMMARY+=("  ${GREEN}✓${RST}  Cursor           — $instructions_status")
  SUMMARY+=("      ${DIM}Re-run setup.sh after updating shared/AGENTS.md${RST}")
}

setup_copilot_cli() {
  section "GitHub Copilot CLI"
  local copilot_dir="${COPILOT_HOME:-$HOME/.copilot}"
  mkdir -p "$copilot_dir"
  spin "Linking copilot-instructions.md"
  local instructions_status="copilot-instructions.md skipped"
  if link_or_ask "$SHARED_AGENTS" "$copilot_dir/copilot-instructions.md" "copilot-instructions.md"; then
    instructions_status="copilot-instructions.md linked"
  fi
  spin "Linking skills directory"
  local skills_status="skills directory skipped"
  if link_or_ask "$SHARED_SKILLS" "$copilot_dir/skills" "skills"; then
    skills_status="skills directory linked"
  fi
  SUMMARY+=("  ${GREEN}✓${RST}  GitHub Copilot   — $instructions_status, $skills_status")
}

setup_codex() {
  section "Codex"
  local codex_dir="${CODEX_HOME:-$HOME/.codex}"
  local agents_dir="$HOME/.agents"

  mkdir -p "$codex_dir" "$agents_dir"

  if [ -e "$codex_dir/AGENTS.override.md" ]; then
    echo -e "  ${YELLOW}⚠${RST}   AGENTS.override.md exists — Codex will prefer it over AGENTS.md"
  fi

  spin "Linking AGENTS.md"
  local instructions_status="AGENTS.md skipped"
  if link_or_ask "$SHARED_AGENTS" "$codex_dir/AGENTS.md" "AGENTS.md"; then
    instructions_status="AGENTS.md linked"
  fi

  spin "Linking skills directory"
  local skills_status="skills directory skipped"
  if link_or_ask "$SHARED_SKILLS" "$agents_dir/skills" "skills"; then
    skills_status="skills directory linked"
  fi

  SUMMARY+=("  ${GREEN}✓${RST}  Codex           — $instructions_status, $skills_status")
}

run_agent() {
  case "$1" in
    1) setup_claude_code ;;
    2) setup_kimi_code ;;
    3) setup_opencode ;;
    4) setup_windsurf ;;
    5) setup_continue ;;
    6) setup_cline ;;
    7) setup_cursor ;;
    8) setup_copilot_cli ;;
    9) setup_codex ;;
  esac
}

# ── Banner ────────────────────────────────────────────────────────────────────

echo ""
echo -e "${BOLD}${BLUE}  ╔═══════════════════════════════════════════════╗"
echo -e "  ║        🤖   agent-commons  setup            ║"
echo -e "  ╚═══════════════════════════════════════════════╝${RST}"
echo ""
echo -e "  ${DIM}Shared AI agent instructions & skills installer"
echo -e "  Repo: $REPO_DIR${RST}"
echo ""

# ── Selection ─────────────────────────────────────────────────────────────────

if [ "$YES" = "1" ]; then
  echo -e "  ${DIM}Non-interactive mode (--yes) — configuring all agents${RST}"
  for n in 1 2 3 4 5 6 7 8 9; do run_agent "$n"; done
else
  if supports_checkbox_tui; then
    if ! select_agents_with_tui; then
      echo ""
      echo -e "  ${DIM}Cancelled.${RST}"
      echo ""
      exit 0
    fi
  else
    if ! select_agents_with_prompt; then
      echo ""
      echo -e "  ${DIM}Cancelled.${RST}"
      echo ""
      exit 0
    fi
  fi

  run_selected_agents
fi

# ── Summary ───────────────────────────────────────────────────────────────────

echo ""
echo -e "  ${DIM}────────────────────────────────────────────────${RST}"
echo ""

if [ "${#SUMMARY[@]}" -eq 0 ]; then
  echo -e "  ${YELLOW}⚠${RST}  No agents were configured."
else
  for line in "${SUMMARY[@]}"; do
    echo -e "$line"
  done
  echo ""
  echo -e "  ${BOLD}${GREEN}✓ Setup complete!${RST}"
fi

echo ""
echo -e "  ${DIM}💡 To apply instructions globally in Claude Code, add to ~/.claude/CLAUDE.md:"
echo -e "     @import $REPO_DIR/AGENTS.md${RST}"
echo ""
