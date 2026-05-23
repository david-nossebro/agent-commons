# Imagen 4 Prompting for Realistic Outdoor Images

Use this reference when the chosen model is an Imagen 4 variant, especially
`imagen-4.0-ultra-generate-001`.

This reference distills the guidance most useful for `image-curator-nature`.

## Primary sources

1. Google Gemini API docs, Imagen prompting guidance
   - https://ai.google.dev/gemini-api/docs/imagen
2. Google Gemini API model page, Imagen 4
   - https://ai.google.dev/gemini-api/docs/models/imagen
3. Google AI Studio / Gemini API key setup
   - https://ai.google.dev/gemini-api/docs/api-key

## Core prompt shape

Use this three-part backbone:

```text
[subject] + [context / background] + [style / quality]
```

For realistic webpage imagery, make it more explicit:

```text
[subject] + [specific location] + [season and atmosphere] +
[placement-aware composition] + [photography cues] + [exclusions]
```

For this skill, the most reliable working order is:

```text
[image type] + [subject] + [exact setting] + [season / time / atmosphere] +
[communication goal] + [palette direction] + [placement constraints] +
[photography modifiers] + [quality cues] + [exclusions]
```

## How to build the prompt for the best result

Build the prompt in layers instead of dumping everything at once.

### 1. Lock the scene in the opening sentence

The first sentence should establish the image clearly and concretely:

- what the image is
- what it shows
- where it is
- when it is
- what the atmosphere feels like

Good:

```text
A realistic outdoor photo of a windswept pine-covered island in the Stockholm
archipelago in late August at calm sunrise, with soft Baltic light and cool
blue-green water.
```

Weak:

```text
A beautiful Nordic nature image for a website hero.
```

### 2. Add the communication goal

After the core scene, state what the image should communicate in the page
placement.

Examples:

- calm credibility
- rugged mountain adventure
- premium documentary realism
- approachable family-friendly nature
- quiet atmospheric support behind content

This helps prevent prompts that are scenic but strategically vague.

### 3. Add palette direction

Use brand/design colors as **palette guidance** in natural language.

Describe:

- dominant hues
- accent colors
- saturation level
- temperature
- colors to avoid

Examples:

- muted forest greens, birch whites, and slate blues
- restrained saturation with cool Nordic tones
- warm amber highlights against a mostly desaturated landscape
- avoid bright tropical greens and exaggerated cyan skies

Use color direction to help the image fit the webpage, but do not treat it as a
guaranteed exact color-match control.

### 4. Add placement constraints

Tell Imagen how the image must behave in layout:

- where the quiet space should be
- where the focal point should sit
- how the crop should survive
- how prominent the subject should be

Examples:

- leave the upper-left third quiet for headline text
- keep the main visual weight center-right
- one dominant subject readable at card size
- low-salience texture suitable behind interface content

### 5. Add photography modifiers

Use only the modifiers that materially improve the result.

Strong levers:

- image type: photo, cinematic photo, studio photo, illustration, sketch
- lens feel: 16mm wide-angle, 24mm wide-angle, 50mm, macro, telephoto
- camera angle: eye level, low angle, aerial
- light: diffused light, golden hour, cool overcast, soft morning mist
- focus: shallow depth of field, crisp deep focus, motion blur, fast shutter

### 6. Add quality cues carefully

Useful quality cues:

- high-quality
- beautiful
- stylized
- 4K
- HDR
- Studio Photo
- detailed

Use a few relevant quality cues. Too many weakens the prompt.

## What to specify every time

For believable outdoor images, explicitly define:

- subject
- exact location or regional type
- season or month
- time of day
- weather or atmosphere
- composition constraints
- communication goal
- palette direction
- focal point placement
- realism cues
- exclusions

Weak:

```text
A beautiful Swedish nature photo.
```

Strong:

```text
A realistic outdoor photo of a windswept pine-covered island in the Stockholm
archipelago in late August at calm sunrise, with soft Baltic light, muted blue
green water, and a quiet upper-left area for headline text. The main subject
should sit center-right so the image survives mobile cropping. Shot with a
24mm wide-angle lens in natural light. No people, no boats close to camera, no
text, no oversaturated colors.
```

## Prompt language notes

- Imagen prompting guidance emphasizes **subject**, **context/background**, and
  **style**.
- Imagen currently documents **English prompts** for image generation. When the
  working brief is in another language, translate the final generation prompt to
  clear English before calling the helper script.
- Short prompts are useful for quick exploration; longer prompts are better when
  brand fit, webpage placement, and location realism must all be held together.
- Prefer crisp natural language over comma-stuffed keyword piles.

## Short vs long prompts

Use a **shorter prompt** when:

- exploring visual directions quickly
- testing broad subject choices
- checking general model behavior

Use a **longer prompt** when:

- the image must fit a specific webpage placement
- the brand palette and tone matter
- the location needs to feel geographically right
- you need reliable overlay space or crop behavior

The goal is not maximum length. The goal is enough detail to remove ambiguity.

## Photography modifiers that matter

Useful prompt levers from Google's guidance:

- **Camera distance:** close-up, mid-shot, wide landscape view, far away
- **Camera angle:** eye level, low angle, aerial, from below
- **Lighting:** natural light, diffused light, golden hour, cool overcast, misty
- **Lens feel:** 16mm wide-angle, 24mm wide-angle, 50mm normal lens, 85mm,
  macro, telephoto
