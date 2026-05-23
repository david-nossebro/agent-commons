# Webpage Image Direction

Use this reference to turn webpage placement into prompt instructions.

## Primary sources

1. Nielsen Norman Group, image-focused design
   - https://www.nngroup.com/articles/image-focused-design
2. Interaction Design Foundation, visual hierarchy
   - https://www.interaction-design.org/literature/topics/visual-hierarchy
3. WebAIM, contrast guidance
   - https://webaim.org/articles/contrast/
4. W3C WAI, image tutorials
   - https://www.w3.org/WAI/tutorials/images/
5. web.dev, LCP
   - https://web.dev/articles/lcp
6. web.dev, responsive images
   - https://web.dev/articles/serve-responsive-images

## Core idea

For the web, an image is a layout component.

That means the prompt should not only describe the scene. It should also
describe:

- what the image should communicate in that exact placement
- where the visual weight should sit
- where negative space should remain
- how the crop should survive across breakpoints
- how busy or calm the text-overlay zone should be

Before writing the prompt, answer:

```text
What should this image communicate here?
```

If that is unclear, the prompt is premature.

## Placement patterns

### Hero banner

Usually needs to communicate:

- the page promise
- the emotional tone of the experience
- the kind of world the product belongs to

Prompt toward:

- wide composition
- one strong focal point
- quiet negative space for the headline and CTA
- subject positioned away from the extreme crop edges
- composition that still works when cropped tighter on mobile

Useful prompt language:

- leave the upper-left third quiet for text
- keep the main visual weight center-right
- broad horizontal composition that survives mobile crop
- calm sky / mist / water area for overlay text
- no fine visual noise in the text zone

### Card image

Usually needs to communicate:

- one clear feature, topic, destination, or content category
- enough specificity that the card is understandable at a glance

Prompt toward:

- one clear subject
- strong readability at small size
- simple midground and background
- stable center-weighted crop

Useful prompt language:

- one dominant subject
- legible at small thumbnail scale
- simple background
- centered composition with clean edges

### Thumbnail or article feed image

Usually needs to communicate:

- immediate relevance
- one clear story hook
- enough distinction to earn attention in a feed

Prompt toward:

- immediate recognizability
- compact, center-heavy framing
- simple silhouette
- no tiny secondary details carrying the whole idea

Useful prompt language:

- center-weighted subject
- strong silhouette
- high visual clarity at small size

### Section divider

Usually needs to communicate:

- transition
- pacing
- a supporting mood rather than the main message

Prompt toward:

- panoramic strip feel
- a clean overlay zone
- controlled visual rhythm
- no faces or critical objects near likely crop boundaries

Useful prompt language:

- cinematic horizontal strip
- clean band of mist / sky / water for text overlay
- avoid subjects near the top and bottom crop edges

### Background image

Usually needs to communicate:

- atmosphere
- texture
- brand tone without becoming the main event

Prompt toward:

- low salience
- gentle contrast
- no attention-stealing subject
- soft texture that can sit behind UI

Useful prompt language:

- low-contrast background texture
- subtle natural atmosphere
- no dominant focal point
- suitable behind interface elements

## Prompt heuristics from web curation practice

### 0. Communication goal comes before composition

Start with the message, then choose the scene.

Examples:

- If a hero should communicate **calm credibility**, prompt for stable
  composition, natural light, realism, and visual restraint.
- If a card should communicate **rugged mountain adventure**, prompt for one
  unmistakable outdoor cue rather than a broad scenic collage.
- If a background should communicate **soft Nordic atmosphere**, prompt for low
  salience and mood, not a dramatic subject.

### 1. Negative space is a prompt feature

If the UI needs overlay text, ask for negative space directly.

Examples:

- quiet sky in the upper-left third
- calm water area behind text
- soft fog bank creating a clean text zone
- open snowfield with minimal texture for copy space

### 2. Crop resilience must be requested

Prompts should leave safety margins around the main subject.

Examples:

- keep the subject within the center 60 percent of the frame
- avoid placing the subject flush to the top edge
- allow generous background around the focal point for responsive cropping

### 3. Visual hierarchy matters

The image should support the page goal, not overpower it.

Prompt down excessive noise:

- subdued background detail
- no busy branches behind the headline area
- restrained contrast in overlay region
- one dominant subject only

### 4. Contrast and overlay safety matter

Prompt for zones with stable luminance, not just pleasing color.

Examples:

- keep the copy area tonally even
- avoid bright highlights in the text zone
- use diffuse light for a calmer overlay area

### 5. Performance-aware framing helps later delivery

The skill does not need to solve encoding inside the prompt, but it should avoid
asking for detail that only works at oversized file sizes.

Prefer:

- one strong idea
- readable subject hierarchy
- clear shapes

Avoid:

- many tiny storytelling details that vanish after compression and cropping

## Brand translation cues

Translate brand language into image direction:

- **grounded / calm / premium** -> muted saturation, restrained contrast, wide
  negative space, documentary realism
- **energetic / adventurous** -> stronger motion cues, directional light,
  dynamic weather, still realistic
- **friendly / warm** -> softer light, approachable composition, natural human
  scale when people are included
- **editorial / refined** -> controlled framing, cleaner backgrounds, measured
  color, deliberate whitespace

## Quick brief-to-prompt checklist

Before finalizing a prompt, check:

1. Do I know the exact placement?
2. Do I know what the image should communicate in that placement?
3. Do I know where the text or UI sits?
4. Have I asked for negative space in the correct region?
5. Have I asked for crop resilience?
6. Is the subject clear enough for the intended size?
7. Does the composition support the page instead of competing with it?

If the answer to any of these is no, the prompt is not ready yet.
