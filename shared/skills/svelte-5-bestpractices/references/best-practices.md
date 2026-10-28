# Svelte 5 Best Practices Reference

Condensed from official Svelte docs. Svelte 5 runes only. No SvelteKit.

Sources are listed per section. Primary source is
https://svelte.dev/docs/svelte/best-practices unless noted.

## State

- `$state` only for values that drive template, `$derived`, or `$effect`. Everything else is a plain variable.
- `$state({...})` and `$state([...])` are deeply reactive proxies with a cost. Use `$state.raw` for large objects that are only reassigned, such as API responses.
- Do not destructure reactive values and expect reactivity to survive. Class instances are not proxied; use `$state` class fields instead.
- Source: https://svelte.dev/docs/svelte/best-practices, https://svelte.dev/docs/svelte/$state

## Derived values

- Compute from state with `$derived(expr)`, or `$derived.by(fn)` for complex bodies. Never use `$effect` to sync one piece of state into another.
- `$derived` must be side-effect free. Result objects and arrays are returned as-is, not made deeply reactive.
- Writable deriveds are allowed but re-evaluate when inputs change.
- Source: https://svelte.dev/docs/svelte/best-practices, https://svelte.dev/docs/svelte/$derived

## Effects

- `$effect` is an escape hatch. Avoid updating state inside effects.
- Use `{@attach ...}` for external-library DOM sync, event handlers or function bindings for user input, `$inspect` for logging, `createSubscriber` for external sources.
- Never wrap effect contents in `if (browser)`. Effects do not run on the server, so effect-assigned state is missing during SSR.
- Dependencies are tracked synchronously on the last run only. Reads after `await` or `setTimeout` are not tracked. Use `$inspect.trace(label)` to debug over- or under-firing.
- Source: https://svelte.dev/docs/svelte/best-practices, https://svelte.dev/docs/svelte/$effect, https://github.com/sveltejs/svelte/issues/10193

## Props

- Treat `$props()` as changing. Derive from props:
  `let color = $derived(type === 'danger' ? 'red' : 'green')`.
- Never compute once from props and assume it stays fresh. Never mutate props. Use callback props or `$bindable` for two-way flow.
- Use `$props.id()` for hydration-stable ids.
- Source: https://svelte.dev/docs/svelte/best-practices, https://svelte.dev/docs/svelte/$props

## Shared state

- Prefer classes with `$state` fields to share reactivity between components.
- Do not export reassigned `$state` across modules. Export an object or class, or getter/setter functions, from `.svelte.ts` files.
- Prefer context (`createContext`) over a shared module when state should be scoped and must not leak between users during SSR.
- Use `$state.snapshot()` before handing state to non-Svelte APIs such as `structuredClone` or external libs.
- Source: https://svelte.dev/docs/svelte/best-practices, https://svelte.dev/docs/svelte/svelte-js-files, https://svelte.dev/docs/svelte/$state, https://mainmatter.com/blog/2025/03/11/global-state-in-svelte-5/

## Composition

- Use `{#snippet ...}` and `{@render ...}` instead of `<slot>`, `$$slots`, and `<svelte:fragment>`.
- Use `onclick={...}` instead of `on:click`. Use `<svelte:window>` and `<svelte:document>` for global listeners instead of `onMount` or `$effect`.
- Use `{@attach ...}` instead of `use:action`. Use `<DynamicComponent>` instead of `<svelte:component>`. Self-import instead of `<svelte:self>`.
- Prefer keyed each blocks with a stable unique key. Never use the index as the key. Avoid destructuring items you need to mutate via `bind:`.
- Use `{#key ...}` sparingly. It unmounts everything inside. Prefer `$derived` to recompute.
- Wrap class methods in arrow functions for handlers so `this` is preserved.
- Source: https://svelte.dev/docs/svelte/best-practices, https://svelte.dev/docs/svelte/snippet

## Styling

- Component `<style>` is scoped. Control child styles with CSS custom properties, not deep selectors.
- Pass JS values into CSS with `style:--var={value}`, then use `var(--var)` in `<style>`.
- Fall back to `:global` only for third-party components you cannot change.
- Prefer `class` with clsx-style arrays or objects over the `class:` directive.
- Source: https://svelte.dev/docs/svelte/best-practices, https://svelte.dev/docs/svelte/scoped-styles

## Legacy bans for new code

- `$state` not implicit `let` reactivity; `$derived`/`$effect` not `$:`; `$props` not `export let`/`$$props`/`$$restProps`.
- `onclick` not `on:click`; snippets not slots; classes with `$state` fields not stores; `{@attach}` not `use:`.
- Source: https://svelte.dev/docs/svelte/best-practices
