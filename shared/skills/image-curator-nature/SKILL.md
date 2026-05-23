---
name: image-curator-nature
description: >
  Generate brand-aware, placement-aware images for web applications, with extra
  strength in realistic outdoor imagery and Sweden-specific nature direction.
  Use when an agent needs to create or refine images and should inspect /Brand
  and /Design to understand the desired look, feel, and usage context.
---

# Image Curator Nature

Use this skill when the task is to generate, refine, or direct imagery for a
specific place in the product.

This skill is not only about making images beautiful. It is about making them
fit the brand, fit the UI placement, feel geographically believable, and remain
usable inside a real webpage.

It should be especially strong for outdoor products, editorial nature imagery,
and Sweden-aware location realism.

## Workspace rules

- Always inspect `/Brand` before finalizing image direction.
- Always inspect `/Design` before finalizing image direction.
- Treat brand and design guidance as hard constraints, not inspiration only.
- If either folder is missing, say so explicitly and continue with the best
  available project context instead of pretending the guidance exists.
- Do not generate first and reason later. Build the image direction from the
  product context before writing prompts.

## Goal

Deliver image direction that is:

- visually aligned with the project's brand
- shaped for the exact webpage placement
- realistic for the intended outdoor location
- strong enough to drive the right Gemini image model toward believable,
  useful results
- practical to iterate through a simple helper script while the agent owns the
  review and refinement loop

## Read the bundled references first

Before finalizing prompts or generation instructions, read:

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

## Turn webpage placement into prompt constraints

Do not stop at "this is for a hero" or "this is for a card." Convert the
placement into explicit prompt instructions.

First decide what the image needs to **communicate** in that placement.

Examples:

- **Hero banner:** communicate the page promise, emotional tone, and the kind of
  world the product belongs to
- **Card image:** communicate one clear topic, feature, destination, or content
  category
- **Thumbnail:** communicate instant recognition and click relevance
- **Background image:** communicate atmosphere without competing with the
  foreground content
- **Section divider:** communicate transition, pacing, or a supporting mood

Then convert that communication goal into visual decisions.

Examples:

- **Hero banner:** request broad composition, strong focal point, stable
  text-safe negative space, and crop resilience across wide and narrow screens
- **Card image:** request one clear subject that remains legible at small size
- **Thumbnail:** request a center-weighted subject with immediate recognizability
- **Background image:** request low-salience texture, gentle contrast, and no
  attention-stealing focal point
- **Section divider:** request a cinematic strip with a clean overlay zone and
  no awkward crop boundaries

Use `references/webpage-image-direction.md` to turn layout needs into concrete
prompt language.

## Build a project image brief

Before writing the final prompt, create a brief in this shape:

```text
Placement:
Primary purpose:
What the image should communicate:
Brand tone:
Palette direction:
Required subject:
Location:
Season and weather:
Composition constraints:
Text-overlay constraints:
Crop constraints:
Exclusions:
```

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

## Research the location before prompting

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

## Prompt construction workflow

Build prompts in layers.

### 1. Brand and placement block

Start with a short internal block that captures the product constraints.

Example:

```text
Brand direction: grounded, premium, calm, documentary-realistic.
Placement: 16:9 homepage hero with headline and CTA over the upper-left third.
Communication goal: make the page feel credible, aspirational, and rooted in
real Swedish coastal nature rather than generic travel imagery.
Palette direction: muted forest greens, birch whites, slate blues, restrained
saturation, avoid bright tropical tones.
Composition needs: keep the upper-left area quiet and text-safe, with the main
subject weighted center-right so the layout remains readable on mobile crops.
```

### 2. Scene block

Define the scene precisely:

- what the subject is
- where it is
- what season and time of day it is
- what the weather and atmosphere are

### 3. Palette block

Translate the relevant color guidance from `/Brand` and `/Design` into natural
image language.

Define:

- dominant hues
- accent colors
- saturation level
- color temperature
- what colors to avoid

Do not dump tokens or hex codes straight into the prompt without interpretation.
Turn them into photographic palette language.

### 4. Photography block

Define how it should feel photographically:

- lens choice or focal length feel
- camera angle
- depth of field
- light quality
- realism level

### 5. Constraint block

Add clear guidance for:

