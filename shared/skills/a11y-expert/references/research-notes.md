# A11y Expert Research Notes

This file captures the main guidance used to shape the `a11y-expert` skill.
It is not a complete accessibility standard. It is a compact working reference
for creating strong agent instructions.

## Primary sources reviewed

1. W3C WAI, "Accessibility in Context"
   - https://www.w3.org/WAI/fundamentals/accessibility-intro/
2. W3C WAI, "Web Content Accessibility Guidelines (WCAG) Overview"
   - https://www.w3.org/WAI/standards-guidelines/wcag/
3. W3C WAI, "ARIA Authoring Practices Guide"
   - https://www.w3.org/WAI/ARIA/apg/
4. MDN Web Docs, "Web Accessibility"
   - https://developer.mozilla.org/en-US/docs/Web/Accessibility
5. WebAIM, "Contrast and Color Accessibility"
   - https://webaim.org/articles/contrast/
6. WebAIM, "Creating Accessible Forms: Accessible Form Controls"
   - https://webaim.org/techniques/forms/controls

## Core findings that shaped the skill

### 1. Accessibility is a quality baseline, not a niche add-on

WAI emphasizes that accessibility is essential to quality web experiences and
benefits people across disability, device, context, age, and temporary
limitations. The skill therefore treats accessibility as default engineering
quality work rather than optional polish.

### 2. WCAG 2.2 is the baseline standard

WAI positions WCAG 2.2 as the current standard with the POUR model:

- Perceivable
- Operable
- Understandable
- Robust

The skill uses WCAG 2.2 AA as the default target and expects outputs to map
issues to user impact first, with WCAG references used to anchor the guidance.

### 3. Native HTML should be preferred over ARIA

MDN and WAI APG both reinforce that semantics should come from HTML first.
Custom ARIA patterns require more than roles: they also require correct
keyboard behavior, states, names, and predictable focus management.

This led to several skill rules:

- prefer button, link, label, fieldset, legend, heading, and landmark elements
- use ARIA only when native semantics are insufficient
- never treat ARIA as a shortcut for broken markup

### 4. Keyboard accessibility is fundamental

WAI and MDN both frame keyboard access as core, not optional. APG patterns are
explicitly built around keyboard interaction models.

This shaped the skill to prioritize:

- keyboard reachability
- visible focus
- logical focus order
- no keyboard traps
- deliberate focus management for overlays and route changes

### 5. Accessible names and descriptions are one of the biggest failure points

The ARIA APG highlights accessible names and descriptions as a core author
responsibility. Many broken experiences come from unlabeled controls,
ambiguous icon buttons, helper text that is visible but not announced, or state
that is visible but not exposed.

The skill therefore includes a specific review area for:

- labels
- accessible names
- descriptions
- programmatic state exposure

### 6. Forms need stronger structure than many teams realize

WebAIM's guidance highlights practical form pitfalls:

- labels must be programmatically associated
- radios and checkbox groups often need fieldset and legend
- required fields should not rely on an asterisk alone
- error states need clear messaging and machine-readable invalid state
- jump menus triggered on selection change are problematic

This drove the form section of the skill toward very specific implementation
rules instead of vague "make the form accessible" language.

### 7. Contrast requirements go beyond text

WebAIM's contrast guidance usefully clarifies:

- 4.5:1 minimum contrast for normal text at Level AA
- 3:1 minimum for large text
- 3:1 non-text contrast for user interface components and graphics that users
  need to perceive
- color alone must not convey meaning

This led to explicit skill guidance covering text, icons, controls, state cues,
focus indicators, and non-text contrast.

### 8. Automation is necessary but insufficient

WAI explicitly notes that no tool alone can determine whether a site meets all
accessibility requirements. Human evaluation remains necessary.

The skill therefore separates:

- automated audits for fast detection
- manual keyboard checks
- focus reviews
- screen-reader-oriented checks
- zoom, reflow, and motion checks

### 9. Accessibility work should be framed around user impact

The strongest public guidance does not stop at rule citations. It explains how
poor design creates barriers for real people. That is important for agent
outputs too.

This shaped the skill to require outputs that explain:

- who is blocked or harmed
- what behavior is broken
- what concrete fix resolves it

## Practical heuristics baked into the skill

- Semantics before ARIA
- Fix root causes before adding labels or workarounds
- Prefer simpler native components over custom widgets
- Keep focus visible and predictable
- Avoid color-only meaning
- Respect reduced motion, zoom, and reflow
- Be honest about what still needs manual verification

## Why the skill is intentionally broad

Accessibility tasks rarely arrive with perfect scoping. Users often ask for:

- an audit
- a fix
- an accessible component
- a form review
- a modal review
- help understanding why a pattern is inaccessible

The skill was written to handle all of those while staying practical and
implementation-oriented. It is broad in scope, but specific in workflow,
principles, and output structure.
