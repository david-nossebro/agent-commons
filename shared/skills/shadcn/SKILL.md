---
name: shadcn
description: >
  Work with projects that use shadcn/ui. Use when initializing shadcn in an
  existing app, adding or customizing shadcn components, or reviewing a
  project's shadcn setup and component conventions.
---

# shadcn/ui

Use this skill when the task involves shadcn/ui setup, component generation, or
customization.

## Official docs

- Overview: https://ui.shadcn.com/docs
- Installation: https://ui.shadcn.com/docs/installation
- CLI: https://ui.shadcn.com/docs/cli
- components.json: https://ui.shadcn.com/docs/components-json

If framework-specific details are missing here, read the official docs before
making changes. Do not guess supported frameworks, CLI flags, or setup steps.

## Core idea

shadcn/ui is open code, not a versioned component package. Treat generated
components as local application code: inspect them, adapt them to the project,
and keep them readable and maintainable.

## Inspect first

Before editing anything, identify:

- whether the project already uses shadcn/ui
- the framework and app structure
- the Tailwind setup and CSS entrypoint
- whether `components.json` exists and what it configures
- whether `tsconfig.json` or `jsconfig.json` aliases match the shadcn paths
- where the repo keeps `ui` components, shared utilities, hooks, and theme code
- whether existing shadcn components have already been customized locally

Useful signals include `components.json`, `components/ui` or `src/components/ui`,
a `cn` utility, theme tokens in CSS, and existing generated components.

Prefer the project's current structure over shadcn defaults.

## Workflow

1. Classify the task.
   - If shadcn is already configured, inspect the existing configuration and
     component patterns before generating or editing anything.
   - If the project does not use shadcn yet, follow the official installation
     path for that framework.
   - If the user wants a new app, prefer `shadcn/create` as the starting point.
2. Use the official path instead of guessing.
   - For existing apps, use the framework's installation guide or `shadcn init`.
   - For adding components, prefer `shadcn add` so files land in the paths
     defined by the project configuration.
   - If you need to inspect what the CLI would add, use CLI features such as
     `view`, `docs`, or `--dry-run` before writing files.
3. Treat `components.json` as the CLI source of truth.
   - It is optional unless the CLI is being used.
   - `style`, `tailwind.baseColor`, and `tailwind.cssVariables` are
     initialization choices and should not be changed casually.
   - For Tailwind CSS v4, the `tailwind.config` path is expected to be blank.
   - Alias values must agree with `tsconfig.json` or `jsconfig.json`.
4. Customize intentionally after generation.
   - Keep the project's naming, import, and file layout conventions.
   - Edit generated components directly when that is the clearest solution.
   - Avoid abstracting or wrapping components unless the project already uses
     that pattern or the change clearly needs it.
5. Validate the result in the context of the repo.
   - Confirm generated files landed where `components.json` says they should.
   - Confirm imports resolve and required utilities or tokens exist.
   - Call out any framework assumptions or doc-driven choices in your summary.

## Output expectations

When you use this skill, report:

- whether shadcn was already configured
- which config files or directories you relied on
- which official docs you used for missing details
- what files were added or changed
- any follow-up setup the user still needs to do

## Example triggers

- "Initialize shadcn in this app"
- "Add a shadcn dialog and form"
- "Check whether this repo is set up for shadcn"
- "Adapt this component to match shadcn patterns"
