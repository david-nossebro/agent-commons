---
name: svelte-5-bestpractices
description: Write and review Svelte 5 runes components with correct $state, $derived, $effect, snippets, events and scoped styles. Use when creating, editing, or auditing .svelte or .svelte.ts files.
---

# Svelte 5 Best Practices

Owns correct Svelte 5 runes output: minimal reactive state, derived values, escape-hatch-only effects, modern composition, and scoped styling.

## Goal

- Produce runes-mode components that are reactive only where needed, readable, and free of legacy APIs.
- Good output passes `svelte-check`, has no `on:`/`export let`/`slot`/`$:` legacy patterns, and keeps effects out of derived work.

## Use this / do not use this

Use this when:

- creating, editing, or reviewing `.svelte`, `.svelte.ts`, or `.svelte.js` files
- choosing between `$state`, `$derived`, `$effect`, `$props`, or `$bindable`
- auditing snippets, each blocks, events, or component styles

Do not use this when:

- the task is SvelteKit routing, load functions, or SSR deployment; use SvelteKit docs instead
- the task needs a Svelte playground link; use the Svelte MCP `playground-link` tool
- the task needs full official text; fetch it with the Svelte MCP `get-documentation` tool

## Inputs or sources of truth

- The component or module under review and its usage context.
- `svelte/package.json` version (must be 5.x for runes guidance to apply).
- Official sources, in priority order: `svelte.dev/docs/svelte/best-practices`, then `$state`, `$derived`, `$effect`, `$props`, `snippet`, `scoped-styles`.
- This skill's `references/best-practices.md` for the condensed rule set.

## Workflow

1. Inspect: read the component, list reactive variables, props, effects, snippets, each blocks, and styles.
2. Decide: classify each reactive value as state (`$state`), computed (`$derived`), or side effect (`$effect` escape hatch only). Flag legacy APIs for replacement.
3. Act: apply the smallest fix per rule in `references/best-practices.md`:
   - `$state` only for reactive values; `$state.raw` for large re-assigned-only objects
   - `$derived` for computed values, never `$effect` for sync
   - `$effect` only for DOM/external-library sync, with no state writes and no `if (browser)` wrapper
   - `$props()` treated as changing; derive from props; never mutate props
   - snippets/`{@render}`, `onclick`, `{@attach}`, keyed each blocks with stable keys
   - scoped styles via CSS custom properties and `style:--var`
4. Verify: run `svelte-check` or `sv check` when available, confirm no legacy syntax remains, and confirm effects do not run on the server path.

## Output expectations

- Return or edit code in runes mode with no legacy constructs.
- State why each `$state`/`$derived`/`$effect` choice was made in one line per change.
- Flag any remaining SSR risk (effect-assigned state, module-level mutable state, leaked shared state).

## Example triggers

- "Review this Svelte 5 component for best practices"
- "Convert this legacy component to runes"
- "Fix overused $effect in this .svelte file"
- "Check snippets and each-block keys here"

## Companion skills

- Use `svelte-code-writer` when you need doc lookup and autofix validation for a `.svelte` edit.
- Use `svelte-core-bestpractices` when you need deeper framework performance and reactivity rules.
- Use `a11y-expert` when the review surfaces semantic HTML, focus, or ARIA issues.

## Guardrails

- Never introduce `export let`, `$$props`, `on:click`, `<slot>`, `$:` statements, or stores for new shared reactivity.
- Never write state inside `$effect` to derive values.
- Never use array index as an each-block key.
- Never wrap effect bodies in `if (browser)`.

## References

- See `references/best-practices.md` for the condensed Svelte 5 rule set with sources.
