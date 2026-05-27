# Shared Skill Authoring Guide

Use this guide when creating or revising a skill in `shared/skills/`.

## Goal

Keep shared skills:

- small enough to load cheaply
- clear enough to trigger reliably
- specific enough to own one workflow
- actionable enough to change agent behavior
- explicit enough to hand off to neighboring skills

## Evaluation rubric

Score each area from 0 to 2.

| Area | 0 | 1 | 2 |
|------|---|---|---|
| Trigger clarity | Hard to discover | Partly clear | Obvious from description and examples |
| Scope fit | Multiple jobs | Mostly one job | One clear job and success mode |
| Boundaries | Overlaps heavily | Some handoff hints | Clear use / do not use / companion rules |
| Brevity | Bloated | Mostly concise | Main file is compact and high-signal |
| Structure | Dense prose | Mixed structure | Easy headings, bullets, and flow |
| Actionability | Advisory only | Some steps | Concrete inspect -> act -> verify workflow |
| Verifiability | No finish line | Partial checks | Clear validation or output expectations |
| Reference hygiene | Bulk in SKILL.md | Some extraction | Heavy detail moved to references/scripts |

Interpret the total like this:

- `13-16` keep or make small edits
- `9-12` tighten or trim
- `0-8` split, rewrite, or delete

## Split vs merge rules

Prefer preserving specialist skills. Merge only when the skills share all three:

1. the same trigger surface
2. the same workflow
3. the same success criteria

Split a skill when one file mixes two different jobs, such as:

- methodology plus local environment setup
- findings-only review plus implementation work
- design direction plus tool-specific execution

When skills are adjacent but distinct, keep both and add explicit handoff rules.

## Standard SKILL.md shape

Use this as the default shape unless the workflow is unusually small:

```yaml
---
name: skill-name
description: What the skill does and when to use it.
---
```

```md
# Skill Name

One short paragraph on what this skill owns.

## Goal

- what good output looks like

## Use this / do not use this

- when the skill should trigger
- when a neighboring skill should trigger instead

## Inputs or sources of truth

- what to inspect before acting

## Workflow

1. inspect
2. decide
3. act
4. verify

## Output expectations

- what the agent should return or produce

## Example triggers

- representative user phrases
```

Optional sections:

- `## Companion skills` when handoffs matter
- `## Guardrails` when common failure modes are costly
- `## References` when the main file points to supporting docs

## Frontmatter rules

- Keep `name` short, lowercase, and hyphenated.
- Make `description` the main routing surface.
- Put the key job first and the trigger wording second.
- Mention the most important boundary when overlap is likely.

## Brevity rules

- Keep the main file focused on instructions that change behavior.
- Move bulky examples, long decision tables, and research notes into
  `references/`.
- Prefer one strong example over many weak variants.
- Avoid restating the same rule in multiple sections.

## Boundary-writing rules

When overlap exists, name the neighboring skill explicitly.

Good:

- "Use `debug-and-fix` when the task includes code changes."
- "Use `web-qa-expert` for findings-only QA."

Weak:

- "Use another skill if needed."

## Validation checklist

Before finishing a skill change, confirm:

1. the directory is under `shared/skills/<skill-name>/`
2. `SKILL.md` has valid frontmatter with `name` and `description`
3. the description makes the trigger obvious
4. the main file stays compact
5. bulky detail moved to `references/`, `scripts/`, or `assets/` when needed
6. overlap with neighboring skills is handled explicitly
