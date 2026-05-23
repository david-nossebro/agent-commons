---
name: storybook-expert
description: >
  Research, design, implement, and debug Storybook stories and Storybook-driven
  tests. Use when tasks involve Storybook stories, play functions, args and
  controls, autodocs, accessibility testing, visual testing, Chromatic, the
  Vitest addon, or the Storybook test-runner.
---

# Storybook Expert

Use this skill when Storybook is the active surface for component work, testing,
documentation, or UI review.

This skill treats Storybook as more than a docs site. Stories are reusable test
cases and review surfaces. The skill should help the agent author better
stories, choose the right Storybook testing path, implement robust interaction
tests, wire accessibility and visual checks correctly, and keep Storybook
configuration aligned with the project's actual framework and CI setup.

## Goal

Deliver Storybook work that is:

- grounded in the repository's existing Storybook setup before changing it
- aligned with official Storybook guidance instead of guessed APIs
- strong on state coverage, not only default stories
- built around user-visible behavior and accessible queries
- practical for local development and CI
- explicit about when to use the Vitest addon, a11y addon, Chromatic, or the
  test-runner

## When to use this skill

Use this skill when the task involves:

- Storybook stories or `.stories.*` files
- `play` functions or Storybook interaction tests
- args, controls, loaders, decorators, or autodocs
- Storybook accessibility checks or a11y addon configuration
- Storybook visual testing or Chromatic workflows
- Storybook test configuration, coverage, CI, or framework setup
- designing or validating component states in isolation before app integration

Do not trigger this skill for generic UI work unless Storybook is the actual
work surface or an explicit part of the request.

## Official sources of truth

Use these sources before guessing behavior:

- Storybook docs: `https://storybook.js.org/docs`
- Writing tests overview: `https://storybook.js.org/docs/writing-tests`
- Interaction testing:
  `https://storybook.js.org/docs/writing-tests/interaction-testing`
- Accessibility testing:
  `https://storybook.js.org/docs/writing-tests/accessibility-testing`
- Visual testing:
  `https://storybook.js.org/docs/writing-tests/visual-testing`
- Vitest addon:
  `https://storybook.js.org/docs/writing-tests/integrations/vitest-addon`
- Test-runner:
  `https://storybook.js.org/docs/writing-tests/integrations/test-runner`
- Chromatic GitHub Actions:
  `https://www.chromatic.com/docs/github-actions/`

If Storybook, Chromatic, or framework behavior is version-sensitive, read the
current docs before changing configuration.

## Inspect first

Before editing stories, tests, or config, identify:

1. whether Storybook already exists and where config lives (`.storybook/`,
   `storybook/`, custom config dir)
2. where stories live and which naming convention the repo uses
3. the framework and bundler in use
4. whether the repo is on a Vite-powered Storybook framework
5. whether the Vitest addon, test-runner, a11y addon, or Chromatic are already
   installed
6. what package scripts and CI workflows already exist for Storybook
7. whether stories already model loading, empty, error, disabled, and edge states
8. whether the repo uses existing testing-library conventions that stories should
   match

Prefer the repo's established story and config patterns over generic examples.

## Core principles

Apply these throughout the task:

1. **Treat stories as test cases.** Each important UI state should be modelled as
   a story that is useful for development, review, and testing.
2. **Prefer the smallest complete addition.** Add the missing state, test, or
   config seam instead of rebuilding Storybook structure without need.
3. **Query like a user.** Prefer accessible queries such as `getByRole` and
   `getByLabelText` before falling back to less user-centric selectors.
4. **Await real behavior.** Interaction tests should use awaited `userEvent`,
   assertions, and async helpers when the UI changes over time.
5. **Keep stories deterministic.** Avoid randomness, unstable timestamps, flaky
   network behavior, and animation-driven nondeterminism where tests depend on
   repeatable output.
6. **Use the right test surface.** Prefer the Vitest addon on Vite Storybook
   setups. Use the test-runner when the Vitest addon is not a fit.
7. **Accessibility debt should be visible.** Prefer `parameters.a11y.test:
   'error'`; use `'todo'` for known issues that are intentionally tracked and
   `'off'` only when checks are genuinely inapplicable.
8. **Visual review needs stable baselines.** Visual tests are only trustworthy
   when stories isolate intentional states and external noise is controlled.

## Workflow

Follow this workflow unless the user asks for one narrow step.

### 1. Classify the Storybook task

Decide which mode best fits the request:

- story authoring or refactoring
- interaction testing
- accessibility testing
- visual testing
- docs and controls quality
- configuration or CI setup
- debugging a broken Storybook story or test

Do not mix all modes together if the task only needs one of them.

### 2. Choose the right test stack

Use these defaults:

- If the project uses a Vite-powered Storybook framework, prefer the **Vitest
  addon**.
- If the project cannot use the Vitest addon, use the **Storybook test-runner**
  as the framework-agnostic fallback.
- If the task is visual regression, use Storybook's **Visual Tests addon** and
  Chromatic when the project supports it.
