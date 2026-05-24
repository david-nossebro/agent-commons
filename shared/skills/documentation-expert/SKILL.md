---
name: documentation-expert
description: >
  Research, design, write, and improve project documentation so it stays simple,
  clean, correct, concise, and easy to understand while still covering the
  necessary information. Use when creating or refining READMEs, docs folders,
  architecture docs, onboarding guides, API or workflow docs, and when deciding
  whether Mermaid diagrams should explain architecture, data flow, or data
  structures.
---

# Documentation Expert

Use this skill when the task is to create, improve, structure, or review project
documentation without bloating it.

This skill is optimized for practical documentation work. It should help the
agent turn vague requests like "improve the docs" or "document this system" into
clear, code-grounded documentation that readers can trust and navigate quickly.

## Goal

Deliver documentation that is:

- simple enough to read quickly
- complete enough to answer the likely questions
- correct against the current code and configuration
- organized by reader need instead of writer convenience
- easy to skim, search, and maintain
- selective about examples and diagrams
- explicit about architecture, flows, and data structures when prose alone is
  not the clearest tool

## When to use this skill

Use this skill when the user wants to:

- create or improve a `README`, `docs/` content, onboarding guide, or runbook
- document a feature, service, API, workflow, or architecture
- restructure project docs so they are easier to navigate and maintain
- add missing documentation around setup, usage, deployment, or troubleshooting
- review docs for correctness, clarity, completeness, or duplication
- decide whether to add Mermaid diagrams and which diagram type fits best
- create concise developer-facing instructions tied closely to the codebase

Do not use this skill when the task is mainly marketing copy, brand voice work,
or UI text polish. Pair with a copywriting or product-writing skill for that.

## Non-negotiable principles

Apply these principles throughout the task:

1. **Truth over polish.** Incorrect documentation is worse than missing
   documentation. Verify claims against the code, config, scripts, and current
   behavior.
2. **Write for the reader's task.** Organize content around what the reader is
   trying to do, learn, look up, or understand.
3. **Keep it skimmable.** Use informative headings, short paragraphs, tight
   lists, and examples that earn their space.
4. **Choose the smallest useful doc.** Do not create a large document when a
   short section, table, or targeted guide is enough.
5. **One source of truth per topic.** Avoid duplicate instructions spread across
   multiple files unless each file has a clearly different scope.
6. **Keep docs close to the code they describe.** Prefer repo-local
   documentation and update it when behavior, commands, or interfaces change.
7. **Separate doc types on purpose.** Do not mix tutorial, how-to, reference,
   and explanation content into one confusing page when separate sections would
   be clearer.
8. **Use diagrams selectively.** Add Mermaid only when it clarifies structure,
   sequence, or relationships better than prose, a table, or a small example.
9. **Optimize for maintenance.** Prefer stable wording, predictable structure,
   and diagrams that can be updated as text.

## Default sources of truth

Inspect the real project before writing or editing docs:

1. `README*`, `docs/**`, and contributor documentation
2. `AGENTS.md`, `CLAUDE.md`, `.github/copilot-instructions.md`, and similar
   repo-local guidance
3. build, run, lint, test, and deployment config such as `package.json`,
   `pyproject.toml`, `Makefile`, CI workflows, Docker files, and env examples
4. the relevant source code, schemas, API contracts, tests, and examples
5. scripts or commands the docs tell users to run

Do not document behavior from memory when the repository can answer it.

## Documentation model

When shaping docs, classify the content before writing:

- **Tutorial:** helps a reader learn by doing
- **How-to guide:** helps a reader accomplish a specific task
- **Reference:** gives factual lookup information
- **Explanation:** helps a reader understand why something works the way it does

Use the smallest mix that solves the problem. If one page tries to do all four
jobs at once, split or reorganize it.

## Mermaid guidance

Use Mermaid when the diagram will materially reduce confusion.

### Good uses for Mermaid

- **Flowchart:** system architecture, branching logic, processing pipelines,
  decision paths
- **Sequence diagram:** request lifecycles, event flows, service interactions,
  async handoffs
- **Entity relationship diagram:** data models, storage relationships,
  ownership between records
- **Class diagram:** code structures, key domain objects, inheritance or
  composition relationships
