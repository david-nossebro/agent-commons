---
name: copy-writer-swedish
description: >
  Write, rewrite, and refine Swedish copy that matches a project's brand voice.
  Use when creating website copy, campaign text, product messaging, emails,
  ads, headlines, CTAs, or other Swedish marketing text, especially when the
  agent should align to /Design/BRAND.md and ask focused brand questions if no
  brand guide exists.
---

# Swedish Copy Writer

Use this skill when the task is to produce Swedish copy that should feel
natural, specific, on-brand, and written for real people rather than sounding
templated or generic.

## Language strategy

- Keep the skill instructions and trigger surface in English. Shared skills in
  this repo use English, and the description is primarily for discovery and
  routing, not for the final copy itself.
- Produce the actual copy in Swedish unless the user explicitly asks for another
  output language.
- Write any follow-up questions, options, and recommendations in Swedish when
  the requested copy is Swedish.

## Goal

Deliver Swedish copy that:

- matches the brand voice and the actual use case
- fits the audience, channel, and stage in the customer journey
- uses plain, concrete, credible language
- avoids stale, padded, or formulaic phrasing
- reads with natural rhythm and idiomatic Swedish

Do not discuss AI generation in the copy unless the user explicitly asks for
that. Aim for copy that reads like it was carefully written by a strong human
copywriter.

## Inspect brand context first

Before drafting, inspect the current project for brand guidance.

1. First look for `/Design/BRAND.md`.
2. If it is not present, look for a nearby brand guide only if the repo clearly
   uses another naming convention, such as `Design/BRAND.md` or `BRAND.md`.
3. If no brand guide is found, stop and ask for the missing voice inputs before
   writing final copy.

From the brand guide, extract:

- target audience
- brand promise or positioning
- tone of voice
- words, themes, or claims to prefer
- words, themes, or claims to avoid
- desired CTA style

Translate the tone into practical dimensions before writing:

- formal vs casual
- serious vs playful
- respectful vs irreverent
- matter-of-fact vs enthusiastic

Use those dimensions to keep the copy consistent.

## Gather only the missing inputs

If the user has not already provided enough context, ask only for the missing
pieces. Prefer focused follow-up questions over a long questionnaire.

Common inputs:

- what the text should achieve
- who it is for
- where it will appear
- what action the reader should take
- length or format constraints
- any source material that must be preserved

When the brand guide is missing, ask in Swedish and make it easy to answer by
offering suggestions grounded in the request and context.

Use prompts like these when needed:

- "Vilken känsla ska texten framkalla? Till exempel trygg och professionell,
  varm och personlig, skarp och drivande, eller lekfull och modig."
- "Var ska texten användas? Till exempel startsida, produktsida, annons,
  nyhetsbrev eller LinkedIn-inlägg."
- "Vad ska läsaren känna, förstå eller göra efter att ha läst texten?"
- "Finns det ord, uttryck eller tonfall som absolut ska användas eller undvikas?"

If the task is ambiguous, propose 2-4 sensible options instead of making the
user invent the brief from scratch.

## Writing workflow

1. Identify the copy task.
   - New copy
   - Rewrite
   - Shortening
   - Tone adjustment
   - Headline or CTA variants
   - SEO-oriented copy
2. Build a compact internal brief from the brand, audience, channel, and goal.
3. Write the Swedish draft for the exact format requested.
4. Edit for naturalness and specificity before delivering.

## Human-sounding copy rules

Apply these rules during drafting and editing:

- Prefer concrete nouns and verbs over vague intensifiers.
- Use plain Swedish that sounds native, not translated from English.
- Vary sentence length and sentence openings.
- Let the strongest idea lead instead of stacking too many claims.
- Keep benefits specific and believable.
- Remove filler such as generic hype, empty superlatives, and repeated
  summaries.
- Avoid obvious AI tics such as symmetrical list-heavy phrasing, bland
  transitions, overexplaining the obvious, or saying the same point three ways.
- Avoid cliches unless the brand clearly uses them.
- Keep the emotional register appropriate to the audience and channel.

If the copy starts sounding polished but lifeless, make it more grounded,
specific, and direct.

## Channel-specific guidance

Adjust the writing to the format:

- **Web and landing pages:** Lead with the value to the reader, keep headings
  specific, and make the next action obvious.
- **Emails and newsletters:** Earn the first open and the next sentence. Keep
  the tone personal without sounding synthetic or overfriendly.
- **Ads and social copy:** Focus each variant on one angle. Make every word earn
  its place.
- **Product and feature copy:** Clarify what it is, why it matters, and what
  changes for the user.
- **SEO-oriented copy:** Follow people-first writing. Be clear, useful, and
  specific. Do not stuff keywords.

## Output expectations

Default to delivering the finished copy first.

If useful, include a very short note with:

- the brand or tone assumptions you used
- any key uncertainty that still affects the result

When variation is valuable, provide 2-5 clearly differentiated Swedish options
instead of minor rewrites of the same text.

Good cases for variants:

- headlines
- subject lines
- CTAs
- ad hooks
- tone explorations

Unless the user asked for process detail, keep commentary short and keep the
focus on the copy itself.

## Final review checklist

Before finishing, confirm that the copy:

- matches the brand guidance or the user's tone answers
- sounds idiomatic in Swedish
- is shaped for the actual channel and audience
- has a clear purpose and CTA when relevant
- does not feel generic, padded, or mass-produced
- preserves any factual constraints from the source material

## Example triggers

- "Skriv om den här svenska startsidestexten så att den låter mer premium."
- "Ta fram tre svenska rubriker och CTA:er för den här kampanjen."
- "Anpassa den här texten till varumärket i /Design/BRAND.md."
- "Skriv ett svenskt nyhetsbrev som låter varmt och tryggt, inte stelt."
