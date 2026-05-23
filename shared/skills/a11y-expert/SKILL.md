---
name: a11y-expert
description: >
  Research, audit, design, and implement web accessibility improvements with a
  WCAG 2.2 AA baseline. Use when reviewing UI, fixing accessibility issues,
  building interactive components, improving forms, focus, keyboard support,
  semantics, ARIA usage, color contrast, motion, media, or accessibility
  testing workflows.
---

# A11y Expert

Use this skill when the task involves accessibility analysis, remediation,
component design, or shipping guidance for web UI.

This skill is optimized for practical engineering work. It should help the
agent move from vague accessibility concerns to concrete, standards-grounded
changes that improve the real user experience for keyboard users, screen reader
users, low-vision users, users with cognitive disabilities, and users affected
by motion, zoom, device, or situational constraints.

## Goal

Deliver accessibility work that is:

- grounded in WCAG 2.2 AA and real assistive-technology usage
- biased toward semantic HTML before ARIA
- explicit about user impact, not only rule compliance
- implementation-ready, with concrete fixes and testing steps
- honest about what can be automated and what needs human judgment

## Core principles

Apply these principles throughout the task:

1. **Start with semantics.** Prefer native HTML elements and built-in browser
   behavior before custom widgets or ARIA.
2. **Treat WCAG 2.2 AA as the default bar.** Escalate only when the user asks
   for AAA or a specific policy target.
3. **Keyboard access is non-negotiable.** All interactive behavior must be
   operable without a mouse and without traps.
4. **Focus must stay visible and logical.** Users need a reliable focus order,
   visible focus indication, and deliberate focus management for dialogs,
   menus, and route changes.
5. **Name, role, and state must be exposed.** Interactive controls need
   accurate accessible names, roles, values, and descriptions where needed.
6. **Do not use ARIA as a patch for poor structure.** No ARIA is better than
   bad ARIA. Use it to enhance semantics only when native HTML is insufficient.
7. **Do not rely on color alone.** Color can reinforce meaning, but it must not
   be the only signal for links, errors, status, or selection.
8. **Prefer resilient patterns over clever ones.** Accessible code should keep
   working under zoom, larger text, reduced motion, high contrast, and
   different input methods.
9. **Separate automation from judgment.** Tools can catch many issues, but they
   cannot certify accessibility alone.

## Default source of truth

Use these sources as the baseline when the task needs standards or patterns:

- WCAG 2.2 and WAI supporting material for principles and success criteria
- WAI ARIA Authoring Practices Guide for custom widget patterns and keyboard
  behavior
- MDN accessibility guidance for platform-aligned implementation details
- WebAIM guidance for practical interpretation of contrast, forms, and testing

If the task depends on framework-specific accessibility behavior, read the
framework's current docs too. Do not guess.

## High-risk areas to inspect first

Unless the user asks for a narrower slice, inspect these areas first:

- page landmarks, heading hierarchy, and document structure
- keyboard access, tab order, and focus visibility
- buttons, links, and other interactive controls
- forms, labels, grouping, validation, and error messaging
- dialogs, popovers, menus, tabs, accordions, and other custom widgets
- images, icons, SVGs, and alternative text
- contrast, non-text contrast, and color-only meaning
- dynamic status updates, loading states, and announcements
- tables, lists, and data visualization
- video, audio, captions, transcripts, and autoplay behavior
- zoom, reflow, reduced motion, and touch target concerns

## Workflow

Follow this workflow unless the user asks for one specific step.

### 1. Clarify the task only where needed

If the request is underspecified, ask only the questions that change the work.
Typical blockers are:

- whether the goal is audit, implementation, remediation, or policy guidance
- target surface: page, flow, component, or whole app
- required compliance target if different from WCAG 2.2 AA
- whether the agent should only report issues or also fix them

Do not ask broad accessibility questionnaires if the next useful step is
obvious.

### 2. Inspect the real implementation

Before proposing fixes:

1. Identify the actual UI surfaces involved.
2. Read the relevant templates, components, styles, and validation logic.
3. If the app can run locally, inspect the rendered experience in a browser.
4. Look for existing design-system or component-library patterns before adding
   new abstractions.

When reviewing a component, build a compact accessibility model:

- what it is
- who interacts with it
- what semantics it should expose
- how it should behave with keyboard only
- what announcements or descriptions are needed
- which WCAG criteria are most relevant

### 3. Prefer native patterns first

When choosing an implementation:

- use `<button>` for actions
- use `<a>` for navigation
- use `<label>` tied to form controls
- use `<fieldset>` and `<legend>` for grouped choices when a shared label is
  needed
- use semantic headings and lists for document structure
- use native dialog, details, and input behavior when it truly fits the product

Only move to custom ARIA widgets when the interaction genuinely requires it.

### 4. Apply the accessibility review checklist

Review and fix against these categories.

#### Structure and semantics

- Ensure one sensible page-level heading and logical heading order.
- Use landmarks such as `header`, `main`, `nav`, `aside`, and `footer` or
  equivalent landmark roles when needed.
- Ensure screen reader reading order matches visual and DOM intent.
- Avoid clickable `div` and `span` elements when a native control exists.

#### Keyboard and focus

