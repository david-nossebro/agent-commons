# agent-commons

Shared AI agent instructions and skills for Claude Code, Kimi Code, OpenCode,
Windsurf, Continue.dev, Cline, Cursor, GitHub Copilot CLI, and Codex —
configured globally on this machine via symlinks from a single source of truth.

## Quick Start

```bash
git clone git@github.com:david-nossebro/agent-commons.git ~/dev/agent-commons
cd ~/dev/agent-commons
./setup.sh
```

## What Gets Configured

| Agent | What gets linked | Global location |
|-------|-----------------|-----------------|
| Claude Code | `shared/skills/` directory | `~/.claude/skills` |
| Kimi Code | `shared/skills/` directory | `~/.kimi/skills` |
| OpenCode | Instructions | `~/.config/opencode/AGENTS.md` |
| Windsurf | Instructions | `~/.codeium/windsurf/memories/global_rules.md` |
| Continue.dev | Instructions | `~/.continue/rules/agent-commons.md` |
| Cline | Instructions | `~/Documents/Cline/Rules/agent-commons.md` |
| Cursor | Instructions (copy) | `~/.cursor/rules/agent-commons.mdc` |
| GitHub Copilot CLI | Instructions + `shared/skills/` directory | `~/.copilot/copilot-instructions.md`, `~/.copilot/skills` |
| Codex | Instructions + `shared/skills/` directory | `~/.codex/AGENTS.md`, `~/.agents/skills` |

`shared/skills/` is symlinked directly into Claude Code, Kimi Code, GitHub
Copilot CLI, and Codex, so any added or updated skill appears immediately for
all four tools. The other agents receive `shared/AGENTS.md` as a flat markdown
file via symlink (or copy for Cursor).

## Setup Script

```bash
# Interactive: use the checkbox UI to choose which agents to configure
./setup.sh

# Non-interactive: configure all agents, skip any conflicts
./setup.sh --yes
```

The script is idempotent — safe to run multiple times. It will skip anything
already configured correctly and prompt before overwriting anything else.

Interactive mode uses a lightweight terminal UI: move with the arrow keys, press
Space to toggle a checkbox, Enter to confirm, `a` to toggle all, and `q` to quit.

## Adding a New Skill

Use the globally available `create-common-skill` skill to create or update
reusable shared skills for this repo. It always targets this checkout's
`shared/skills/` directory, even when the skill is invoked from another working
directory on the same machine.

The authoring rubric, split-vs-merge rules, and standard `SKILL.md` template
live in
`shared/skills/create-common-skill/references/skill-authoring-guide.md`.

If Claude Code, Kimi Code, GitHub Copilot CLI, or Codex is already configured,
the new skill appears automatically because their `skills` directories point at
`shared/skills/`. Re-run `./setup.sh` only if you need to repair or recreate
those symlinks.

## Updating Instructions

Edit `shared/AGENTS.md`. Changes apply immediately for all symlinked agents.
For Cursor, re-run `./setup.sh` to refresh the copied file. If
`~/.codex/AGENTS.override.md` exists, Codex will prefer that override over the
linked `~/.codex/AGENTS.md`.

## Using in Claude Code Globally

To apply these instructions in Claude Code across all your projects, add to
`~/.claude/CLAUDE.md`:

```
@import /path/to/agent-commons/AGENTS.md
```
