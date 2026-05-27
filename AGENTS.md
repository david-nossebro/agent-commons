# agent-commons

This repo manages shared AI agent instructions and skills distributed globally
to multiple AI coding agents (Claude Code, Kimi Code, OpenCode, Windsurf,
Continue.dev, Cline, Cursor, GitHub Copilot CLI).

## Repository Structure

```text
agent-commons/
├── AGENTS.md                    ← this file: context for working inside this repo
├── CLAUDE.md -> AGENTS.md       ← symlink so Claude Code picks up repo context
├── setup.sh                     ← interactive installer
├── README.md
└── shared/
    ├── AGENTS.md                ← generic instructions distributed to all agents
    └── skills/                  ← Claude Code + Kimi Code + Copilot CLI skills
        └── <skill-name>/
            └── SKILL.md
```

## Two AGENTS.md Files

| File | Purpose |
|------|---------|
| `AGENTS.md` (this file, root) | Context for agents working **inside this repo** |
| `shared/AGENTS.md` | Generic instructions symlinked globally to every AI agent |

## Adding a New Skill

Use the `create-common-skill` skill when you want an agent to author or
update a reusable shared skill.

The shared authoring rubric and standard `SKILL.md` shape live in
`shared/skills/create-common-skill/references/skill-authoring-guide.md`.

## Updating Shared Instructions

Edit `shared/AGENTS.md`. Changes are reflected immediately for symlinked agents
(Claude Code, OpenCode, Windsurf, Continue.dev, Cline, GitHub Copilot CLI).

For Cursor (file copy, no symlink support), re-run `./setup.sh` after changes.

## setup.sh

Interactive, idempotent installer. Safe to run multiple times:
- Interactive mode uses a checkbox-style terminal UI for agent selection
- Detects existing correct symlinks and skips them without prompting
- Prompts before overwriting any existing file or wrong symlink
- `./setup.sh --yes` — non-interactive: configure all agents, skip conflicts
