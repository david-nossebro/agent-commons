# Google AI Studio Image Workflow

This reference explains how the bundled helper script works and how to use it.

## Primary sources

1. Google Gemini API docs, image generation
   - https://ai.google.dev/gemini-api/docs/image-generation
2. Google Gemini API docs, Imagen
   - https://ai.google.dev/gemini-api/docs/imagen
3. Google Gemini API docs, API keys
   - https://ai.google.dev/gemini-api/docs/api-key
4. Google Gemini API docs, libraries
   - https://ai.google.dev/gemini-api/docs/libraries
5. Google Gemini API model page, Imagen 4
   - https://ai.google.dev/gemini-api/docs/models/imagen
6. Google Gemini API model page, Gemini 3 Pro Image Preview
   - https://ai.google.dev/gemini-api/docs/models/gemini-3-pro-image-preview
7. Google Gemini API model page, Gemini 3.1 Flash Image Preview
   - https://ai.google.dev/gemini-api/docs/models/gemini-3.1-flash-image-preview

## Script location

```text
scripts/generate-image.py
```

## Setup

The script supports these key sources in priority order:

1. `GOOGLE_API_KEY`
2. `GEMINI_API_KEY`
3. `.gemini-config` in the current directory
4. `~/.config/gemini/config`
5. `~/.gemini-config`

Config files use simple `KEY=value` lines.

Minimum config:

```text
GEMINI_API_KEY=your-key-here
```

## Default model

The script defaults to:

```text
imagen-4.0-ultra-generate-001
```

Adjust if model names change.

## Supported model families

The helper currently supports these documented model codes:

- `imagen-4.0-ultra-generate-001`
- `imagen-4.0-generate-001`
- `imagen-4.0-fast-generate-001`
- `gemini-3-pro-image-preview`
- `gemini-3.1-flash-image-preview`

It uses one CLI entrypoint and branches by model family:

- **Imagen models** -> `:predict`
- **Nano Banana models** -> `:generateContent`

For Nano Banana image settings, the helper sends:

- `generationConfig.imageConfig.aspectRatio`
- `generationConfig.imageConfig.imageSize`

This is intentionally different from the Imagen request shape.

## Command pattern

```bash
uv run scripts/generate-image.py \
  --model imagen-4.0-ultra-generate-001 \
  --aspect-ratio 16:9 \
  --image-size 2K \
  "A realistic outdoor photo ..."
```

Nano Banana example:

```bash
uv run scripts/generate-image.py \
  --model gemini-3-pro-image-preview \
  --aspect-ratio 16:9 \
  --image-size 2K \
  "A realistic outdoor campaign image ..."
```

## Useful options

- `--prompt-file PATH` to read the prompt from a file
- `--aspect-ratio` to match the webpage placement
- `--image-size` for supported Imagen sizes
- `--number-of-images` for supported models
- `--person-generation` to allow or block people
- `--reference-image PATH` to include one or more reference images for Nano
  Banana models
- `--output PATH` to control the output file path
- `--model` to choose between Imagen 4 Ultra / Standard / Fast and the latest
  Nano Banana Pro / Flash models

## Response handling

The helper handles two response shapes:

- **Imagen** returns `predictions` with base64-encoded image bytes
- **Nano Banana** returns candidate parts that may include text and inline image
  data

The helper decodes image outputs and writes them to a local output directory
under the user's state directory unless `--output` is provided.

## Nano Banana config behavior

The Nano Banana `generateContent` path does **not** use the same image-setting
shape as the helper's Imagen path.

In this helper, Nano Banana image options are sent through:

```json
"generationConfig": {
  "responseModalities": ["TEXT", "IMAGE"],
  "imageConfig": {
    "aspectRatio": "16:9",
    "imageSize": "2K"
  }
}
```

This was verified against the live Gemini API after the older
`responseFormat.image` shape was rejected for Nano Banana.

## Important limitations

- The helper script stays **single-run and agent-driven** even though Nano
  Banana supports conversational image workflows.
- Imagen remains the cleanest one-shot path for pure text-to-image generation.
- Nano Banana supports richer multimodal editing, but the skill should still
  make the agent reason about placement, communication goal, and palette first.
- Iteration belongs in the **agent**:
  1. inspect `/Brand` and `/Design`
  2. build the prompt
  3. run the helper
  4. review the result
  5. rewrite the prompt if needed
  6. run the helper again
- Imagen 4 Ultra should be treated as **one image at a time**.
- Supported documented Imagen aspect ratios are:
  - `1:1`
  - `3:4`
  - `4:3`
  - `16:9`
  - `9:16`
- Nano Banana Flash docs currently list these aspect ratios:
  - `1:1`
  - `1:4`
  - `1:8`
  - `2:3`
  - `3:2`
  - `3:4`
  - `4:1`
  - `4:3`
  - `4:5`
  - `5:4`
  - `8:1`
  - `9:16`
  - `16:9`
  - `21:9`
- Imagen sizes are documented as `1K` and `2K`.
- Nano Banana Flash docs currently list `512`, `1K`, `2K`, and `4K`.

## Recommended usage inside the skill

1. inspect `/Brand` and `/Design`
2. choose the model family that fits the task
3. build a placement-aware, palette-aware, location-aware prompt
4. choose aspect ratio from the design context
5. translate the final generation prompt to English if needed
6. add reference images if the Nano Banana workflow needs them
7. run the script
8. review the result
9. iterate with a small delta prompt if needed

## Model-selection shorthand

- **Imagen 4 Ultra**: best default for premium one-shot outdoor photography
- **Nano Banana Pro**: use for design-heavy, text-sensitive, or reference-driven
  image work
- **Nano Banana Flash**: use for faster iteration and broader conversational
  image generation workflows