- If the task is accessibility auditing inside Storybook, use the **a11y
  addon**, ideally alongside the Vitest addon or test-runner.

Do not recommend the older test-runner as the first choice when the Vitest
addon is already supported.

### 3. Build or refine stories as meaningful state coverage

When authoring or updating stories:

- cover the important states, not only the default happy path
- prefer realistic args and fixtures over placeholder values that hide layout or
  interaction issues
- include loading, empty, error, success, disabled, and edge states when relevant
- keep decorators, loaders, and mock data explicit and local where possible
- make stories useful both for humans reviewing UI and for automated checks

If a component is hard to test, improve the story seam before reaching for more
fragile test logic.

### 4. Write interaction tests with `play`

When the task calls for behavior testing:

- write or update a story first
- put interaction logic in the story's `play` function
- query through `canvas`
- prefer `getByRole`, `findByRole`, `getByLabelText`, and other accessible
  queries before `data-testid`
- use `await userEvent.*` for clicks, typing, selection, and keyboard flows
- assert with `await expect(...)`
- use `step()` to structure longer flows
- use `waitFor()` only when async state changes genuinely require it

Aim to prove user-visible behavior, not internal implementation details.

### 5. Configure and use accessibility checks deliberately

When working with Storybook accessibility:

- use the a11y addon on rendered stories
- set `parameters.a11y.test` intentionally:
  - `'error'` for stories that should fail CI on violations
  - `'todo'` for known debt that should remain visible
  - `'off'` only for intentional examples where automated checks do not apply
- remember that Storybook's default a11y rules are built on axe-core and are not
  a complete manual accessibility review
- supplement automated checks with keyboard, focus, naming, and semantic review
  when the task affects interactive UI

Do not hide accessibility issues by turning checks off without a real reason.

### 6. Use visual testing with stable review rules

When visual testing or Chromatic is involved:

- ensure stories are stable before relying on baseline diffs
- isolate theme, viewport, and state differences intentionally
- prefer Storybook's Visual Tests addon plus Chromatic-backed review flows
- accept baselines only for intentional changes
- in CI, prefer running Chromatic on `push` events
- use `onlyChanged: true` for TurboSnap on larger repos when appropriate
- use `zip: true` for large Storybook uploads
- use `exitZeroOnChanges: false` only when the repo wants visual diffs to fail
  the workflow

Do not treat visual diffs as noise by default. Either fix the unintended change
or deliberately accept the new baseline.

### 7. Keep docs and controls useful

When stories are used for documentation:

- give stories clear names that match the mental model of the component states
- keep args and controls representative of real usage
- avoid controls that expose invalid or misleading states unless the story is
  explicitly demonstrating an antipattern
- prefer a small set of well-named, reviewable stories over many redundant ones

### 8. Debug Storybook failures from the rendered surface first

If Storybook tests or stories are broken:

- reproduce the issue in Storybook before changing code
- check whether the failure is in the story, the component, mocks, decorators,
  addon setup, or framework config
- verify whether the breakage is local to Storybook or also present in the app
- add or update the narrowest story/test coverage that proves the fix

### 9. Validate with the narrowest reliable proof

Prefer this order:

1. the relevant story in Storybook
2. Storybook interaction/a11y/visual test output
3. the repo's Storybook CI command or workflow
4. broader app-level checks only when the task crosses out of Storybook

## Common anti-patterns

Reject or fix these patterns:

- stories that only cover the default state
- `play` functions built around brittle selectors when accessible queries exist
- un-awaited `userEvent` calls and assertions racing async UI updates
- Storybook-only mocks that misrepresent real component behavior
- turning off a11y checks to silence known issues
- unstable visual stories with random data, timers, animations, or network drift
- picking the test-runner first on Vite projects that support the Vitest addon
- overloading one story with too many unrelated concerns instead of creating
  clear state stories

## Companion skills

- Use `a11y-expert` when the work becomes primarily accessibility-specific.
- Use `ui-and-ux-expert` when the task is broader component or flow design and
  Storybook is only one part of the solution.
- Use `debug-and-fix` when Storybook work turns into a deeper reproduced bugfix
  workflow across the running application.

## Output expectations

When you use this skill, report:

- which Storybook files and config you inspected
- which Storybook testing mode you used or recommended
- what stories, tests, or config changed
- any important framework or CI choice, such as Vitest addon vs test-runner
- any remaining risk, debt, or manual review area

## Example trigger phrases

- "Write Storybook tests for this component."
- "Add play-function coverage for these stories."
- "Set up Storybook a11y checks."
- "Use Storybook and Chromatic for visual regression."
- "Fix this broken Storybook story."
- "Improve the states and controls in these `.stories.tsx` files."
- "Should this repo use the Vitest addon or the Storybook test-runner?"

## Reference material

The bundled notes live in:

- `references/interaction-testing.md`
- `references/accessibility.md`
- `references/visual-testing.md`
- `references/configuration.md`

Use them when the task needs a compact refresher on Storybook testing guidance,
decision rules, or CI behavior.
