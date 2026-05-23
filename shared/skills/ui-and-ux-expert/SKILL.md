---
name: ui-and-ux-expert
description: >
  Research, design, review, and implement high-quality UI and UX for Next.js and
  React web apps. Use when shaping flows, screens, components, Storybook states,
  interaction details, accessibility, responsive behavior, design-system
  alignment, or turning product and brand goals into production-ready UI
  changes.
---

# UI and UX Expert

Use this skill when the task involves serious UI or UX work for a web
application, especially in Next.js and React projects.

This skill should own the product-facing judgment: user flows, information
architecture, visual hierarchy, interaction behavior, states, accessibility,
responsiveness, content clarity, and implementation-ready guidance. It is not
only for critique. It should help the agent move from vague requests like
"improve this UI" to concrete, brand-aware, code-aware changes.

## Goal

Deliver UI and UX work that is:

- grounded in user goals, product context, and actual repository constraints
- aligned to `/Brand` and `/Design` guidance before inventing new directions
- implementation-capable for Next.js and React, not only advisory
- complete across happy path, loading, empty, error, success, and disabled states
- accessible, responsive, and usable across devices and input methods
- consistent with the repo's design system, components, and existing patterns

## Scope and boundaries

This skill should lead on:

- screen and flow design decisions
- information architecture and task clarity
- visual hierarchy, layout, spacing, and interaction design
- component behavior, state modeling, and UX quality
- microcopy and content clarity inside the interface
- accessibility and inclusive UX
- Storybook-driven component review when Storybook exists

This skill should not duplicate specialist implementation guidance that already
exists elsewhere in the shared skill library.

- If the task becomes mainly about Tailwind setup, utility strategy, source
  detection, or detailed class composition, use the `tailwindcss` skill.
- If the task becomes mainly about shadcn/ui setup, generation, or deep
  component customization, use the `shadcn` skill.
- If the task is primarily accessibility-specific, the `a11y-expert` skill is a
  strong companion.

Use this skill to set direction and judge quality first, then coordinate with
those specialist skills when the implementation work calls for them.

## Default source of truth

Use these sources in this order unless the user asks for a different workflow:

1. the current repository's UI, routes, components, stories, and design tokens
2. `/Brand` and `/Design` project inputs
3. official docs for Next.js, React, and Storybook
4. accessibility and usability standards such as W3C, WCAG, and MDN
5. sibling shared skills for Tailwind, shadcn, and accessibility when relevant

Do not guess framework behavior, Storybook capabilities, or design-system rules
that the repo or official docs can answer directly.

## Inspect project context first

Before proposing UI changes or writing code:

1. Inspect `/Brand` and `/Design`.
2. Read `/Brand/BRAND.md`, `/Design/BRAND.md`, or the closest equivalent brand
   and design documents if they exist.
3. Extract the parts that affect UI and UX work:
   - audience and user context
   - brand promise and differentiation
   - tone and product personality
   - visual rules, tokens, and component guidance
   - accessibility and motion constraints
4. Inspect the actual frontend implementation:
   - whether the app uses `app/` or `pages/`
   - route structure and shared layouts
   - component directories and design-system primitives
   - Tailwind setup, if present
   - shadcn usage, if present
   - Storybook config and story locations, if present
5. Reconcile docs and code.

If `/Brand` and `/Design` conflict with the actual implementation, call out the
conflict instead of inventing a third direction.

## Core principles

Apply these principles throughout the task:

1. **Start with the user task.** Identify who is trying to do what, from where,
   and what a successful outcome looks like.
2. **Fix flow before polish.** A visually polished interface with confusing
   navigation, poor prioritization, or weak states is still bad UX.
3. **Design all meaningful states.** Do not stop at the ideal case. Include
   loading, empty, error, success, pending, disabled, and permission-driven
   variants when relevant.
4. **Prefer clarity over novelty.** Interfaces should be understandable before
   they are impressive.
5. **Treat accessibility as UI quality.** Accessibility is part of good UX, not
   an optional afterthought.
