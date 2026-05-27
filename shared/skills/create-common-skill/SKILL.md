---
name: create-common-skill
description: >
  Create or update reusable shared skills in this agent-commons checkout. Use
  when the user wants a new shared skill, wants to improve an existing one, or
  wants SKILL.md-based instructions added under shared/skills.
---

# Create Common Skill

Use this skill when the task is to create or revise a reusable skill in this
repo's `shared/skills/` library.

## Goal

Create skills that are:

- easy to trigger from the description alone
- scoped to one workflow and one success mode
- short enough to keep context cost low
- explicit about boundaries and companion skills
- backed by references or scripts only when they add real value

## Use this / do not use this

Use this skill when the task is to:

- create a new shared skill under `shared/skills/`
- improve or tighten an existing shared skill
- extract a repeated workflow into a reusable skill
- standardize how the skill library is authored

Do not use this skill when the task is to:

- create or revise repo-wide agent instructions such as `AGENTS.md`
- write one-off instructions for a single repository outside this library
- add mirrored copies of a skill in multiple locations unless the user asks

Use `agents-md` for repo-level AGENTS.md work.

## Canonical target

This repo is the source of truth for globally shared skills on this machine, so
the canonical target is:

- `/Users/david/dev/agent-commons/shared/skills/<skill-name>/`

Always write the skill here even if the current working directory is another
repository.

If `/Users/david/dev/agent-commons` does not exist, or the user says the repo
lives somewhere else now, stop and ask for the correct path before editing.

## Source of truth

Before editing, use:

1. the existing skill files in `shared/skills/`
2. `references/skill-authoring-guide.md` in this skill
3. `/Users/david/dev/agent-commons/README.md`
4. `/Users/david/dev/agent-commons/AGENTS.md` and `shared/AGENTS.md` when repo
   context matters

## Workflow

### 1. Capture the request

If the conversation already contains enough detail, use it. Otherwise clarify
only the missing pieces:

1. skill name
2. what the skill should help the agent do
3. when it should trigger
4. expected outputs or workflow
5. whether it needs bundled references, scripts, or assets
6. whether related repo docs should be updated

### 2. Check overlap before writing

Before creating or expanding a skill:

1. inspect nearby skills with similar triggers
2. decide whether the skill should stay separate, be tightened, or be merged
3. prefer preserving specialist skills unless there is a clear duplicate
4. add explicit handoff language when neighboring skills are likely to overlap

Use `references/skill-authoring-guide.md` for the rubric, merge rules, and
standard template.

### 3. Design the smallest useful layout

Default to the smallest useful structure:

```text
shared/skills/<skill-name>/
└── SKILL.md
```

Only add extra files when they make the skill clearer or more maintainable:

- `references/` for long supporting docs
- `scripts/` for deterministic helper logic
- `assets/` for templates or static output resources

Keep `SKILL.md` focused. If the body starts getting too long, move bulky detail
into `references/` and point to it from the main skill.

### 4. Write the skill

Create `shared/skills/<skill-name>/SKILL.md` with YAML frontmatter:

```yaml
---
name: skill-name
description: What the skill does and when to use it
---
```

Follow these rules:

- The `description` is the main trigger surface. Include both what the skill
  does and when it should be used.
- Make the instructions practical and imperative.
- Keep the skill specific to this repo's purpose when the workflow is
  repo-specific.
- Prefer clear section headings over dense prose.
- Use ASCII unless the surrounding files already justify something else.
- Use the compact template from `references/skill-authoring-guide.md` unless the
  workflow is unusually small.

Good sections often include:

- the goal of the skill
- use-this / do-not-use-this boundaries
- required inputs or assumptions
- step-by-step workflow
- output expectations
- examples or templates when they make triggering or execution clearer

### 5. Respect repo-specific rules

When creating a shared skill for this repo:

- write to `/Users/david/dev/agent-commons/shared/skills/<skill-name>/`
- do not create the skill inside the caller's current repository
- do not change any other files in the repo, only work within `/Users/david/dev/agent-commons/shared/skills/<skill-name>/`

### 6. Validate the result

Before finishing:

- confirm the new directory is under
  `/Users/david/dev/agent-commons/shared/skills/`
- confirm `SKILL.md` frontmatter is present and accurate
- confirm the description makes the trigger obvious
- confirm the main file stays compact and high-signal
- confirm bulky detail moved into references or scripts when needed
- confirm overlap with neighboring skills is handled explicitly

## Response checklist

When you finish, report:

- which files were created or updated
- the canonical shared skill path
