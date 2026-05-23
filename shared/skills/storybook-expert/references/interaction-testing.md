# Storybook Interaction Testing Notes

This note supports the `storybook-expert` skill with compact guidance for
Storybook interaction testing.

## Primary sources

1. Storybook, "Writing tests"
   - https://storybook.js.org/docs/writing-tests
2. Storybook, "Interaction testing"
   - https://storybook.js.org/docs/writing-tests/interaction-testing
3. Storybook, "Vitest addon"
   - https://storybook.js.org/docs/writing-tests/integrations/vitest-addon

## Key findings

### Stories are reusable test cases

- Storybook frames stories as test cases for UI components in different states.
- A simple story already acts as a render test.
- More advanced interaction coverage should build from a story, not from an
  unrelated standalone test first.

### `play` is the main interaction seam

- Interaction tests live in a story's `play` function.
- The `play` function receives a `canvas` object for querying the rendered story.
- This keeps the test anchored to the same state the story documents.

### Prefer Testing Library's user-centric queries

- Storybook recommends Testing Library queries through `canvas`.
- Favor:
  - `getByRole`
  - `findByRole`
  - `getByLabelText`
  - `getByText`
- Treat `data-testid` as a fallback, not the default.

### Await user actions and assertions

- Use `await userEvent.*` for user behavior simulation.
- Use `await expect(...)` for assertions when Storybook's async execution path is
  involved.
- Use `waitFor()` only when UI updates are genuinely asynchronous.
- Use `step()` to make longer flows easier to debug and review.

## Practical rules

- Start by writing or improving the story state first.
- Test user-visible outcomes, not internal implementation details.
- Keep interactions small and intention-revealing.
- If the component is awkward to test, improve the story seam or component API
  before adding brittle interaction code.

## Good default checklist

1. Create or refine the story for the target state.
2. Query via `canvas`.
3. Use accessible selectors first.
4. `await userEvent`.
5. Assert the outcome the user can observe.
6. Keep the flow deterministic and easy to debug.
