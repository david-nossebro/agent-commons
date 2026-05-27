---
name: image-curator-nature
description: >
  Create brand-aware, placement-aware image direction and prompts for web
  applications, with extra strength in realistic outdoor imagery and
  Sweden-specific nature direction. Use when an agent needs to brief, prompt, or
  optionally generate imagery after inspecting /Brand and /Design.
---

# Image Curator Nature

Use this skill when the task is to direct, prompt, or optionally generate
imagery for a specific place in the product.

This skill should make images fit the brand, fit the UI placement, feel
geographically believable, and remain usable inside a real webpage. It is
especially strong for outdoor products, editorial nature imagery, and
Sweden-aware location realism.

## Workspace rules

- Always inspect `/Brand` before finalizing image direction.
- Always inspect `/Design` before finalizing image direction.
- Treat brand and design guidance as hard constraints, not inspiration only.
- If either folder is missing, say so explicitly and continue with the best
  available project context instead of pretending the guidance exists.
- Do not generate first and reason later. Build the image direction from the
  product context before writing prompts.

## Use this / do not use this

Use this skill when the job is to:

- define image direction for a real UI placement
- write or refine production-ready image prompts
- ground outdoor imagery in believable geography
- review generated images against the brand and placement
- optionally run the local helper after the brief and prompt are ready

Do not use this skill when the task is mainly:

- brand-system strategy without image execution -> use `brand-design`
- broader UI or layout design without image prompting -> use `ui-and-ux-expert`
- generic image-tool setup unrelated to this repo's workflow

## Goal

Deliver image direction that is:

- visually aligned with the project's brand
- shaped for the exact webpage placement
- realistic for the intended outdoor location
- strong enough to drive the right model toward believable, useful results
- practical to iterate while the agent owns the review and refinement loop

## References

Read the bundled references that match the task before finalizing prompts or run
instructions:

- `references/imagen-prompting.md`
- `references/nano-banana-prompting.md` when using Nano Banana Pro or Nano
  Banana Flash
- `references/webpage-image-direction.md`
- `references/sweden-nature-reference.md` when the scene is in Sweden or should
  feel Swedish
- `references/google-ai-studio-imagen-workflow.md` when generating through the
  helper script

Use them as internal working references, not as content to dump onto the user.

## Core principles

Apply these principles throughout the workflow:

1. **Fit the placement before the aesthetics.** A hero image, a card image, and
   a background image need different compositions even if the subject is the
   same.
2. **Brand context is prompt context.** Palette, tone, saturation, and brand
   personality should shape the prompt directly.
3. **Location specificity beats generic nature language.** Prefer actual terrain,
   vegetation, water, light, season, and weather cues over generic "beautiful
   forest" phrasing.
4. **Photographic realism needs constraints.** Time of day, lens feel, focal
   point, atmosphere, and exclusions matter.
5. **Whitespace is intentional.** If the UI needs room for text or overlays,
   request negative space on purpose.
6. **Choose the model on purpose.** The best prompt still needs the right model
   family for the job.
7. **Iterate with deltas.** After the first image, refine with small, specific
   changes instead of rewriting the entire brief.

## Inspect project context first

Before proposing prompts or running the script:

1. Inspect `/Brand`.
2. Inspect `/Design`.
3. Read the most relevant files from both folders.
4. Build a compact image brief from what you find.

Extract and summarize:

- brand tone and emotional register
- palette temperature and saturation tendencies
- preferred realism level or image style already visible in the product
- target placement such as hero, card, thumbnail, background, article header,
  section divider, or gallery image
- expected aspect ratio or crop behavior
- whether text, gradients, badges, or UI chrome will overlay the image
- any explicit imagery rules, avoid-lists, or subject constraints

If the product already uses images, compare them and identify:

- what feels consistent
- what feels weak or generic
- what should be preserved in the new image direction

## Workflow

### 1. Build a compact image brief

Before writing the final prompt, build a brief in this shape:

`placement`, `purpose`, `message`, `brand tone`, `palette direction`,
`subject`, `location`, `season or weather`, `composition constraints`,
`text-overlay constraints`, `crop constraints`, and `exclusions`

If the user has not provided enough information, ask only for the missing
high-impact details.

Prioritize:

1. exact placement
2. what the image should communicate in that placement
3. intended location
4. season or month
5. mood/tone goal
6. whether text overlays the image
7. whether the image must feel like Sweden or another specific place

### 2. Turn placement into prompt constraints

Do not stop at "hero" or "card". Convert the placement into visual rules:

- what the image must communicate
- where the focal point should sit
- where quiet negative space is needed
- how aggressive the crop can be across breakpoints
- how much salience the image should have behind UI

Use `references/webpage-image-direction.md` for placement-specific guidance.

### 3. Ground the location before prompting

When realism matters, do a quick research pass before finalizing the prompt.

The research should focus on:

- terrain and landforms
- vegetation and tree species
- water character
- local light quality
- seasonality
- man-made structures that are typical or atypical
- what would make the scene feel wrong for that place

When the target is in Sweden, use `references/sweden-nature-reference.md` as
the starting point and then ground further if the task needs a narrower place.

If the task names a location outside Sweden, follow the same method:

1. identify the region
2. identify the visual signals that make it distinctive
3. avoid importing features from a different geography

When possible, inspect real photos of the same or similar location to guide the
prompt toward believable landforms, vegetation, and atmosphere.

### 4. Write the prompt in layers

Build prompts in layers.

- start with brand and placement constraints
- define the scene with subject, location, season, light, and atmosphere
- translate palette guidance into photographic language, not raw token dumps
- add composition, crop, overlay, and exclusion constraints
- translate the final generation prompt to clear English
- prefer one coherent prompt over bloated keyword stuffing

Use the model-specific references for detailed prompt patterns.

### 5. Generate only when the workflow and environment support it

When the user wants actual generation and the local helper flow is available:

1. choose the model family intentionally
2. choose the aspect ratio from the design context
3. use `scripts/generate-image.py` when it fits the local setup
4. add reference images only when the chosen workflow benefits from them
5. keep critique and iteration in the agent, not in hidden provider state

Treat local scripts, models, and credentials as environment-specific execution
details. Keep the image brief and prompt quality independent from them.

### 6. Review and iterate

After generation, check the result against the original brief:

- does it feel on-brand
- does it fit the intended placement
- does the location feel believable
- is the negative space where the UI needs it
- would the crop still work on narrower screens
- is the image overly dramatic, overly generic, or visually noisy

If the image is close, refine with a small delta prompt such as:

- "Keep the composition, but make the light cooler and more overcast."
- "Keep the scene, but open more quiet sky in the upper-left for headline text."
- "Keep the mood, but make the vegetation more typical of Bohuslan granite
  coastline."
- "Reduce saturation and make the image feel more documentary and less polished."

## Output expectations

Default to returning the most useful artifact for the task:

- a short image brief
- one or more production-ready prompts
- a compare/contrast set of prompt directions
- a refined prompt after critique
- helper-script commands ready to run

When helpful, format outputs as:

### Image brief

- placement
- brand direction
- location direction
- constraints

### Prompt

- final prompt text

### Run command

- helper-script command with aspect ratio and optional Imagen settings

## Guardrails

- Do not ignore `/Brand` or `/Design` when they exist.
- Do not flatten Sweden into generic "Nordic nature."
- Do not use mountains, coastlines, forests, or vegetation that belong to a
  different region unless the user explicitly wants stylization over realism.
- Do not confuse "beautiful" with "useful in UI."
- Do not produce prompts that are so vague they could describe any stock image.
- Do not push text overlays onto visually noisy areas.
- Do not over-specify every detail after the first generation; iterate by
  deltas.
- Do not rely on hidden negative-prompt systems. State exclusions directly in
  normal language.
- Do not pretend the helper provides provider-side conversation memory. Keep the
  refinement loop in the agent.

## Example triggers

- "Create a homepage hero image prompt for our Swedish outdoor app."
- "Use /Brand and /Design to craft better image prompts for this page."
- "Generate a realistic Bohuslan coast hero image that leaves room for copy."
- "We need card images that fit our brand and feel like northern Sweden."
- "Use Imagen 4 Ultra to create a more believable fjall image for this section."
- "Use Nano Banana Pro for a text-heavy outdoor campaign graphic."
- "Use Nano Banana Flash to iterate quickly on branded card images."
