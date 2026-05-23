---
name: create-common-skill
description: >
  Create or update reusable shared skills for the local agent-commons repository.
  Use when the user wants a new common skill, wants to improve an existing shared
  skill, or wants SKILL.md-based instructions added under agent-commons/shared/skills.
---

# Create Common Skill

Use this skill to create or update shared skills in the local `agent-commons`
checkout on this machine.

## Canonical target

- Always treat `/Users/david/dev/agent-commons/shared/skills/` as the canonical
  target directory for this skill.
- Even if the current working directory is another repository, still create the
  new skill under `/Users/david/dev/agent-commons/shared/skills/<skill-name>/`.
- If `/Users/david/dev/agent-commons` does not exist, or the user says the repo
  lives somewhere else now, stop and ask for the correct path before editing.
- Keep `shared/skills/<skill-name>/` as the only maintained source unless the
  user explicitly asks for extra mirrors or bridges.

## Workflow

### 1. Capture the request

Figure out whether the user wants to:

- create a brand new shared skill
- update an existing shared skill
- extract a repeated workflow into a reusable shared skill

If the conversation already contains enough detail, use it. Otherwise clarify
only the missing pieces:

1. skill name
2. what the skill should help the agent do
3. when it should trigger
4. expected outputs or workflow
5. whether it needs bundled references, scripts, or assets
6. whether related repo docs should be updated

### 2. Design the skill layout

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

### 3. Write the skill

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

Good sections often include:

- the goal of the skill
- required inputs or assumptions
- step-by-step workflow
- output expectations
- examples or templates when they make triggering or execution clearer

### 4. Respect repo-specific rules

When creating a shared skill for this repo:

- write to `/Users/david/dev/agent-commons/shared/skills/<skill-name>/`
- do not create the skill inside the caller's current repository
- do not change any other files in the repo, only work within `/Users/david/dev/agent-commons/shared/skills/<skill-name>/`

### 6. Validate the result

Before finishing:

- confirm the new directory is under
  `/Users/david/dev/agent-commons/shared/skills/`
- confirm `SKILL.md` frontmatter is present and accurate

## Response checklist

When you finish, report:

- which files were created or updated
- the canonical shared skill path