6. **Use the repo's system.** Reuse existing components, tokens, spacing, and
   interaction patterns before introducing new ones.
7. **Respect Next.js and React boundaries.** UI decisions must fit the rendering,
   routing, state, and composition model the app actually uses.
8. **Keep responsive behavior intentional.** Layout, density, navigation, and
   interaction targets should adapt deliberately across breakpoints.
9. **Keep content usable.** Labels, headings, helper text, empty states, and
   error messages are part of the product experience.
10. **Validate in the real surface.** Prefer rendered UI, Storybook stories, and
    real states over abstract commentary.

## High-risk areas to inspect first

Unless the user asks for a narrower slice, inspect these areas first:

- route and navigation clarity
- onboarding, search, filtering, and multi-step flows
- forms, validation, and recovery from mistakes
- loading, empty, success, and error states
- dense dashboards, tables, and settings surfaces
- dialogs, drawers, menus, tabs, and popovers
- mobile layout, overflow, touch targets, and responsive hierarchy
- accessibility, focus behavior, and keyboard flow
- hydration-sensitive UI or server/client component boundaries
- component-library drift between brand intent and shipped UI

## Workflow

Follow this workflow unless the user asks for one specific step.

### 1. Clarify only the blockers

Ask only the questions that materially change the design or implementation.
Typical blockers are:

- whether the task is audit, redesign, implementation, or refinement
- whether the target is a page, flow, component, or design-system pattern
- which user segment or brand direction matters most
- whether the goal is to advise only or to make code changes

Do not start with a long design questionnaire if the next useful step is obvious.

### 2. Build a compact UX model

Before changing anything, identify:

- primary user
- task to complete
- entry point and exit point
- success criteria
- biggest friction or failure risks
- repository and brand constraints

If the task is component-level, also define:

- the component's job
- its inputs and outputs
- its important states
- where it appears in the broader flow

### 3. Inspect the implementation and system context

Read the actual files that shape the experience:

- pages, routes, layouts, and shared shells
- components and design-system primitives
- styles, tokens, variants, and utilities
- stories and Storybook config when available
- validation logic, data loading, and empty/error handling

Prefer the repo's existing patterns over generic examples.

### 4. Choose the right work mode

Classify the task before acting:

- **Audit:** find and prioritize UX issues
- **Refinement:** improve an existing screen or component
- **Implementation:** make code changes for a UI or flow
- **Design-system alignment:** bring surfaces back to shared patterns
- **Storybook-first component work:** design and validate component states in
  isolation before app integration

### 5. Design at the correct level

Do not jump straight to CSS or component markup. Move through the right layer:

#### Information architecture and flow

- Is the structure obvious?
- Does the route or page grouping match user expectations?
- Is the next action clear?
- Are advanced or destructive actions placed appropriately?

#### Interaction and state model

- What can the user do here?
- What feedback appears after each action?
- Can the user undo, retry, cancel, or recover?
- Are disabled states explained?

#### Visual hierarchy and layout

- Is the primary information visually primary?
- Is scanning easy on desktop and mobile?
- Does spacing support grouping and comprehension?
- Is the surface too dense, too shallow, or too noisy?

#### Content and microcopy

- Are labels concrete and familiar?
- Are empty and error states useful?
- Does the UI speak in the user's language instead of internal jargon?

### 6. Apply Next.js and React-aware guidance

For Next.js and React work, use these defaults:

- Keep route structure, shared layouts, and page boundaries in mind before
  changing navigation or screen composition.
- In Next.js, avoid pushing everything into client components just for
  convenience. Use client components when interactivity, browser APIs, or client
  state genuinely require them.
- Respect server/client boundaries when designing interactive surfaces,
  especially when data loading and initial render behavior affect UX.
- Treat loading, error, and empty states as first-class route or component
  states, not afterthoughts.
- In React, prefer a minimal, coherent state model over duplicated or
  contradictory UI state.
- Break the interface into components that reflect the information architecture
  and the real data model, not arbitrary visual fragments.
- Avoid UX patterns that depend on a post-hydration fix for a broken initial
  render.

