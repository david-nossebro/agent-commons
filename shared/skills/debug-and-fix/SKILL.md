---
name: debug-and-fix
description: >
  Debug and fix web application issues with a browser-first, test-first workflow.
  Use when reproducing bugs in a running app with Playwright CLI, writing a
  failing regression test before changing code, analyzing root cause, planning
  the fix, implementing it, and verifying with automated tests plus a final
  manual browser check.
---

# Debug and Fix

Use this skill when the task is to investigate, debug, and fix a bug in a web
application without guessing.

This skill enforces a disciplined bugfix workflow:

1. reproduce the issue in a real running app
2. inspect the failure with Playwright CLI
3. write a failing automated test that proves the bug
4. analyze the root cause and choose the best fix
5. make a brief implementation plan
6. implement the fix
7. verify with tests and a final manual browser check

Treat this as a TDD-style bugfix loop for real web applications. Do not jump
straight to code changes because the bug "seems obvious".

## Goal

Deliver bug fixes that are:

- proven by real reproduction, not assumption
- locked down by a failing regression test before the fix
- aimed at the root cause, not a symptom patch
- implemented with a deliberate plan instead of trial-and-error edits
- verified by both automated tests and manual browser confirmation

## When to use this skill

Use this skill when the user wants to:

- debug a broken UI, flow, integration, or browser behavior
- fix a regression in a web application
- investigate console, network, rendering, state, or interaction issues
- diagnose a bug that needs both browser inspection and code changes
- follow a TDD or regression-test-first workflow for bugfixes

Do not use this skill when the task is only high-level brainstorming, only code
review, or only writing tests without debugging a real issue.

## Companion skills and boundaries

- Use `playwright-cli` as the browser-control layer inside this workflow.
- Use `tdd` as the general discipline for code changes, but keep this skill in
  charge when the task starts with a real browser bug.
- Use `web-qa-expert` instead when the task is findings-only QA with no fix work.
- Do not stop at reproduction and inspection; this skill owns the fix path too.

## Non-negotiable principles

Apply these principles throughout the task:

1. **Reproduce before editing.** Start the application and make the issue happen
   in the real browser before proposing a fix.
2. **Use Playwright CLI as the primary runtime evidence source.** Inspect
   console output, network requests, DOM state, styles, storage, and performance
   traces when relevant.
3. **Write the failing test before the fix.** For bugfix work, the regression
   test is the "red" step in red-green-refactor.
4. **Prefer the lowest reliable test that proves the behavior.** Use the
   smallest test level that can capture the bug without losing confidence.
5. **Fix the cause, not the smoke.** Explain what is wrong in the system, not
   only what visible symptom appeared.
6. **Plan before changing code.** Once the root cause is clear, outline the
   intended fix, affected files, and verification path.
7. **Verify twice.** First with automated tests, then with a final manual check
   in Playwright CLI.
8. **Do not silently skip hard steps.** If the app cannot be started, the bug
   cannot be reproduced, or the codebase lacks a test seam, solve that problem
   or clearly surface the blocker instead of guessing.

## Required inputs and assumptions

Before starting, gather only what you need:

- the bug report or failing behavior
- the expected behavior
- the app start command and test command from repo docs or config
- any route, page, credentials, seed data, or feature flag needed to reproduce

If a critical reproduction detail is missing, ask only for the missing piece.

## Workflow

Follow this workflow in order unless the user explicitly asks for a narrower
slice.

### 1. Clarify the bug and success criteria

Establish:

- what is broken
- what should happen instead
- where it happens
- how the user knows the issue is fixed

Turn vague bug reports into a concrete reproduction target.

### 2. Start the application and reproduce the issue

Use the repo's existing run commands. Do not invent new tooling if the project
already has a standard way to start the app.

Then reproduce the issue in the running application with Playwright CLI:

- navigate to the affected route or flow
- perform the real user actions
- confirm the actual broken behavior
- capture the smallest useful evidence

Inspect the surfaces that match the bug:

- **Console** for runtime errors, warnings, stack traces, and logs
- **Network** for failed requests, payload mismatches, caching, auth, and timing
- **Elements and Styles** for DOM, CSS, visibility, layout, and state clues
- **Application** for storage, cookies, and client-side state
- **Performance** when the bug is timing-sensitive, janky, or race-condition-like

Do not move on until the issue is actually reproduced or a real blocker is
identified.

### 3. State the observed failure precisely

Before touching code, summarize the reproduction in concrete terms:

- exact steps
- expected result
- actual result
- evidence from Playwright CLI
- likely boundary where the failure occurs

This summary should be tight enough to guide a test.

### 4. Write a failing regression test

Add a test that fails because of the reproduced bug before implementing the fix.

Guidelines:

- use the existing test framework and project conventions
- choose the narrowest test level that still proves the real behavior
- prefer a deterministic test over a flaky end-to-end script when a lower-level
  test can express the bug
- if the bug is only visible end to end, write the end-to-end regression test
- name the test after the user-visible behavior, not the implementation detail

The key rule: the new test must fail before the fix and pass after it.

If the current code structure makes testing difficult, improve the test seam in a
minimal, behavior-safe way rather than skipping the test.

### 5. Analyze the root cause

Use the failing test and the browser evidence to trace the problem to its source.

Read the smallest relevant code path and answer:

- where does the wrong behavior start?
- what assumption is false?
- is this a data bug, UI state bug, timing bug, contract bug, styling bug, or
  integration bug?
- what are the plausible fix options?
- which option is the most correct, least risky, and easiest to verify?

Do not treat the first plausible explanation as proven. Make sure it matches both
the test failure and the browser evidence.

### 6. Make a brief implementation plan

Before editing code, state:

- root cause
- files or modules to change
- the chosen fix strategy
- any important edge cases
- how verification will prove the fix

Keep the plan concise but explicit enough to avoid aimless edits.

### 7. Implement the fix

Make the smallest complete change that resolves the real cause of the bug.

As you implement:

- preserve existing intended behavior
- avoid broad catch-all fallbacks that hide errors
- refactor only as much as needed to support a clean fix
- keep the new regression test aligned with the intended behavior

### 8. Verify with automated tests

Run the new test and confirm it now passes.

Then run the relevant existing test suite needed to show the fix did not break
nearby behavior. When project conventions call for it, run the broader standard
test or validation command as well.

Do not declare success while the newly added regression test is still failing or
untested.

### 9. Verify manually in Playwright CLI

Return to the running application and repeat the original reproduction steps.

Confirm:

- the original bug no longer occurs
- the user-visible behavior now matches expectations
- no obvious related regressions appear in console, network, or UI state

Manual browser verification is required even after tests pass.

### 10. Report the fix clearly

When finishing, summarize:

- how the bug was reproduced
- the root cause
- the failing test that was added
- what code changed
- which automated checks passed
- how the manual Playwright CLI verification confirmed the fix

## Quality bar for strong bugfixes

A strong result from this skill has all of the following:

- reproducible before the fix
- at least one regression test that failed first
- a root-cause explanation, not just a patch description
- a fix plan before implementation
- passing automated verification
- successful manual browser verification after the fix

If any one of these is missing, the work is incomplete unless the user explicitly
changes the scope.

## Example trigger phrases

This skill should activate for requests like:

- "debug and fix this bug"
- "reproduce this issue and add a regression test before fixing it"
- "use Playwright CLI to diagnose why this flow is broken"
- "follow a TDD workflow to fix this web app issue"
- "investigate the bug in the running app, then implement a verified fix"