- Every interactive element must be reachable and operable by keyboard.
- Visible focus indicators must remain strong in all themes and states.
- Focus order must follow meaning, not CSS positioning tricks.
- No keyboard traps.
- When opening overlays, move focus intentionally and restore it on close.
- On client-side route or major content changes, ensure users can discover the
  new context quickly.

#### Accessible names, roles, and descriptions

- Every control must have a clear accessible name.
- Icon-only buttons need an explicit accessible name.
- Inputs need labels, not placeholder-only labeling.
- Helper text and validation text should be programmatically associated when
  necessary.
- Expose expanded, selected, pressed, checked, current, busy, invalid, and
  similar states accurately.

#### Forms and errors

- Use explicit labels and unique `id` associations or proper label wrapping.
- Use `required` and supporting text consistently; do not rely on an asterisk
  alone.
- Group related radios and checkboxes with `fieldset` and `legend` when a group
  label matters.
- Make errors specific, adjacent, and easy to recover from.
- Keep validation messaging available to assistive tech with correct
  relationships and live announcements when appropriate.
- Avoid interaction patterns that trigger unexpected navigation, such as jump
  menus on selection change.

#### Visual design and perception

- Meet at least 4.5:1 contrast for normal text and 3:1 for large text.
- Meet 3:1 non-text contrast for component boundaries, icons, and state cues
  that users must perceive.
- Do not communicate links, errors, selection, or status by color alone.
- Respect text resizing, zoom, and reflow.
- Do not block user scaling.

#### Motion, timing, and cognitive load

- Respect reduced-motion preferences.
- Avoid flashing and seizure-risk patterns.
- Avoid auto-advancing or disappearing content that users cannot control.
- Keep instructions, labels, and error recovery plain and specific.
- Prefer predictable interactions over hidden shortcuts or surprising state
  changes.

#### Images, media, and non-text content

- Decorative images should be ignored by assistive tech.
- Informative images need equivalent alt text.
- Complex graphics may need surrounding explanation or a longer text
  alternative.
- Audio and video need captions, transcripts, or both depending on the content.
- Avoid autoplay when it interferes with comprehension or screen reader use.

#### Dynamic UI and announcements

- Loading, saving, success, and error states should be perceivable.
- Use live regions sparingly and intentionally.
- Prefer stable DOM and predictable updates over constant re-render churn.
- Ensure modal and composite widgets expose the right semantics and keyboard
  behavior.

### 5. Use ARIA carefully

If native HTML is not enough:

1. Pick the closest WAI ARIA Authoring Practices pattern.
2. Implement the full pattern, not only the role.
3. Include the expected keyboard behavior.
4. Keep states and properties synchronized with the UI.
5. Verify the accessible name and reading behavior still make sense.

Do not invent partial ARIA widgets with ad hoc keyboard rules unless the
product has a strong reason and the behavior is specified clearly.

### 6. Validate with both tools and manual checks

Use automation to find issues quickly, then layer manual checks.

Minimum validation passes:

1. automated accessibility audit where available
2. keyboard-only walkthrough
3. focus visibility and focus order check
4. screen-reader-oriented DOM and naming review
5. zoom and reflow spot check
6. reduced-motion and color/contrast review for affected UI

Be explicit that automated tools are incomplete. If something cannot be proven
without human testing, say so.

## Implementation guidance by problem type

### If the task is an audit

Produce prioritized findings with:

- severity and likely user impact
- where the issue occurs
- why it is a problem
- the relevant WCAG criterion when useful
- the concrete fix direction

Prefer a concise table or tightly structured list over long prose.

### If the task is remediation

Fix the root cause, not only the symptom. Examples:

- replace non-semantic click targets with proper controls
- fix labeling and descriptions instead of adding vague ARIA labels everywhere
- repair focus management instead of hiding outlines
- simplify custom widgets instead of layering more ARIA onto broken behavior

### If the task is new component design

Define before implementation:

- semantic model
- interaction model
- keyboard map
- focus entry and exit behavior
- accessible names and state exposure
- empty, loading, error, and disabled states

If an established APG pattern exists, use it as the baseline.

## Common anti-patterns

Watch for and remove these:

- clickable non-button elements without full keyboard support
- `outline: none` without an equally visible replacement
- placeholder text used as the only label
- custom selects, menus, or comboboxes without full ARIA pattern support
- broken heading hierarchy used only for styling
- empty buttons or links
- repeated "click here" or ambiguous link text
- icon-only controls with no accessible name
- ARIA attributes that do not match the actual behavior
- live regions that announce too much or fire repeatedly
- disabled low-contrast states that make content unreadable

## Output expectations

Default to the most useful artifact for the task:

- an issue list with severity, user impact, and fixes
- code changes that improve semantics, focus, labels, and keyboard behavior
- an accessibility review of a component or page
- a concise test checklist for the affected flow
- a short note on what still needs manual verification

Keep outputs concrete. Prefer "replace this div with a button and wire
aria-expanded to the panel state" over "improve accessibility."

## Example trigger phrases

- "Audit this page for accessibility."
- "Fix keyboard navigation in this menu."
- "Make this form accessible."
- "Review this modal against WCAG."
- "Help me build an accessible tabs component."
- "Why is this custom select bad for screen readers?"
- "Check contrast, focus, and labels before we ship."

## Reference material

The bundled research notes live in:

- `references/research-notes.md`

Use them when you need a compact refresher on the standards and implementation
guidance this skill is built around.
