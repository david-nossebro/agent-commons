# UI and UX Expert Research Notes

This file captures the main research that shaped the `ui-and-ux-expert` skill.
It is not a complete UX curriculum. It is a compact working reference for
building a strong, implementation-capable UI and UX skill for Next.js and React
web applications.

## Primary sources reviewed

1. Anthropic, "Agent Skills Best Practices"
   - https://platform.claude.com/docs/en/agents-and-tools/agent-skills/best-practices
2. Anthropic, "Subagents"
   - https://docs.anthropic.com/en/docs/claude-code/sub-agents
3. GitHub Docs, "About customizing GitHub Copilot responses"
   - https://docs.github.com/en/copilot/concepts/about-customizing-github-copilot-chat-responses
4. GitHub Docs, "Adding repository custom instructions for GitHub Copilot"
   - https://docs.github.com/en/copilot/how-tos/custom-instructions/adding-repository-custom-instructions-for-github-copilot
5. Nielsen Norman Group, "Definition of User Experience"
   - https://www.nngroup.com/articles/definition-user-experience/
6. Nielsen Norman Group, "10 Usability Heuristics for User Interface Design"
   - https://www.nngroup.com/articles/ten-usability-heuristics/
7. W3C WAI, "Accessibility, Usability, and Inclusion"
   - https://www.w3.org/WAI/fundamentals/accessibility-usability-inclusion/
8. React Docs, "Thinking in React"
   - https://react.dev/learn/thinking-in-react
9. Next.js Docs, "Layouts and Pages"
   - https://nextjs.org/docs/app/getting-started/layouts-and-pages
10. Storybook Docs, "Why Storybook?"
    - https://storybook.js.org/docs/get-started/why-storybook
11. Public agent-instruction examples reviewed during research:
    - `pingcap/tidb/AGENTS.md`
    - `OpenNMS/opennms/ui/copilot-instructions.md`
    - `salihcantekin/awesome-agent-skills/skills/qa-testing/copilot/accessibility-auditing-a11y/copilot-instructions.md`

## Core findings that shaped the skill

### 1. UX is broader than UI, but UI is where much of UX succeeds or fails

NN/g's definition of UX makes an important distinction: user experience covers
the full interaction with the product and company, while UI is only one part of
that. For a coding skill, that means the skill cannot stop at colors and
spacing. It must reason about:

- user goals
- flow clarity
- information architecture
- content and terminology
- recovery from errors
- system feedback

This is why the skill starts with user tasks and success criteria rather than
with visual polish.

### 2. Heuristics are still a practical backbone for product-facing judgment

NN/g's usability heuristics remain useful because they map directly to the kinds
of mistakes developers make in web apps:

- no feedback while the app is loading
- jargon in labels and settings
- no undo or recovery path
- inconsistent interaction patterns
- poor prevention of user mistakes
- forcing recall instead of recognition
- dense interfaces full of low-value detail
- weak or unclear error recovery

This led to a skill that pushes the agent to check states, system feedback,
language, recovery, and hierarchy instead of giving generic design commentary.

### 3. Accessibility, usability, and inclusion overlap in real product work

W3C's guidance shows that accessibility and usability should not be handled as
totally separate tracks. Many issues are both accessibility and usability
problems: contrast, labeling, understandable instructions, motion, focus, and
clear feedback.

That shaped the skill to treat accessibility as a default part of UI/UX quality.
The skill is broader than `a11y-expert`, but it should never design a flow or
component that ignores accessible behavior.

### 4. React encourages component and state thinking, not page-only thinking

React's "Thinking in React" guidance is useful for UI/UX work because it frames
frontend design as:

- breaking the UI into a coherent component hierarchy
- defining visual states clearly
- keeping a minimal but complete state model
- matching UI structure to the data model and information architecture

This reinforced several skill rules:

- define important states before implementation
- do not duplicate or fragment state without reason
- structure components around the real information architecture

### 5. Next.js route and layout structure affects UX decisions

Next.js App Router docs make it clear that layouts, nested routes, dynamic
segments, and search-parameter behavior shape the user experience. A UI/UX skill
for Next.js projects therefore needs to account for:

- route hierarchy and shared shells
- page and layout boundaries
- navigation expectations
- loading and error behavior at route level
- server/client rendering decisions that affect interactivity and perception

This is why the skill is Next.js-aware rather than only React-generic.

### 6. Storybook is not just documentation; it is a quality workflow

Storybook's own framing is especially relevant for this skill:

- build components in isolation
- capture important variations as stories
- use those stories for development, testing, documentation, and review
- cover hard-to-reach states without app-level complexity

That made Storybook a first-class part of the skill whenever a repo already uses
it. The skill should treat Storybook as a useful workshop for state completeness,
visual review, and interaction quality, not as optional garnish.

### 7. Strong public instruction files lead with constraints and output contracts

The public agent-instruction examples were consistent about a few patterns:

- say what the agent is responsible for
- state non-negotiables early
- force requirements and constraints to be surfaced first
- include validation expectations
- reject generic or placeholder outputs

Those patterns are more important than copying any single file. They shaped the
skill structure:

- scope
- source of truth
- inspect-first guidance
- workflow
- anti-patterns
- output expectations

### 8. Repo-specific context should beat generic design instincts

GitHub Copilot custom-instruction guidance and the best public examples both
point in the same direction: the agent should use repository context first.
For this skill, that means:

- read `/Brand` and `/Design` before inventing a design direction
- inspect the repo's actual routes, components, tokens, and stories
- align to existing patterns where they are good
- surface conflicts between docs and code instead of silently improvising

This reduces generic AI design output and makes the skill practical in real
projects.

### 9. This skill should complement specialist skills, not absorb them

The user's environment already includes dedicated `tailwindcss`, `shadcn`, and
`a11y-expert` skills. Research on effective skills favors keeping a clear role
for each skill rather than building one giant overlapping instruction file.

That led to a deliberate split:

- `ui-and-ux-expert` owns overall experience judgment and direction
- `tailwindcss` owns Tailwind-specific implementation detail
- `shadcn` owns shadcn-specific setup and component workflow
- `a11y-expert` can deepen accessibility-specific work

This keeps the new skill focused and easier to trigger correctly.

## Practical heuristics baked into the skill

- start with the user task, not the aesthetic
- fix structure and flow before polishing surfaces
- define all meaningful states before calling the work done
- keep labels, helper text, and errors concrete and user-facing
- reuse design-system and component-library patterns before inventing new ones
- make responsive behavior and touch behavior intentional
- use Storybook for isolated state exploration when available
- be explicit about what was verified in the rendered UI versus inferred from code

## Why the skill is implementation-capable

The user explicitly wanted more than a strategy-only or critique-only skill.
Combined with the public examples, that pointed toward an implementation-capable
skill. In practice, UI and UX guidance is most useful to developers when it can
bridge all the way to code changes, component changes, stories, and validation.

The skill therefore supports:

- audits and critiques
- design refinement
- implementation planning
- direct UI code changes
- Storybook updates
- cross-skill coordination with Tailwind and shadcn work

## What the skill intentionally avoids

- generic "modern SaaS" design advice
- style trends without user or product rationale
- duplicating Tailwind or shadcn setup guidance
- ignoring repo-level brand and design guidance
- treating accessibility as a separate cleanup phase
- assuming the default state is enough to judge a component or flow
