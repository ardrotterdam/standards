# DESIGN-DNA.md template

Write this file into the project as `design-dna/DESIGN-DNA.md`, alongside `BRAND.md` and `REFERENCES.md`. It is the contract every build prompt and every coding agent refers back to.

**Source of truth:** this template is a readable copy of the one inside the `flagship-design` Claude skill, which is what actually produces the document. If the two ever differ, the skill wins. Update the skill first, then refresh this copy.

The test for every line: **could someone implement this without inventing anything?** If a line could be copied into another project unchanged, it is too vague to be useful.

---

```markdown
# [Project] Design DNA

Design decisions for this project. `COMPANY-DNA.md` governs brand identity
(names, logo, official colors) and wins in any conflict. This file governs
how the site looks and moves.

Last updated: [date]

## 1. Positioning

**The sentence:** [what a visitor must feel and believe in four seconds]

**Axis position:** [trust ◄──●───────► spectacle, and one line on why]

**Consequence:** [what this rules out. e.g. "no scroll hijacking, no
experimental navigation; credibility outranks memorability here"]

## 2. Signature moment

**Name:** [a name it can be discussed by]

**What happens:** [one paragraph, concrete, from the visitor's perspective]

**Mechanism:** [how it is built. libraries, triggers, real values]

**Where it appears:**
- Homepage: [how]
- [Page type]: [how]
- [Page type]: [how]

**What it is not:** [the nearest wrong version, named so nobody drifts into it]

## 3. Typography

| Role | Face | Size | Line height | Tracking | Weight |
|---|---|---|---|---|---|
| Display | | | | | |
| H1 | | | | | |
| H2 | | | | | |
| H3 | | | | | |
| Body | | | | | |
| Small | | | | | |

**Scale ratio:** [x.xxx]
**Display break:** [how far the display size departs from the ratio, and why]
**Measure:** [max characters per line for body text]
**Source:** [Fontshare / Google / licensed, plus loading strategy]

## 4. Color

| Token | OKLCH | Hex | Used for |
|---|---|---|---|
| accent | | | |
| neutral-50 | | | |
| ... | | | |

**Neutral tint:** [the hue and chroma carried through the ramp, and why]
**Accent discipline:** [where it is allowed to appear, and where it is not]
**Dark mode:** [yes / no. if yes, whether it is a token swap or a real
second design]

## 5. Motion

**Entrance easing:** [cubic-bezier, named]
**Interface easing:** [cubic-bezier, named]

| Class | Duration | Applies to |
|---|---|---|
| Micro | | |
| Element | | |
| Section | | |
| Page | | |

**Stagger:** [ms, and between what]
**Scroll behaviour:** [native / Lenis, and why]
**Reduced motion:** [what specifically changes]

## 6. Layout and rhythm

**Grid:** [columns, gutter, max width]
**Asymmetry rule:** [the systematic break, stated as a rule]
**Section padding ladder:** [the values, and which section type gets which]
**Breakpoints:** [and what actually changes at each, beyond stacking]

## 7. Imagery

**Treatment:** [grade, crop rules, aspect ratios, any masking]
**Source:** [own photography / commissioned / library, and the standard]
**What is forbidden:** [the specific clichés to avoid for this project]

## 8. Structure

**Page inventory:** [each page type, and what it is for]
**The page that carries the project:** [which one, and the model behind it:
what is being compared, revealed or explained, and how]
**How the signature moment shapes that model:** [not how it decorates it]
**Navigation model:** [how someone gets between page types]

## 9. Components

Only the ones where the signature moment changes the default behaviour.
For each: what it looks like, how it moves, and what must never happen to it.

- **Navigation:**
- **Buttons:**
- **Cards:**
- **Forms:**
- **Footer:**

## 10. Copy

**Voice:** [three adjectives, then one sentence of what that means in practice]
**Person:** [we / je / u, decided once]
**Forbidden:** em dashes, en dashes, [project-specific banned phrases]
**Headline pattern:** [length, whether they use punctuation, sentence case
or title case]

## 11. Non-negotiables

The short list that must survive every future change.

1.
2.
3.
```

---

## Keeping it alive

`DESIGN-DNA.md` is only worth writing if it stays accurate. Two habits keep it honest:

- When a build decision contradicts the DNA, the DNA gets updated or the build gets changed. Never both drift.
- When something in the DNA turns out to be wrong in practice, say so and change it rather than quietly ignoring it. A document nobody follows is worse than none, because it creates false confidence.
