---
name: agents-md
description: >
  Create or upgrade a repository AGENTS.md by reviewing existing agent-instruction
  files, analyzing the project deeply, and producing a concise, high-signal
  operating manual for coding agents. Use when a repo needs a new AGENTS.md, a
  major refresh to an existing one, or alignment between AGENTS.md and
  CLAUDE.md via symlink.
---

# Agents MD

Use this skill when the user wants a strong, repo-specific `AGENTS.md`.

The goal is to make `AGENTS.md` the canonical shared guide for coding agents in
the repository, while ensuring `CLAUDE.md` points to it with a symlink unless
it already does.

## Goal

Deliver an `AGENTS.md` that is:

- concise enough to stay useful in every session
- specific to the actual repository, not generic AI advice
- grounded in real project signals from code, tooling, docs, and workflows
- actionable for future coding agents
- safe to maintain over time without constant churn

If an `AGENTS.md` already exists, improve it instead of replacing good content
blindly.

## What belongs in a high-quality AGENTS.md

Keep the file focused on information that materially changes agent behavior:

- a short project overview and high-level repo map
- the real build, test, lint, and run commands that already exist
- repo-specific coding conventions, architecture boundaries, and workflow rules
- important validation expectations before finishing work
- non-obvious gotchas, generated-file rules, migration rules, or secrets hygiene
- where agents should look for deeper docs or source-of-truth references

## What to avoid

Do not bloat `AGENTS.md` with:

- generic advice like "write clean code" or "be thoughtful"
- long file-by-file tours the agent can infer from the tree
- stale release status, timelines, or highly volatile information
- duplicated README or API documentation when a short pointer is enough
- personal-only notes that belong in `CLAUDE.local.md` or other local files

## Inspect first

Before writing or editing `AGENTS.md`, inspect enough of the repo to understand
how work actually happens.

Start with these sources when they exist:

- `AGENTS.md`
- `CLAUDE.md`
- `CLAUDE.local.md` (read for context, but do not fold personal-only notes into
  the shared file)
- `.github/copilot-instructions.md`
- `.cursor/rules/**` and `.cursorrules`
- `README*`, `docs/**`, and contributor/developer docs
- build and tooling files such as `Makefile`, `package.json`, `pyproject.toml`,
  `go.mod`, `Cargo.toml`, `justfile`, `Taskfile.yml`, `turbo.json`,
  `pnpm-workspace.yaml`, and CI workflows
- test, lint, formatter, and type-check configuration

Also inspect the repository shape:

- top-level apps, packages, services, libraries, or modules
- where tests live
- where environment/configuration lives
- whether the repo is a monorepo and needs root guidance versus package-level
  guidance

Prefer durable facts over noisy details. Read enough files to infer real
patterns before writing rules.

## Deep-analysis workflow

Follow this sequence unless the user asks for a narrower task.

1. **Find the canonical location.**
   - Default to the repository root.
   - In a monorepo, prefer one root `AGENTS.md` first.
   - Only propose additional nested `AGENTS.md` files when parts of the repo have
     genuinely different workflows or constraints.
2. **Audit existing instruction files.**
   - If `AGENTS.md` already exists, preserve strong content and tighten weak or
     stale sections.
   - If `CLAUDE.md` exists as a regular file, read it and merge any unique,
     durable, repo-wide guidance into `AGENTS.md`.
   - Treat `CLAUDE.local.md` as personal context, not shared source material.
3. **Analyze the project deeply.**
   - Identify the main technology stack and entrypoints.
   - Confirm real build/test/lint/typecheck commands from repo files, not guesswork.
   - Infer structure, boundaries, and conventions from source layout and config.
   - Look for workflow expectations around docs, migrations, generated files,
     public APIs, schemas, or release tooling.
4. **Write or improve `AGENTS.md`.**
   - Keep it compact, direct, and imperative.
   - Prefer bullets and short sections over long prose.
   - Include only guidance that future agents are likely to need repeatedly.
5. **Normalize `CLAUDE.md`.**
   - If `CLAUDE.md` is absent, create a relative symlink: `CLAUDE.md -> AGENTS.md`.
   - If `CLAUDE.md` is already a symlink to `AGENTS.md`, leave it as-is.
   - If `CLAUDE.md` exists as a separate file, merge its shared guidance first.
   - After the merge, replace the separate file with a symlink to `AGENTS.md`.
   - Use a relative symlink, not an absolute machine-specific path.
   - If `CLAUDE.md` contains intentionally different guidance that should remain
     separate, stop and ask before replacing it.
6. **Validate before finishing.**
   - Ensure every referenced command or file actually exists.
   - Ensure the final `AGENTS.md` is concise and not a README clone.
   - Ensure the `CLAUDE.md` symlink resolves correctly.

## Recommended AGENTS.md shape

Use the smallest structure that still gives agents what they need.

Typical sections:

- title and one-line purpose
- high-level repo map
- setup, build, test, lint, and run commands
- working rules for changes in this repo
- repo-specific conventions and boundaries
- validation expectations before handing work back
- pointers to deeper docs when needed

Keep section names simple and predictable.

## Suggested template

Use this as a starting point and adapt it to the repository.

```md
# <Project> Agents Guide

This file gives coding agents the repo-specific instructions they need to work
effectively in this repository.

## Repo map

- `path/`: what lives here
- `path/`: what lives here

## Common commands

- Install: `...`
- Dev server: `...`
- Build: `...`
- Test: `...`
- Lint/format/typecheck: `...`

## Working agreements

- Follow existing patterns before introducing new abstractions.
- Keep diffs focused and avoid unrelated edits.
- Update docs/tests/config when behavior or interfaces change.

## Repo-specific rules

- Note architecture boundaries, generated files, migrations, API contracts,
  secret handling, or deployment constraints here.

## Before finishing

- Run the relevant checks that already exist in the repo.
- Confirm any changed commands, docs, or contracts stay in sync.
```

## Symlink rules

When consolidating `CLAUDE.md` into `AGENTS.md`:

- preserve useful shared guidance before replacing anything
- never discard unique instructions without merging or asking
- keep `CLAUDE.local.md` separate if it is meant for personal/local notes
- prefer the relative link form so the repo remains portable

## Output expectations

When you use this skill, report:

- whether `AGENTS.md` was created or updated
- whether `CLAUDE.md` was already linked, newly linked, or required a merge first
- the main sources you relied on while analyzing the repo
- any notable choices you made about scope, structure, or omitted content

## Example triggers

- "Create an AGENTS.md for this repo"
- "Review and improve the current AGENTS.md"
- "Make our agent instructions state of the art"
- "Consolidate CLAUDE.md into AGENTS.md"
