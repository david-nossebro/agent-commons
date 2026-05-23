---
name: optimize-nextjs-code-for-ai
description: >
  Restructure or author Next.js code so it is easier for AI agents to understand,
  change, and maintain. Use when designing or refactoring App Router web code
  for clarity, explicit boundaries, strong types, predictable conventions, and
  fast verification.
---

# Optimize Next.js Code for AI

Use this skill when the task is to make a Next.js codebase easier for AI coding
agents to work in safely and effectively.

This skill is for real implementation judgment, not generic advice. It should
help the agent turn fuzzy goals like "make this code easier for AI to maintain"
into concrete structural improvements that reduce ambiguity, shrink context
cost, and make verification straightforward.

## Goal

Deliver code that is:

- easy for an agent to understand by reading a small number of files
- explicit about data flow, ownership, and boundaries
- strongly typed and schema-backed where contracts matter
- aligned with Next.js App Router conventions instead of custom routing patterns
- organized around reusable local patterns instead of one-off abstractions
- quick to verify with existing type checks, lint rules, tests, and real UI
  feedback

## When to use this skill

Use this skill when the user wants to:

- refactor a Next.js codebase so AI tools can work in it more reliably
- introduce conventions that reduce ambiguity for future AI-assisted work
- break up large or confusing files into clearer modules
- make server/client boundaries, route structure, or data contracts more obvious
- improve naming, typing, schemas, tests, or repo instructions to support AI
- create or tighten project guidance that helps agents avoid repeating mistakes

Do not use this skill when the task is mainly about visual design, accessibility,
copywriting, or framework setup. Pair with specialist skills for those areas.

## Why this works

The strongest patterns across vendor guidance and successful AI-friendly repos
are consistent:

- smaller, better-bounded files preserve context quality
- descriptive names reduce model ambiguity
- explicit contracts beat hidden behavior
- repo-local instructions outperform guesswork
- deterministic verification loops make AI output trustworthy

Treat context as a budget. Every unclear name, overloaded file, or implicit side
effect forces the agent to spend more context just to understand what it is
touching.

## Default sources of truth

Inspect these before changing structure:

1. root and nested `AGENTS.md`, `CLAUDE.md`, and `.github/copilot-instructions.md`
2. `README*`, `docs/**`, and contributor docs
3. `package.json`, `tsconfig.json`, `next.config.*`, lint and test config
4. `app/**`, shared components, hooks, services, schemas, and data-access layers
5. existing tests, Storybook stories, and route-level loading or error files

Do not invent a new architecture if the repo already has a coherent one. Make
the current system easier to understand first.

## Core principles

### 1. Keep files small and single-purpose

Bias toward files that do one job well:

- route files should define route behavior, not hold every helper inline
- components should mainly express UI composition
- hooks should own reusable client behavior
- services and data utilities should own business and fetch logic
- schemas and types should live in predictable locations

When a file is difficult to summarize in one sentence, it probably contains too
many responsibilities. Split by behavior, not by arbitrary technical layers.

### 2. Make names carry meaning

Prefer names that tell the agent what a thing is and how it is used:

- `fetchUserById` instead of `getData`
- `InvoiceLineItemRow` instead of `Row`
- `useAuthenticatedUser` instead of `useUserData`
- `billing-settings-form.tsx` instead of `form.tsx`

Use consistent suffixes and prefixes so sibling patterns are easy to discover:

- `use*` for hooks
- `*Schema` for Zod schemas
- `*Service` for business logic
- `*Repository` or `*Repo` for persistence access
- `*.test.ts(x)` or `*.spec.ts(x)` for tests

### 3. Prefer explicit data flow over hidden behavior

Make it obvious:

- where data comes from
- where it is validated
- which layer transforms it
- which component receives it
- which action mutates it

Favor explicit props, typed function parameters, and named return values over
magical context, sprawling globals, or opaque helper chains.

If a reader has to jump across many files to learn what a component needs, the
structure is too implicit.

### 4. Keep contracts typed and machine-readable

In Next.js and TypeScript projects:

- avoid `any`
- prefer specific types or `unknown` plus narrowing
- use Zod or equivalent schema validation for external input and important
  domain models
- infer types from schemas where practical
- enable and respect strict TypeScript settings already present in the repo
- prefer typed route and environment features when the project uses them

Give the compiler and validators enough information to catch wrong assumptions
before the agent ships them.

### 5. Respect Next.js boundaries

Use the framework's conventions as communication:

- keep route entrypoints in `page.tsx`, `layout.tsx`, `route.ts`,
  `loading.tsx`, and `error.tsx`
- colocate private helpers in `_components/`, `_lib/`, or other existing
  non-routable folders
- keep Server Components server-focused and Client Components interactive
- avoid mixing heavy business logic into presentation files when a service or
  helper would make the boundary clearer
- make async server data dependencies obvious at the route or feature boundary

Do not hide App Router intent behind custom folder schemes unless the repo
already depends on them.

### 6. Reuse existing patterns before creating new ones

