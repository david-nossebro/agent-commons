# Storybook Testing Configuration Notes

This note supports the `storybook-expert` skill with decision rules for choosing
and configuring Storybook's testing surfaces.

## Primary sources

1. Storybook, "Writing tests"
   - https://storybook.js.org/docs/writing-tests
2. Storybook, "Vitest addon"
   - https://storybook.js.org/docs/writing-tests/integrations/vitest-addon
3. Storybook, "Test-runner"
   - https://storybook.js.org/docs/writing-tests/integrations/test-runner

## Decision rules

### Prefer the Vitest addon on Vite Storybook projects

Use the Vitest addon when:

- the Storybook framework is Vite-powered
- the repo wants tests directly inside Storybook
- watch mode, story-backed component tests, and integrated test status in the UI
  are useful

Important notes:

- Storybook positions the Vitest addon as the modern path.
- It transforms stories into component tests and runs them with Vitest browser
  mode.
- Storybook notes special support requirements for Next.js projects, including
  use of `@storybook/nextjs-vite`.

### Use the test-runner as a framework-agnostic fallback

Use the test-runner when:

- the repo cannot use the Vitest addon
- the Storybook setup is not Vite-powered
- the team wants the standalone CLI path instead of the integrated Vitest addon

Important notes:

- Storybook explicitly says the test-runner has been superseded by the Vitest
  addon.
- The test-runner remains useful because it is standalone and framework-agnostic.
- It requires a running or published Storybook to execute tests.

## Config inspection checklist

Before changing config, inspect:

1. Storybook framework package in `package.json`
2. Storybook config files under `.storybook/`
3. existing addon registration
4. test scripts in `package.json`
5. CI workflows that already run Storybook, Vitest, or Chromatic
6. Playwright browser installation expectations when the Vitest addon is added

## Practical rules

- Do not switch test surfaces casually if the existing setup already works.
- Prefer the smallest config change that supports the user's goal.
- Keep Storybook testing aligned with the repo's package manager, scripts, and CI
  conventions.
- If setup is partly automated by Storybook's `add` command, inspect what it will
  change before layering manual configuration on top.
