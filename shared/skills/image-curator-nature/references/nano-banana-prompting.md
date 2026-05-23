# Nano Banana Prompting for Placement-Aware Image Work

Use this reference when the chosen model is:

- `gemini-3-pro-image-preview`
- `gemini-3.1-flash-image-preview`

These models keep the same core prompt needs as Imagen, but they are better
suited to conversational image generation, editing, text-heavy visuals, and
reference-image-driven work.

## Primary sources

1. Google Gemini API docs, image generation
   - https://ai.google.dev/gemini-api/docs/image-generation
2. Google Gemini API model page, Gemini 3 Pro Image Preview
   - https://ai.google.dev/gemini-api/docs/models/gemini-3-pro-image-preview
3. Google Gemini API model page, Gemini 3.1 Flash Image Preview
   - https://ai.google.dev/gemini-api/docs/models/gemini-3.1-flash-image-preview

## Shared prompt foundation

Keep the same backbone used elsewhere in this skill:

```text
[image type] + [subject] + [exact setting] + [season / time / atmosphere] +
[communication goal] + [palette direction] + [placement constraints] +
[photography / design cues] + [exclusions]
```

Nano Banana does not remove the need for a strong brief. It rewards the same
upstream reasoning:

- what the image should communicate in its webpage placement
- what the brand and design system imply about palette and tone
- what makes the location feel regionally correct
- where the negative space needs to live

## When to choose Pro vs Flash

### Use Nano Banana Pro for

- design-heavy campaign visuals
- text-sensitive graphics, layouts, and mockups
- harder briefs where extra reasoning helps
- professional-grade assets where fidelity matters more than speed

### Use Nano Banana Flash for

- quick iteration loops
- higher-volume experimentation
- conversational editing where lower latency helps
- earlier exploration before a more polished final run

## How to write the first prompt

The first prompt should still be complete and deliberate.

Do not rely on conversation alone to rescue a vague start.

Include:

1. what the image is
2. what it should communicate in the webpage placement
3. what subject and setting it should show
4. what palette should dominate
5. what must stay quiet for UI or text overlays
6. what should be avoided

## Reference-image prompting

When using one or more reference images:

- say what each reference is contributing
- state what should be preserved
- state what should change
- avoid vague instructions like "make it better"

Useful patterns:

- preserve the composition, but replace the vegetation with windswept coastal
  pines typical of western Sweden
- keep the product layout and headline area, but shift the palette toward muted
  slate blues and forest greens from the brand
- use this image only for subject pose and crop rhythm, not for color grading

## Text and layout guidance

Nano Banana is useful when the image needs stronger text rendering or
graphic-design control.

Still keep instructions disciplined:

- keep embedded text short unless the asset truly requires more
- state where the text should sit
- describe hierarchy and tone, not only content
- say what must remain readable

Examples:

- place a short serif headline in the calm upper third with generous margin
- keep the supporting text minimal and clearly legible against a restrained
  landscape background
- retain a premium editorial layout with one dominant image and one clear title

## Conversational refinement

Nano Banana can handle multi-turn image work, but the skill should still refine
in controlled deltas.

Good follow-ups:

- keep the composition, but make the weather more overcast and less dramatic
- keep the subject and crop, but make the terrain feel more like Lapland tundra
- keep the graphic layout, but reduce saturation and remove bright orange
  accents
- keep everything else, but open more quiet space for UI in the upper-left

Bad follow-ups:

- redo everything
- make it nicer
- more premium
- fix the vibe

## Model-specific behavior notes

- **Nano Banana Pro** is the stronger choice for complex instruction following,
  polished design assets, and accurate text rendering.
- **Nano Banana Flash** is the faster, more efficient choice for exploration and
  conversational iteration.
- Nano Banana Flash docs currently list broader aspect-ratio and output-size
  options than Imagen 4.
- Both model families still benefit from English prompts when prompt nuance and
  layout control matter.

## Common failure modes

Avoid:

- using conversational flexibility as an excuse for a weak first brief
- forgetting placement and communication goal because the model can edit later
- attaching reference images without saying what they are for
- asking for too many different focal points or messages in one image
- mixing documentary outdoor realism with glossy ad styling unintentionally

## Practical default

If the task is a realistic outdoor webpage image and no special editing or text
layout pressure exists, start with Imagen 4 Ultra.

Switch to Nano Banana Pro or Flash when the task clearly benefits from:

- reference images
- text or layout generation
- conversational editing
- faster iterative exploration