Before introducing a helper, abstraction, or folder:

1. find the closest working pattern in the repo
2. follow it when it is still sound
3. extract shared logic only when the duplication is real and the name is clear

AI performs better when the repo has a small set of repeated shapes. Novelty has
to earn its place.

### 7. Make recurring rules explicit

If a pattern matters across the repo, do not leave it implicit:

- encode durable guidance in `AGENTS.md`, `CLAUDE.md`, or the repo's equivalent
- document non-obvious build, test, and validation commands
- record unusual architecture rules or feature-specific gotchas where future
  agents will actually read them

Successful AI-heavy teams do not rely on memory alone. They turn repeated
judgment into local instructions.

### 8. Optimize for local reasoning

A good AI-friendly module can be understood from:

- its file name
- its exported surface
- its nearby tests or stories
- one or two adjacent helpers

Reduce the number of files an agent must load just to answer basic questions.
Use barrel exports only when they clarify the public surface instead of hiding
ownership.

### 9. Make verification cheap and routine

Prefer structures that are easy to prove correct:

- colocate tests with the behavior they exercise when that matches repo norms
- keep side effects near the code that triggers them
- separate pure transforms from I/O where practical
- preserve or add schemas, types, and assertions that fail loudly
- use existing lint, typecheck, test, and visual checks instead of manual trust

If a change cannot be validated quickly, it is probably too broad or too opaque.

## Next.js-specific guidance

For App Router projects, push toward these shapes unless the repo has an
intentional alternative:

### Route segments

- keep each route segment easy to scan
- extract large page-specific pieces into colocated private components
- use `loading.tsx` and `error.tsx` for route-level states instead of burying
  everything in one component

### Server and client responsibilities

- fetch server data in server-owned code when possible
- pass explicit, typed props into client components
- keep `"use client"` files focused on interactivity, browser APIs, and local UI
  state
- avoid dragging server-only dependencies into client trees

### Data contracts

- validate external data at the boundary
- centralize fetch and transform logic when multiple routes need the same rules
- keep mutation paths obvious: action, validation, service, persistence, UI

### Feature-local organization

A strong pattern is:

```text
app/
  dashboard/
    page.tsx
    loading.tsx
    error.tsx
    _components/
      stats-card.tsx
      revenue-chart.tsx
    _lib/
      get-dashboard-data.ts
      dashboard-schema.ts
```

This keeps route intent, private UI, and private logic close enough that an
agent can reason locally.

## Workflow

Follow this sequence unless the user asks for a narrower task.

### 1. Inspect before refactoring

Read enough of the repo to answer:

- what the current architecture already is
- where the most confusing or overloaded surfaces are
- which naming and folder conventions already exist
- how validation and testing currently work
- whether repo-local agent instructions already describe preferred patterns

### 2. Identify the main AI-friction points

Look for:

- files that mix routing, fetching, validation, and rendering
- vague names like `utils`, `helpers`, `data`, `handleThing`
- hidden dependencies through global state or broad context use
- repeated ad hoc data transformations
- untyped inputs or `any`-heavy flows
- route segments with unclear server/client ownership
- logic with no nearby test or schema coverage

### 3. Choose the smallest structural fix that helps

Prefer targeted improvements such as:

- extract a service from a bloated page or route handler
- move validation into a named schema
- rename a vague helper to reflect domain intent
- split a mixed server/client file at the actual boundary
- colocate page-private helpers next to the route they support
- add or tighten tests around the newly clarified behavior

Prefer a series of small, reviewable changes over a sweeping rewrite when both
can reach the goal.

Do not rewrite large parts of the app just to make the structure look cleaner.

### 4. Preserve explicitness while editing

As you change code:

- keep imports and exports predictable
- avoid broad utility dumping grounds
- keep error handling visible
- surface assumptions in types, schemas, and function signatures
- favor direct control flow over clever indirection

### 5. Validate with the repo's existing checks

Run the relevant commands the repo already uses for:

- linting
- type checking
- unit or integration tests
- build verification
- visual or browser checks when UI behavior changed

Use failures as feedback on clarity, not only correctness.

## What to avoid

Do not make the codebase worse for AI by:

- creating giant shared utility files
- introducing abstractions with weak or generic names
- hiding essential logic inside custom hooks without a clear contract
- leaning on `any`, unchecked JSON, or wide untyped objects
- mixing unrelated responsibilities into route files
- adding comments that restate the code instead of clarifying intent
- inventing new architecture when existing patterns already work

## Output expectations

When using this skill, report:

- the main AI-friction points you found
- the structural decisions you made and why they improve local reasoning
- which Next.js boundaries or conventions you reinforced
- how contracts, naming, or validation became more explicit
- which existing checks you used to confirm the result

## Example triggers

- "Refactor this Next.js feature so an AI agent can maintain it more easily"
- "Make our App Router code more AI-friendly"
- "Clean up this page so Copilot and Claude can reason about it better"
- "What conventions should we use so AI tools stop getting lost in this repo?"
- "Restructure this route and service layer for AI-assisted development"
