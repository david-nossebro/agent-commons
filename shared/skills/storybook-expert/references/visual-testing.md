# Storybook Visual Testing Notes

This note supports the `storybook-expert` skill with Storybook visual testing
and Chromatic guidance.

## Primary sources

1. Storybook, "Visual testing"
   - https://storybook.js.org/docs/writing-tests/visual-testing
2. Chromatic, "GitHub Actions"
   - https://www.chromatic.com/docs/github-actions/

## Key findings

### Every story can become a visual test

- Storybook's visual testing flow is built around turning stories into baseline
  comparisons.
- Chromatic is the official cloud-backed path recommended by Storybook.
- Visual tests are powerful because they catch both appearance regressions and a
  broad class of UI behavior changes without separate hand-written assertions.

### Baselines only work when stories are stable

Common instability sources:

- random data
- current time or time-zone-sensitive output
- animation noise
- network nondeterminism
- shared mutable state between stories

If visual diffs are noisy, fix the story determinism before adding more review
process.

### Local and CI review should complement each other

- Storybook's Visual Tests addon is useful during development.
- Accepted local baselines sync to Chromatic-backed CI workflows.
- Teams should make visual changes intentional: fix unexpected diffs or accept
  the new baseline deliberately.

## Practical CI rules

- Prefer running Chromatic on `push` events.
- Use `fetch-depth: 0` in GitHub Actions so baseline and changed-file logic work
  correctly.
- Use `onlyChanged: true` to enable TurboSnap on larger projects.
- Use `zip: true` for very large Storybook uploads.
- Use `exitZeroOnChanges: false` only when the repo wants visual changes to fail
  the workflow until reviewed.

## Good default checklist

1. Confirm stories are deterministic.
2. Run visual tests locally when possible.
3. Review visual diffs story by story.
4. Accept only intentional changes as new baselines.
5. Mirror the same discipline in CI with Chromatic.