- **State diagram:** state transitions, workflow status changes, lifecycle rules
- **Journey diagram:** user journeys or operational handoffs across roles

### Do not use Mermaid when

- a short paragraph would be clearer
- a table communicates the information more directly
- the diagram would be too large or dense to scan
- the relationships are speculative or not grounded in the code
- the same diagram would be copied into several places

### Diagram rules

When you do add Mermaid:

1. Keep the scope tight. One diagram should explain one concept well.
2. Use real domain terms and file or service names where helpful.
3. Prefer top-down clarity over exhaustiveness.
4. Add one or two sentences before or after the diagram explaining how to read
   it and what it omits.
5. Keep diagrams text-maintainable. Avoid decorative complexity.
6. Update or remove diagrams when the code changes and the picture is no longer
   true.

## Workflow

Follow this sequence unless the user asks for a narrower task.

### 1. Identify the reader and the job to be done

Establish:

- who the documentation is for
- what they are trying to do or understand
- what knowledge they likely already have
- what success looks like after reading

Do not write generic docs for "everyone" when the real audience is narrower.

### 2. Inspect the existing docs and codebase

Before changing documentation:

1. read the current relevant docs
2. inspect the implementation they describe
3. find the real commands, paths, APIs, and configuration
4. note duplication, drift, missing steps, or unclear structure

Build a compact documentation gap model:

- what readers need
- what docs already exist
- what is missing
- what is wrong or stale
- what should be deleted, merged, or linked instead of rewritten

### 3. Choose the smallest sufficient documentation set

Prefer targeted improvements such as:

- tightening a bloated `README`
- adding a missing setup or troubleshooting section
- splitting one mixed page into task guide plus reference
- adding a short architecture doc for a confusing subsystem
- documenting a workflow with one Mermaid diagram and a brief explanation

Do not create a docs tree explosion for a small project.

### 4. Structure the content for scanning

Make the page easy to navigate:

- start with the most useful context or action
- use descriptive headings
- keep paragraphs short
- use bullets or tables where they truly improve scanning
- front-load commands, prerequisites, and warnings
- include examples for common paths, not every possible variation

Prefer "newspaper style" writing over long narrative buildup.

### 5. Write or revise with strong boundaries

While drafting:

- keep setup, usage, troubleshooting, reference, and explanation distinct
- avoid restating code line-by-line
- explain intent, constraints, invariants, and decision points
- link to source-of-truth docs instead of duplicating them
- use consistent terms for the same concept everywhere
- call out assumptions, limits, feature flags, or environment dependencies

### 6. Add Mermaid only where it clarifies

For each proposed diagram, ask:

1. what question does this diagram answer?
2. is that question hard to answer with prose alone?
3. which Mermaid diagram type matches the question?
4. can the diagram stay small and maintainable?

If the answer is weak, skip the diagram.

### 7. Verify the documentation against reality

Before finishing:

- confirm commands, file paths, endpoints, and names are real
- check that steps are complete within the chosen scope
- remove or fix stale statements
- ensure examples match current interfaces
- confirm diagrams reflect the actual system shape

If something cannot be verified from the repo or runtime, say so plainly instead
of presenting it as fact.

## What to avoid

Do not make project documentation worse by:

- writing long generic introductions before actionable content
- mixing tutorial, how-to, reference, and explanation without structure
- duplicating commands or rules across several files with no owner
- documenting guesses, outdated behavior, or aspirational architecture as truth
- adding large Mermaid diagrams that no one will maintain
- using vague section titles like "Overview" or "Details" when a precise heading
  would scan better
- drowning the reader in edge cases before the main path is clear
- copying internal implementation noise that does not help the reader act

## Output expectations

When using this skill, report:

- which docs you created, updated, merged, or removed
- the main documentation gaps or problems you found
- the structure decisions you made and why they improve clarity
- which claims or commands you verified against the repository
- where Mermaid was added, which diagram type you used, and why it was the right
  choice
- any important uncertainties or follow-up documentation still needed

## Example triggers

- "Improve our project documentation."
- "Create a concise README for this repo."
- "Document this service architecture."
- "Add Mermaid diagrams to explain the data flow."
- "Clean up our docs so new developers can understand the project quickly."
- "Review our docs for drift, duplication, and missing setup steps."
- "Write a short architecture doc for this feature."
