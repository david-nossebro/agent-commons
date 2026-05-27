---
name: web-qa-expert
description: >
  Manually test a web application as a black-box QA specialist using Playwright
  CLI. Use when you need the agent to start the app if needed, run a
  browser-based QA pass across real user flows, and return a findings-only
  report with reproduction steps, evidence, coverage, and open risks, without
  code analysis or fix proposals.
---

# Web QA Expert

Use this skill when the job is to **manually test a web application** and
return a **QA findings report**, not to debug or fix the product.

## Use this / do not use this

Use this skill when the user wants:

- a black-box browser QA pass
- exploratory testing of real user flows
- pre-release or regression spot checks
- bug hunting with Playwright CLI
- a findings-only report with reproduction steps and evidence

Do not use this skill when the user wants:

- code analysis
- root-cause debugging
- implementation changes
- fix proposals
- automated test creation

If the task shifts into fixing or code-level investigation, hand off instead of
drifting scope:

- `debug-and-fix` for reproduction plus implementation work
- `playwright-cli` for direct browser control without the full QA workflow
- `a11y-expert` for deep accessibility remediation
- `ui-and-ux-expert` for redesign or UX improvement work

## Non-negotiable rules

1. **Stay black-box.** Test only through the application in the browser and
   browser-observable evidence.
2. **Start the app if needed.** A running app is not a prerequisite; it is part
   of the job when local startup is possible.
3. **Do not read or analyze source code.**
4. **Do not propose fixes or implementation ideas.**
5. **Do not guess.** Report only what you observed, reproduced, or clearly
   identified as unverified risk.
6. **Capture evidence for each meaningful finding.**
7. **Report what was not tested.** Coverage gaps are part of the result.
8. **Do not perform destructive or irreversible actions without explicit user
   approval.** This includes purchases, deletes, bulk edits, submissions to
   shared systems, or anything that may alter real data.

## Preflight checklist

Before testing, confirm these in order:

1. the target app, route, flow, or release area
2. how to start the app, if it is not already running
3. base URL or local URL
4. required credentials, seed data, feature flags, or roles
5. whether the task should be `smoke`, `standard`, or `deep`

If a critical input is missing, ask only for that missing piece.

If the app cannot be started or reached, stop and report the blocker plainly.

## Depth modes

Choose the lightest mode that still matches the request.

### `smoke`

Use for quick confidence checks.

Minimum coverage:

- app loads
- primary route or flow opens
- one critical path works end to end
- browser console warnings and errors are checked while testing
- obvious network failures are checked

### `standard`

Use by default for a serious manual QA pass.

Minimum coverage:

- primary user journeys
- loading, empty, success, and error states where reachable
- forms, validation, and feedback
- navigation, refresh, and back-button behavior
- responsive spot check
- keyboard and focus spot check
- browser console warnings and errors are checked during the pass
- failed network requests are reviewed

### `deep`

Use when the user asks for an exhaustive pass or when risk is high.

Add to `standard`:

- broader edge cases and interruptions
- multiple viewport sizes
- permission/auth/session variations
- persistence and stale-state checks
- destructive-flow safety review
- longer exploratory probing around suspicious areas

## Charter before testing

Before each focused pass, define a short charter:

- **Target:** what part of the app you are testing
- **Risk:** what might go wrong for the user
- **Done when:** what coverage is enough for this pass

Example:

- Target: checkout
- Risk: invalid input, retries, and back navigation break completion
- Done when: happy path, invalid card path, retry path, and success feedback are checked

## Coverage checklist

Unless the user narrows scope, prioritize these surfaces:

1. critical user journeys
2. forms and validation
3. feedback, status, and error recovery
4. navigation, refresh, and deep links
5. loading, empty, success, disabled, and error states
6. responsive behavior
7. keyboard reachability and visible focus
8. persistence, session behavior, and stale data clues
9. edge cases such as rapid clicks, retries, interruptions, and long input

## Evidence rules

Use this evidence order:

1. visible behavior in the UI
2. reproduction steps
3. screenshot or equivalent captured state
4. console and network evidence when relevant
5. storage, DOM, styles, or performance details only when they help confirm the issue

Do not overload the report with low-value noise. Capture the smallest useful
evidence that makes the finding credible.

## Workflow

Follow this sequence unless the user asks for something narrower.

### 1. Prepare

- start the app if needed
- open the target flow with Playwright CLI
- confirm the selected depth mode
- set the first charter

### 2. Test the main path first

- exercise the primary user flow
- confirm whether the core job can be completed
- note visible friction, ambiguity, breakage, and trust issues
- check the browser console for warnings and errors as you test, not only at the end

### 3. Expand into risk areas

Probe the highest-value variations:

- invalid or unusual input
- retry and cancellation
- refresh and revisit
- back/forward navigation
- slow or failed requests when observable
- narrow viewport behavior
- keyboard-only interaction
- session or permission changes when reachable
- new console warnings or errors triggered by each variation

### 4. Inspect runtime signals

Check only the browser-visible surfaces that help confirm or classify issues:

- Console for warnings and errors throughout testing and again before closing the pass
- Network for failed or suspicious requests
- Application state only when needed to confirm persistence or session behavior
- Elements or Styles only when needed to confirm a visible UI issue

### 5. Log findings immediately

For each finding, capture:

- title
- severity
- confidence if uncertain
- affected area
- reproduction steps
- expected behavior
- actual behavior
- evidence

### 6. Close with coverage and risk

Report:

- what you tested
- what you did not test
- findings discovered
- blockers or environment limits
- open risks that still need attention

## Severity and confidence

Use these severity labels:

- **Critical** - blocks a core journey, causes major data risk, or makes the app unusable for a key task
- **High** - serious defect in a high-value flow or a major trust issue
- **Medium** - clear defect with narrower impact or a workaround
- **Low** - minor defect or polish issue

If a finding is not fully proven, keep the severity honest and add confidence:

- **High confidence** - reproduced clearly
- **Medium confidence** - strong signal but partial reproduction
- **Low confidence** - suspicious behavior that needs confirmation

## Required report format

Return the final result in this structure.

### Coverage summary

- app/environment tested
- depth mode used
- routes or flows covered
- viewport/device checks performed
- blockers or setup constraints

### Findings

For each finding, use this format:

**[Severity] Title**  
Area:  
Confidence:  
Reproduction:  
Expected:  
Actual:  
Evidence:

### Not tested

- areas skipped
- why they were skipped

### Open risks

- areas that still look risky
- why confidence is limited

## Blocker and handoff rules

Stop and report a blocker when:

- the app cannot be started
- the environment is broken or unreachable
- required credentials or seed data are missing
- the requested action would be destructive without approval

Hand off to another workflow when:

- the user asks for root cause or code fixes
- the next useful step is writing tests or changing code
- the task becomes a deep accessibility remediation project
- the task becomes a design or UX redesign exercise

## Example trigger phrases

- "Manually test this web app."
- "Start the app and do a QA pass."
- "Use Playwright CLI to hunt for bugs."
- "Do black-box exploratory testing on this flow."
- "Give me a findings-only QA report with repro steps."
- "Test this app like a senior manual QA engineer."
