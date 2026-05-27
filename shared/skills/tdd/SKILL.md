---
name: tdd
description: |
  Enforce and guide a strict Test-Driven Development (Red -> Green -> Refactor)
  workflow. Use this skill as a methodology overlay when implementing new
  functionality, fixing bugs, or refactoring code before editing production
  code.
---

# Skill: Test-Driven Development (TDD)

## Goal

Ensure every line of production code is justified by a failing test, and that
improvements are verified continuously. Prevent "test-after" shortcuts,
untested edge cases, and refactoring without a safety net.

## Use this / do not use this

- Adding a new feature, component, function, or API endpoint.
- Fixing a bug (write a regression test first).
- Refactoring existing code.
- Any prompt that includes "implement", "fix", "add", "refactor", or "change".

Do not use this skill as the main workflow for:

- findings-only QA
- browser investigation without code changes
- git-only tasks such as staging or committing

Use `debug-and-fix` when a web bug must be reproduced in a real browser before
the test and fix work begin.

## The TDD cycle (Red -> Green -> Refactor)

Follow these three steps for every micro-increment of behavior.
Never skip a step. Never write production code in the Red phase.

### 1. Red — Write a failing test

- Identify the smallest observable behavior you want to add.
- Write an automated test that asserts that behavior.
- Run the test suite. Confirm the new test fails for the **expected reason**.
- If the test passes immediately, suspect a bug in the test or existing code.

**Test choice heuristics:**
- Start with the "happy path" that teaches you the most about the interface.
- Then add edge cases: empty input, maximum values, error conditions,
  boundary states, null/undefined/None.
- Pick tests that drive the design; avoid tests that merely mirror
  implementation details.

**Good test properties:**
- One reason to fail per test (single concept).
- Descriptive name or description explaining the behavior, not the method.
- Setup → Execute → Assert → (Cleanup) structure.
- Fast: runs in milliseconds without network, database, or file I/O if possible.
- Isolated: no dependency on execution order or shared mutable state.

### 2. Green — Make it pass with minimal code

- Write the simplest production code that turns the test green.
- Hard-coded return values are acceptable temporarily.
- Do NOT add untested functionality. Do NOT premature-optimize.
- If you need to change an existing test to pass, stop and reassess:
  the test may be asserting the wrong thing.

### 3. Refactor — Clean up while staying green

- Improve names, remove duplication, extract functions, clarify intent.
- Apply the Boy Scout Rule: leave the code cleaner than you found it.
- Run the full test suite after every refactor. If it fails, revert and
  refactor in smaller steps.
- Ensure accessibility, performance, and style compliance during this phase.

## Anti-patterns to avoid

| Anti-pattern | Why it hurts | What to do instead |
|-------------|------------|-------------------|
| Writing tests after production code | Defeats design feedback; often skips edge cases | Always write the failing test first |
| Testing implementation details | Tests break during harmless refactors | Test behavior through public interfaces |
| Giant tests with many assertions | Hard to diagnose failures; violates isolation | Split into focused tests |
| No assertions / tautology tests | False confidence; does not verify behavior | Assert specific, meaningful outcomes |
| Mocking external libraries | Tests library, not your code | Mock boundaries (your own interfaces), not internals |
| Ignoring the refactor step | Accumulates technical debt | Dedicate time to cleanup after every green |
| Slow or flaky tests | Breaks the feedback loop | Keep unit tests fast; isolate non-determinism |
| Shared mutable test state | Brittle order-dependent failures | Reset state in setup or use factories |

## Bug-fix protocol

1. Reproduce the bug with a failing test (regression test).
2. Confirm the test fails on the current code.
3. Fix the bug with the minimal change.
4. Confirm the test passes.
5. Refactor if the fix introduced duplication or unclear logic.
6. Keep the regression test in the suite permanently.

## Integration with existing test levels

| Level | TDD role | Guidance |
|-------|----------|----------|
| Unit tests | Primary TDD vehicle | Red-Green-Refactor cycle; fast, isolated |
| Integration tests | Verify real boundaries | Add after unit TDD; ensure contracts hold |
| E2E / UI tests | Validate critical user paths | Write for high-value flows, not every micro-feature |
| Accessibility tests | Enforced during refactor phase | Run alongside unit tests; never regress scores |

## Test structure template

```
Describe: <behavior or feature>
  It: <specific condition or action>
    Setup: <prepare the world>
    Execute: <invoke the unit under test>
    Assert: <verify outcomes and side effects>
    Cleanup: <reset state if necessary>
```

## Commit discipline

- Commit on green after a meaningful increment (often after Refactor).
- Do not commit with failing tests.
- If you must shelve work, revert to the last green state.

## Final checks before finishing any task

- [ ] Every new behavior is covered by a test written before the production code.
- [ ] All tests pass (unit, integration, and relevant E2E).
- [ ] No existing tests were broken or disabled.
- [ ] Refactoring improved clarity without changing behavior.
- [ ] The diff contains only changes justified by tests.