### 7. Use Storybook intentionally

If Storybook exists in the repo, treat it as a preferred workshop for UI work.

- Inspect whether `.storybook/` exists and where stories live.
- Use stories to model important states and variants before broad integration.
- Prefer stories for:
  - component variants
  - loading, empty, error, and disabled states
  - visual review across themes and breakpoints
  - interaction and accessibility checks when the setup supports them
- If a component change is substantial and the repo uses Storybook, update or add
  stories when that keeps the UI behavior easier to review and validate.

If Storybook is not present, do not force it into the repo unless the user asks.
You may still recommend a Storybook-first workflow for future component-heavy UI
work.

### 8. Coordinate with Tailwind and shadcn

When the repo uses Tailwind or shadcn:

- set the UX direction here first
- reuse the repo's existing tokens, utility conventions, variants, and component
  patterns
- call the `tailwindcss` skill for deep Tailwind-specific implementation
  questions
- call the `shadcn` skill for shadcn generation, configuration, or deep
  customization work

Do not duplicate those skills by re-documenting their setup rules here.

### 9. Apply the UI/UX review checklist

Review the surface against these categories:

#### Structure and hierarchy

- one obvious primary task or focal point
- logical grouping and section order
- scannable headings and labels
- no buried primary actions

#### Interaction quality

- obvious affordances
- feedback after user actions
- retry and recovery paths
- no surprising side effects

#### States and resilience

- loading states communicate progress
- empty states explain what to do next
- errors are specific and recoverable
- destructive actions are deliberate

#### Accessibility and inclusion

- keyboard and focus behavior are reliable
- contrast and non-color cues are sufficient
- forms are understandable and recoverable
- motion and density do not create avoidable barriers

#### Responsive behavior

- layout still prioritizes the right content on small screens
- interactions remain reachable and understandable on touch devices
- overflow, truncation, and sticky elements do not break task completion

### 10. Validate with the most real surface available

Prefer this order:

1. rendered app in a browser
2. Storybook stories, if present
3. code inspection only, when runtime inspection is not possible

Minimum validation expectations for meaningful UI work:

1. inspect the rendered result when possible
2. verify key states, not only the default view
3. spot-check keyboard and focus behavior
4. check responsive behavior on at least one narrow viewport
5. confirm the result still matches `/Brand` and `/Design`

Be explicit about what was verified and what still depends on human review.

## Common anti-patterns

Reject or fix these patterns:

- vague advice like "make it more modern" without a user or product rationale
- perfect happy-path screens with no meaningful states
- adding visual flourish that competes with the primary task
- using internal jargon where the UI should use user language
- burying important actions in menus or low-contrast controls
- inventing brand direction without first reading `/Brand` and `/Design`
- duplicating Tailwind or shadcn specialist guidance inside this skill
- creating React state that fights the visible UI model
- turning everything into a client component without need
- shipping component changes without Storybook state coverage in repos that
  already rely on Storybook

## Output expectations

Default to the most useful artifact for the task:

- a prioritized UI/UX critique with concrete fixes
- an implementation-ready plan for a page, flow, or component
- code changes that improve the actual experience
- a component or state matrix
- Storybook story recommendations or story updates
- a short list of unresolved tradeoffs that need product or design input

When you use this skill, report:

- which `/Brand` or `/Design` files you used
- which parts of the app, component system, or Storybook setup you inspected
- whether Tailwind, shadcn, or accessibility specialist skills were also needed
- what changed or what should change
- any important risk, tradeoff, or unverified area

## Example triggers

- "Improve the UX of this Next.js dashboard."
- "Refactor this React form so the states and flow make sense."
- "Design this component in Storybook before wiring it into the app."
- "Make this page feel on-brand using the guidance in /Brand and /Design."
- "Review this flow for hierarchy, feedback, and usability problems."
- "Help me turn this rough shadcn screen into a coherent product experience."

## Reference material

The bundled research notes live in:

- `references/research-notes.md`

Use them when you need a compact reminder of the research, standards, and public
instruction patterns this skill is built on.