- **Depth of field:** shallow depth of field, deep focus, crisp foreground to
  background
- **Quality cues:** high-quality, HDR, 4K, documentary-realistic

## Realism levers for outdoor work

These details usually make the biggest difference:

1. **Time of day**  
   Early morning fog, low evening sun, overcast midday light, blue hour, and
   midnight sun all produce very different believable results.
2. **Season**  
   "Late September" is much stronger than "autumn." "Early May after snowmelt"
   is stronger than "spring."
3. **Atmosphere**  
   Mist, sea haze, light drizzle, dry cold air, peat-dark still water, and
   wind-rippled grass all make scenes feel observed rather than generic.
4. **Landscape nouns**  
   Ask for granite skerries, fell birch, reindeer lichen, beech forest, rauks,
   lake reeds, moraine hills, or cloudberry tundra instead of generic forest and
   mountain language.

## Placement-aware prompt additions

Add layout instructions directly into the prompt.

Examples:

- **Hero:** "Leave the upper-left third calm and text-safe with soft sky and
  minimal texture."
- **Card:** "One clear subject that remains readable at small size."
- **Thumbnail:** "Center-weighted subject with strong silhouette and immediate
  recognizability."
- **Background:** "Low-salience texture, gentle contrast, no dominant focal
  point, suitable behind UI."

## Palette and color instructions

Extract color guidance from `/Brand` and `/Design` and translate it into prompt
language.

Useful prompt patterns:

- color palette of muted forest greens, cool slate blues, and soft birch whites
- restrained saturation and cool Nordic temperature
- subtle warm amber light, but overall desaturated documentary color grading
- keep the palette earthy and premium, avoid neon accents
- use soft coastal blue-grey water and weathered granite pinks

Good color direction is:

- descriptive
- tied to the brand mood
- tied to the scene
- tied to what the webpage needs visually

Bad color direction is:

- raw hex code dumping with no interpretation
- asking for too many equal colors
- mixing contradictory palette instructions

Translate tokens into image language rather than copying them literally.

## Exclusions

For Imagen 4, use natural-language exclusions inside the prompt.

Examples:

- no people
- no signage
- no dramatic fantasy colors
- no alpine chalet architecture
- no tropical vegetation
- no visible roads
- no overly polished commercial look

## Iteration pattern

The skill should iterate at the **agent** level.

Use the first prompt to establish:

- location
- mood
- composition
- realism level

Then refine with small deltas:

- "Keep the scene, but reduce saturation and make the light flatter."
- "Keep the composition, but move the visual weight slightly right to free more
  copy space on the left."
- "Keep the mood, but make the terrain more typical of northern Swedish tundra."
- "Keep the landscape, but remove the distant buildings."

When refining, change only a few things at once:

- color and grading
- focal point placement
- amount of negative space
- weather and atmosphere
- realism level

Do not rewrite the entire prompt unless the concept itself is wrong.

## Text in images

Use text-in-image guidance only when the asset truly needs embedded text, such
as posters, magazine-style graphics, or ads.

Official Imagen guidance suggests:

- keep text short
- aim for roughly 25 characters for best results
- use only a few separate phrases
- describe placement and style, then iterate

For most webpage imagery, prefer **overlay text in the product UI** rather than
prompting text into the image.

## Recommended default model

Use Imagen 4 Ultra when quality matters most.

Current documented Imagen model codes:

- `imagen-4.0-ultra-generate-001`
- `imagen-4.0-generate-001`
- `imagen-4.0-fast-generate-001`

If model names change, check:

- https://ai.google.dev/gemini-api/docs/models

## Model behavior that affects prompting

- **Ultra** is the highest-quality Imagen 4 variant and especially strong for
  refined, professional-grade outputs.
- **Ultra generates one image at a time**, so prompt quality matters more than
  "generate many and choose later."
- Supported aspect ratios documented for Imagen are:
  - `1:1`
  - `3:4`
  - `4:3`
  - `16:9`
  - `9:16`
- Supported `imageSize` values documented for supported Imagen 4 models are
  `1K` and `2K`.

## Good prompt checklist

Before finalizing a prompt, confirm it includes:

- a clear image type
- a real subject
- a real place or region type
- a clear season and light condition
- a communication goal
- a palette direction tied to brand/design
- a placement-aware composition instruction
- one main photographic direction
- a few sharp exclusions

If the prompt could fit any stock image library search, it is not specific
enough yet.

## Common failure modes

Avoid:

- **generic beauty language** with no real scene lock
- **keyword stuffing** that reads like a search query
- **too many equally important subjects** in one frame
- **conflicting style instructions** such as documentary realism plus glossy
  fantasy color at the same time
- **palette ambiguity** where the brand wants one feel but the prompt asks for
  another
- **layout-blind prompting** that ignores text space and crop behavior

## Reusable prompt skeleton

```text
A [image type] of [subject] in [exact setting], during [season] at
[time of day], with [weather / atmosphere]. It should communicate
[message / page purpose]. Use a palette of [dominant hues / accents /
saturation / temperature]. Composition: [negative space / focal point /
crop behavior / subject prominence]. Photography: [lens / angle / focus /
light]. Keep it [realism / finish cues]. Avoid [exclusions].
```
