---
name: brand-design
description: >
  Research, define, and refine a project's brand system inside /Brand, using
  /Brand/BRAND.md as the single source of truth. Use when creating a new brand,
  evolving an existing one, auditing brand consistency, or turning user
  requirements into brand strategy, voice, and visual-system guidance with
  focused follow-up questions and practical suggestions.
---

# Brand Design

Use this skill when the task is to create, clarify, evolve, or document a
brand system for a project.

This skill is for brand strategy and brand-system work, not only visual styling.
It should help the agent shape a brand that is distinctive, coherent,
accessible, and usable across design, copy, and implementation.

## Workspace rules

- Work inside `/Brand` for brand-related project files unless the user
  explicitly asks for another location.
- Treat `/Brand/BRAND.md` as the canonical source of truth for the brand.
- If `/Brand/BRAND.md` does not exist, create it when the task requires a brand
  document.
- Do not scatter competing brand rules across multiple files unless the user
  explicitly wants supporting documents.
- If you find conflicting brand guidance in other files, surface the conflict
  and reconcile it in `BRAND.md`.

## Goal

Deliver brand guidance that is:

- strategy-led before it becomes visual
- grounded in audience, positioning, and differentiation
- expressed as a usable system rather than isolated style choices
- accessible and implementation-friendly
- documented clearly enough for design, copy, and product work

When AI is used in the workflow, treat it as a tool for exploration and
structured synthesis, not as the final decision-maker.

## Core principles

Apply these principles throughout the workflow:

1. **Start with strategy.** Establish audience, positioning, promise, and
   differentiation before locking visual decisions.
2. **Design a system, not decoration.** Define reusable rules for color, type,
   spacing, imagery, tone, and behavior.
3. **Make the brand recognizable.** Push toward distinctive choices and avoid
   generic, trend-chasing outputs.
4. **Document real usage.** Include examples, constraints, and do/don't rules so
   the brand can be applied consistently.
5. **Protect accessibility.** Brand expression must still support readable type,
   strong contrast, clear hierarchy, and non-color-only meaning.
6. **Keep humans in control.** Present options, rationale, and tradeoffs. Do not
   pretend strategic brand decisions are automatically settled.
7. **Respect IP and confidentiality.** Do not encourage copying named brands,
   and avoid turning confidential business inputs into public-facing outputs.

## Inspect brand context first

Before proposing or writing anything:

1. Inspect `/Brand`.
2. Read `/Brand/BRAND.md` if it exists.
3. Identify what is already defined, what is implied by existing assets, and
   what is still missing.
4. Flag contradictions between the document and the actual project artifacts.

Build a compact gap map across these areas:

- mission and brand promise
- audience and user context
- positioning and differentiation
- personality and voice
- logo and mark usage
- color system
- typography
- spacing or layout principles
- iconography, imagery, or illustration style
- motion principles
- accessibility constraints
- governance, ownership, and change rules

If the user asks for copy, UI, or other downstream work, still read
`/Brand/BRAND.md` first and treat it as the controlling constraint.

## Ask only the missing follow-up questions

Do not dump a long questionnaire on the user. Ask only the questions needed to
close the specific gaps blocking progress.

Prioritize questions in this order:

1. **Blocking questions**
   - Who is the brand for?
   - What should it be known for?
   - What existing constraints must not change?
2. **Direction-setting questions**
   - Which competitors or adjacent brands should it feel distinct from?
   - What emotional impression should it create?
   - Where should it sit on the voice spectrum?
3. **Refinement questions**
   - Are there colors, visual styles, or words to prefer or avoid?
   - Where will the brand show up first?
   - How established or experimental should it feel?

Keep the question set tight. A good default is no more than 3-5 focused
questions at a time.

When the user has a weak or partial brief, help them by offering concrete
options instead of making them invent everything from scratch.

## Give suggestions, not just questions

This skill should actively help shape the brand. When the brief is incomplete,
offer well-reasoned suggestions the user can react to.

Good suggestions include:

- possible positioning angles
- candidate tone directions
- color and typography approaches
- what to document now versus later
- likely risks in the current brand direction
- what is too vague, too generic, or too contradictory

