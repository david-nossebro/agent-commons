# Storybook Accessibility Testing Notes

This note supports the `storybook-expert` skill with Storybook-specific
accessibility testing guidance.

## Primary sources

1. Storybook, "Accessibility testing"
   - https://storybook.js.org/docs/writing-tests/accessibility-testing
2. Storybook, "Vitest addon"
   - https://storybook.js.org/docs/writing-tests/integrations/vitest-addon
3. Deque axe-core rule documentation
   - https://github.com/dequelabs/axe-core/blob/develop/doc/rule-descriptions.md

## Key findings

### The a11y addon is the first-line audit surface

- Storybook's accessibility addon audits the rendered DOM with axe-core.
- It reports violations, passes, and incomplete checks.
- It is useful for fast detection but does not replace manual accessibility review.

### `parameters.a11y.test` should be explicit

Storybook supports three main modes for automated accessibility behavior:

| Value | Use |
|---|---|
| `'error'` | Fail Storybook UI and CLI/CI runs when violations are found |
| `'todo'` | Keep known issues visible without making the run fail |
| `'off'` | Disable automated a11y checks for stories where they do not apply |

The strongest default is:

1. start with `'error'`
2. use `'todo'` only for real tracked debt
3. fix the issue and remove the todo
4. reserve `'off'` for intentionally inapplicable stories or antipattern demos

### Defaults do not equal full coverage

- Storybook's default rules are built around WCAG 2.0 and 2.1 A and AA plus best
  practices.
- The addon exposes axe configuration so projects can tune rulesets and contexts.
- Storybook disables axe's `region` rule by default because component stories
  often render outside a full page context.

## Practical rules

- Do not silence accessibility failures without a clear reason.
- Keep known debt visible with `'todo'` instead of losing track of it.
- Pair automated checks with manual keyboard, focus, semantic, and naming review
  when working on interactive components.
- Configure story-level exceptions narrowly.

## Good default checklist

1. Confirm the a11y addon is installed and working.
2. Decide the correct `parameters.a11y.test` value.
3. Run the story and inspect violations plus incomplete checks.
4. Fix root causes in markup, semantics, labels, focus, or state exposure.
5. Re-run the story and remove any temporary `'todo'` when the issue is resolved.