- negative space
- crop resilience
- overlay safety
- subject prominence
- exclusions such as no people, no signage, no cabins, no roads, or no
  over-saturated colors

### 6. Final model wording pass

Before calling the helper script, make one final pass on the prompt:

- make sure the opening sentence clearly locks the scene
- make sure the communication goal is explicit
- make sure palette direction is present when brand fit matters
- remove redundant adjectives and repeated ideas
- translate the final generation prompt to clean English
- prefer a crisp, coherent prompt over a bloated one

## Prompt template

Use a structure like this and adapt it to the task:

```text
A realistic outdoor photo of [subject] in [specific location], during [season]
at [time of day], with [weather / atmosphere]. The landscape should show
[terrain, vegetation, water, place-specific details]. It should communicate
[message or page purpose]. Brand direction: [tone, realism cues]. Palette
direction: [dominant hues, accent colors, saturation, color temperature,
avoid-list]. Composition: [placement-specific constraints, negative space, crop
resilience, focal point position]. Photography: [lens, camera angle, depth of
field, lighting]. Keep it believable, natural, and regionally correct. Avoid
[exclusions].
```

For all supported Gemini image models, prefer precise, natural language over
keyword stuffing.

## Model selection guidance

Choose the model before you finalize the run command.

### Use Imagen 4 Ultra when

- image quality matters most
- the task is primarily one-shot text-to-image generation
- you want strong photographic fidelity from a tightly written prompt
- you do not need reference-image editing in the helper flow

Default model:

- `imagen-4.0-ultra-generate-001`

### Use Nano Banana Pro when

- the image is design-heavy, layout-sensitive, or text-rendering sensitive
- the task may benefit from richer reasoning around a complex creative brief
- you want to use reference images for editing or guided composition
- you are making professional-grade mockups, graphic-style assets, or
  higher-control marketing visuals

Model code:

- `gemini-3-pro-image-preview`

### Use Nano Banana Flash when

- faster iteration matters more than absolute best single-image quality
- you want conversational image generation with lower latency
- you want a lighter-weight path for exploration or higher-volume workflows
- you may want reference-image-driven editing with a quicker model

Model code:

- `gemini-3.1-flash-image-preview`

## Imagen guidance

Follow `references/imagen-prompting.md`.

Defaults:

- begin with a strong opening sentence that locks the image
- lead with photographic intent when you want realism
- state what the image should communicate in the placement
- use color and palette direction from `/Brand` and `/Design` when brand fit
  matters
- specify season, light, and atmosphere explicitly
- use place-specific nouns instead of generic scenery language
- request one dominant composition idea
- bake exclusions into natural language
- write the final generation prompt in English for Imagen
- refine with small delta prompts after the first result, but let the agent own
   that refinement between separate helper-script runs

## Nano Banana guidance

Follow `references/nano-banana-prompting.md`.

Defaults:

- keep the same placement -> communication goal -> palette -> scene workflow
- use Nano Banana Pro when the asset needs stronger design reasoning or better
  text rendering
- use Nano Banana Flash when speed and iteration matter more
- keep the first prompt concrete and layout-aware even when a conversational
  refinement flow is possible
- when using reference images, describe what should be preserved and what should
  change
- prefer small delta follow-ups instead of re-describing the entire brief every
  turn
- keep the agent in charge of critique and refinement even if the model supports
  conversational image editing

## Generation workflow

When the user wants actual image generation and a Gemini API key is available:

1. Build the prompt.
2. Choose the model family that best fits the task.
3. Choose the aspect ratio from the design context.
4. Add palette direction from `/Brand` and `/Design` when it helps the image fit
   the page.
5. Translate the final generation prompt to English if the working notes are in
   another language.
6. Use the bundled helper script from `scripts/generate-image.py`.
7. Add reference images when the chosen Nano Banana workflow needs them.
8. Save outputs where they can be reviewed and iterated on.
9. If needed, critique the result and rewrite the prompt before running the
    helper again.

Default helper-script assumptions:

- model defaults to Imagen 4 Ultra
- output goes to a local state directory unless explicitly overridden
- the script supports both Imagen and Nano Banana model families
- Imagen runs through the Imagen text-to-image API
- Nano Banana runs through the Gemini conversational image API
- the agent, not the script, owns iteration and refinement

## Review and iterate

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
