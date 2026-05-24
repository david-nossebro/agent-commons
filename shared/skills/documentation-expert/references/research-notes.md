# Documentation Expert Research Notes

This file captures the main guidance used to shape the
`documentation-expert` skill. It is a compact working reference, not a complete
documentation handbook.

## Primary external sources reviewed

1. Diataxis
   - https://diataxis.fr/
2. Write the Docs, "Documentation Principles"
   - https://www.writethedocs.org/guide/writing/docs-principles/
3. Mermaid, "Introduction"
   - https://mermaid.js.org/intro/

## Internal skill patterns reviewed

These existing shared skills strongly influenced the structure and tone:

1. `shared/skills/agents-md/SKILL.md`
2. `shared/skills/a11y-expert/SKILL.md`
3. `shared/skills/a11y-expert/references/research-notes.md`
4. `shared/skills/optimize-nextjs-code-for-ai/SKILL.md`
5. `shared/skills/tdd/SKILL.md`
6. `shared/skills/create-common-skill/SKILL.md`

## Core findings that shaped the skill

### 1. Documentation should be organized by reader need

Diataxis separates documentation into four jobs:

- tutorial
- how-to guide
- reference
- explanation

This is useful because weak docs often fail by trying to do all four jobs in one
place. The skill therefore tells the agent to classify the content first and
then keep the documentation type boundaries clear.

### 2. Great docs are skimmable, not merely complete

Write the Docs emphasizes skimmability, discoverability, addressability, and
completeness within scope. That aligns with the user's goal of keeping docs
simple, clean, short, and easy to understand.

This led to several skill rules:

- use precise headings
- keep paragraphs short
- prefer the smallest useful doc
- use examples selectively
- structure pages so likely questions are easy to scan for

### 3. Incorrect documentation is worse than missing documentation

Write the Docs explicitly states that stale docs harm users. That is one of the
most important rules for an agent-focused documentation skill.

The skill therefore insists on:

- verifying claims against the code and config
- documenting only what can be grounded in the repo or runtime
- removing or fixing stale statements instead of polishing around them

### 4. Documentation should stay close to the code

Write the Docs argues that sources should be nearby and unique. In practice, the
best maintainable documentation usually lives in the repository and points to a
single owner for each topic.

That shaped the skill to prefer:

- repo-local docs over disconnected notes
- one source of truth per topic
- links instead of duplicated instructions
- updates tied to real code, command, or interface changes

### 5. Completeness should be defined by scope, not by volume

Write the Docs distinguishes "complete" from "cover everything." A document can
be complete if it fully covers its chosen scope and clearly omits the rest.

This is important for keeping docs short without becoming misleading. The skill
therefore pushes for:

- choosing the smallest sufficient document set
- keeping boundaries explicit
- avoiding giant omnibus documents

### 6. Mermaid is strongest when it reduces doc rot and clarifies relationships

Mermaid's core value is that diagrams are written as text and can evolve with
the code more easily than hand-drawn artifacts. That makes it a good fit for
architecture and workflow docs in code repositories.

This shaped the Mermaid rules in the skill:

- use Mermaid for architecture, flow, structure, sequence, and state when those
  relationships are hard to explain quickly with prose
- do not use diagrams as decoration
- prefer small diagrams with one job
- keep diagrams grounded in real domain or code terms

### 7. Diagram choice should follow the question being answered

The most useful Mermaid guidance is not "always diagram more"; it is choosing
the right diagram type for the reader's question:

- "What talks to what?" -> flowchart or sequence diagram
- "How does data relate?" -> entity relationship or class diagram
- "How does state change?" -> state diagram
- "How does a user or operator move through a flow?" -> journey diagram

This became a key part of the skill so the agent does not default to one diagram
type for everything.

### 8. Strong AI skills share a recognizable instruction pattern

The best existing skills in `agent-commons` share a useful structure:

- frontmatter with a trigger-rich description
- a clear goal section
- practical, imperative principles
- an ordered workflow
- concrete output expectations
- example triggers

They also avoid generic filler and bias toward actionable execution. That
pattern was carried into `documentation-expert`.

## Practical heuristics baked into the skill

- Truth over polish
- Reader task over writer preference
- Smaller docs over bloated docs
- One source of truth per topic
- Separate doc types intentionally
- Mermaid only when it clarifies
- Verify commands, paths, and interfaces against reality
- Prefer maintainable diagrams and maintainable wording

## Why the skill is intentionally broad

Documentation requests arrive in many forms:

- "write a README"
- "document this architecture"
- "clean up our docs"
- "add onboarding instructions"
- "explain the data flow"
- "review the docs for drift"

The skill needs enough breadth to handle those requests, while staying specific
in workflow and output quality. The aim is broad applicability with disciplined
execution, not generic writing advice.