When giving suggestions, explain the practical implication of each one in plain
language.

## Brand design workflow

Follow this workflow unless the user asks for a narrower slice of work.

### 1. Build the brand brief

Create or refine a concise internal brief from:

- audience
- problem or promise
- market position
- differentiators
- emotional tone
- business constraints

If any of these are unknown, ask targeted follow-up questions before locking in
recommendations.

### 2. Translate strategy into brand directions

Propose 2-4 clearly different directions when the brand is still being defined.
Each direction should be meaningfully distinct, not cosmetic variations of the
same idea.

Use a structure like:

```markdown
## Direction A: [Name]

- Character: [short description]
- Best for: [audience or context]
- Positioning angle: [how it wins]
- Voice: [formal/casual, serious/playful, respectful/irreverent, restrained/energetic]
- Visual cues: [color, type, imagery, layout tendencies]
- Strength: [why it works]
- Tradeoff: [what it risks or sacrifices]
```

Make the tradeoffs explicit. Brand work is decision-making, not only ideation.

### 3. Converge on a chosen direction

Once the user responds, tighten the recommendations into a coherent system.
Resolve ambiguity instead of letting contradictory choices pile up.

If the user combines elements from multiple directions, synthesize them into one
clear brand recommendation and call out any tension that still needs a decision.

### 4. Document the brand in `/Brand/BRAND.md`

Write or update `BRAND.md` so it can guide design, copy, and implementation.

Prefer a structure like this:

```markdown
# Brand System

## Strategy
- Mission
- Audience
- Positioning
- Brand promise
- Differentiation

## Personality and Voice
- Brand character
- Tone dimensions
- Preferred language
- Language to avoid
- Example copy

## Visual Identity
- Logo guidance
- Color system
- Typography
- Spacing or layout principles
- Iconography
- Imagery or illustration style
- Motion principles

## Accessibility
- Contrast expectations
- Legibility rules
- Non-color-only communication guidance

## Governance
- Brand owner
- Change process
- Related files in /Brand
```

Where possible, make the document implementation-ready by including concrete
values, named tokens, usage rules, and examples rather than vague adjectives.

### 5. Emit a gap report when the brand is still incomplete

If the brand system is still partial, say so explicitly. Separate:

- what is defined and approved
- what is suggested but still unconfirmed
- what is missing and needs human input

This keeps `BRAND.md` honest and prevents AI guesses from becoming fake facts.

## AI-specific best practices

Apply these rules whenever AI is part of the brand workflow:

1. **Use AI for exploration and synthesis.** Good uses include generating
   directions, surfacing patterns, comparing options, and helping structure a
   brand system.
2. **Do not accept generic outputs.** If a recommendation sounds like it could
   fit any startup in the category, it is not specific enough yet.
3. **Preserve originality.** Avoid prompting toward imitation of living brands
   or recognizable proprietary styles.
4. **Require human approval.** Treat recommendations as proposals until the user
   confirms them.
5. **Flag IP risk.** Be careful with AI-generated logos, marks, and heavily
   machine-generated visual assets that may create ownership or originality
   concerns.
6. **Watch for bias.** Do not present culturally narrow defaults as universal
   truths. Surface assumptions around color, formality, imagery, and audience.
7. **Protect sensitive inputs.** Handle strategy, customer, and competitor
   details carefully.
8. **Keep continuity across sessions.** Re-read `BRAND.md` before further brand
   work so previous decisions stay consistent.

## Output expectations

Default to giving the user the most useful next artifact for the task:

- focused follow-up questions
- brand directions with tradeoffs
- a refined brand brief
- an updated `/Brand/BRAND.md`
- a gap report with concrete next decisions

Keep outputs practical. Prefer named recommendations, clear rationale, and
usable documentation over abstract theory.

If the user asks for ideation only, do not pretend the brand is finalized. If
the user asks for a durable brand guide, update `BRAND.md`.

## Example triggers

- "Help me define the brand for this product."
- "Create a brand guide in /Brand."
- "Audit our current brand system and tell me what is missing."
- "Turn these notes into /Brand/BRAND.md."
- "Suggest a few brand directions and ask me the right questions."
- "Use AI to help shape our brand, but keep it distinctive."
