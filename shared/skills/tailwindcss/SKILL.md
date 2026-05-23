---
name: tailwindcss
description: >
  Work with projects that use Tailwind CSS. Use when installing Tailwind,
  reviewing a project's Tailwind setup, or modifying UI code that depends on
  Tailwind utility classes, variants, and design tokens.
---

# Tailwind CSS

Use this skill when the task involves Tailwind CSS setup, source detection, or
editing Tailwind-based UI code.

## Official docs

- Overview: https://tailwindcss.com/
- Installation: https://tailwindcss.com/docs/installation
- Using Vite: https://tailwindcss.com/docs/installation/using-vite
- Detecting classes in source files:
  https://tailwindcss.com/docs/detecting-classes-in-source-files

If version-specific or framework-specific details are missing here, read the
official docs before making changes. Do not guess installation steps, plugin
configuration, or scanning behavior.

## Core idea

Tailwind generates CSS by scanning project files for complete utility class
names. Treat Tailwind code as part of the project's source of truth: inspect
how the repo composes classes today, preserve existing patterns, and make small,
intentional edits instead of rewriting markup unnecessarily.

## Inspect first

Before editing anything, identify:

- whether the project already uses Tailwind CSS
- which setup path it uses: framework guide, Vite plugin, PostCSS, or CLI
- where Tailwind is imported in CSS
- which files contain the main layout, shared components, and theme tokens
- whether the repo uses helpers such as `clsx`, `cva`, `tailwind-merge`,
  `twMerge`, or a local `cn` helper
- whether the repo already has component variants, design tokens, or shared
  utility patterns you should reuse
- whether the app is a monorepo or uses external packages that affect source
  detection

Useful signals include imported CSS files, Vite or PostCSS config, shared UI
components, utility helpers, and repeated class patterns across the repo.

Prefer the project's current structure and conventions over generic examples.

## Workflow

1. Classify the task.
   - If Tailwind is already configured, inspect the current patterns before
     changing classes or structure.
   - If Tailwind is missing, follow the official installation path for the
     project's environment.
   - If the project uses Vite, the current docs use `tailwindcss` plus
     `@tailwindcss/vite` and import Tailwind with `@import "tailwindcss";`.
2. Make changes in the repo's existing style.
   - Prefer small class edits over broad rewrites.
   - Reuse existing variant maps, helpers, tokens, and component abstractions.
   - Only extract new helpers or wrappers when the repo already uses that
     pattern or repetition clearly justifies it.
3. Keep class names statically detectable.
   - Do not build Tailwind classes through string interpolation like
     `bg-${color}-600`.
   - Map props or state to complete class strings that already exist in full.
   - If classes are missing at build time, inspect source detection before
     assuming the class names are wrong.
4. Use Tailwind features intentionally.
   - Keep arbitrary values and one-off utilities rare unless the repo already
     uses them or the design clearly needs them.
   - Preserve responsive, state, and dark-mode patterns already present in the
     codebase.
   - When working across shared packages or monorepos, consult the docs for
     `@source` and source base-path configuration.
5. Validate the result in the context of the repo.
   - Confirm the relevant CSS entrypoint imports Tailwind.
   - Confirm changed class names fit the repo's existing patterns.
   - Confirm any new setup follows the official docs for that framework or
     build tool.

## Output expectations

When you use this skill, report:

- whether Tailwind was already configured
- which project files or conventions you relied on
- which official docs you used for missing details
- what files were added or changed
- any setup or source-detection follow-up the user still needs to do

## Example triggers

- "Set up Tailwind in this app"
- "Refactor this component's Tailwind classes"
- "Why aren't these Tailwind classes showing up?"
- "Make this UI match the repo's Tailwind patterns"
