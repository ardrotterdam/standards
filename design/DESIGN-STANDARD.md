# Design Standard

The quality bar every project must reach, and the specific things that stop it from getting there.

This document is **normative**: it describes what the result must be. It does not describe how to arrive at it. The process (intake, positioning, research, concept, structure, DNA, build) lives in the `flagship-design` skill and runs in Claude.

Read this before touching any UI. The quality standard is global. Individual rules are applied where relevant to the project type, interface, and task. That does not lower the bar for websites, ecommerce, landing pages, or public-facing products.

---

## 1. The three layers

Confusing these is the most common failure.

| Layer | Where it lives | What it does |
|---|---|---|
| **Standard** | this file, shared across all projects | defines the quality bar. Identical everywhere. |
| **Brand governance** | `COMPANY-DNA.md` in the project | names, logo, official colors. Prevents mistakes. |
| **Design DNA** | `design-dna/DESIGN-DNA.md` in the project | the actual design decisions for this project. Where distinctiveness lives. |

The standard is the entry requirement, not the differentiator. Every project meets it, and meeting it is what makes a project competent rather than remarkable. What makes a project remarkable is its own DNA.

When two of these conflict, the more specific one wins: brand governance beats the standard, and the project DNA beats both on anything the DNA explicitly decided. When a conflict appears, report it rather than resolving it silently.

## 2. The quality bar

Non-negotiable on every project.

- **Typography leads.** A characterful display face and a refined body face, on a strict scale, with real contrast between them.
- **One signature idea.** A single concept that runs through the whole site and that a visitor would describe to someone else.
- **Motion is authored.** Deliberate easing curves, a duration ladder, and a reason for every movement.
- **Lighthouse 95+** on all four axes, measured on mobile throttling.
- **Fully accessible.** Keyboard navigation, visible focus states, `prefers-reduced-motion` respected, contrast verified in the browser.
- **Cohesive from favicon to 404.** The small surfaces are where craft becomes visible.
- **Mobile is choreographed**, not merely stacked.

Reference level: work that a top-tier studio would ship. Rituals, Apple, Aesop, Linear, Stripe.

## 3. The anti-generic list

These are the tells of machine-made work. Avoiding them is not sufficient for award-level design, but committing them makes it impossible.

### Motion
- Default easing (`ease`, `ease-in-out`, `linear`, Tailwind's `transition-all`). Real curves have character; defaults have none.
- Everything animating at the same speed. A duration ladder is what makes motion feel authored.
- Fade-in-up on every section, at the same scroll offset.

### Typography
- A typeface chosen because it is everywhere. The durable check is not a banned list but a question: is this pairing currently on every third site?
- A scale where the largest heading is only twice the body size. Award-level layouts use extreme contrast, often 6x or more.
- Centered text for anything longer than two lines.

### Color
- Purple-to-blue gradients, and anything resembling a default AI product.
- Pure `#000` and pure `#fff`. Neutrals must carry a tint.
- More than one *accent*. Semantic colors (in stock, sale, error, warning, success) are a separate system that commerce genuinely needs. Keep them visibly distinct from the accent so neither dilutes the other.

### Layout
- Every section with identical vertical padding. Rhythm requires variation.
- A grid where every cell is the same size. Asymmetry should be systematic, not absent.
- The symmetric hero: centered headline, centered subtitle, two buttons, gradient blob. The single most recognisable AI-generated layout.
- Three feature cards in a row, each with an outlined icon in a rounded square.

### Commerce specifically
The most common project type here, and its tells are different.
- The four-up product grid where every card is photo-large and data-small, while the visitor came to compare data.
- A filter sidebar that only removes results, never shows where a product sits relative to the field.
- The star rating row, the "others also viewed" carousel, the sticky add-to-cart bar, all in their default form.
- A comparison page built as parallel columns of the same table, forcing the visitor to subtract with their eyes. Difference should be spatial.
- Product photography straight from supplier feeds: different backgrounds, scales and crops next to each other.

### Content
- Placeholder-flavoured copy ("Empower your workflow", "Built for modern teams").
- Stock photography that looks like stock photography.
- Em dashes and en dashes. Not used in any project.
- A footer treated as leftovers. Award juries read footers.

## 4. Execution density

The most common way a project fails is not a bad concept. It is a good concept executed too thinly. The symptom is specific: everything is technically correct, the tokens are right, the concept is visible, and it still feels flat and bare next to work you admire.

The instinct then is to question the concept. That is almost always wrong, and it costs weeks. The gap is density.

**Density is not more elements.** Adding sections, cards and icons makes a page busier, not better. Density is **more finish on the same elements**.

A surface in flagship work rarely has one property. A metal panel is not a grey rectangle: it has a gradient implying a light source, a bright top edge where that light catches, a shadow lifting it off the background, and a reflection that moves. A paper canvas is not a beige fill: it has grain, a hairline frame, and texture that survives at 400% zoom. That is four or five decisions where a thin execution made one.

Where density comes from, in order of impact:

1. **Material credibility.** If the concept claims a material, every property of that material must be present. Half a material reads as a color choice.
2. **Edge treatment.** Hairlines, light edges, insets, rules. Edges are where craft becomes visible.
3. **Depth.** Shadows actually cast rather than uniformly applied, and elements that sit on top of other elements rather than beside them.
4. **Micro-typography.** Eyebrow labels, serial numbers, captions, tabular figures, small caps. These carry the concept's vocabulary into places nobody looks, which is exactly why they work.
5. **Scale contrast.** Thin executions hover around one or two sizes. Confident ones move between very large and very small with little in between.

Check on any finished section: count the deliberate visual decisions. Fewer than three and it is too thin, however correct it is.

## 5. Token discipline

Every value comes from `design-dna/DESIGN-DNA.md`. No exceptions, and no invented in-between values.

This rule carries more weight than it appears to. A coding agent asked to build a component without exact values will produce *plausible* values, and plausible values are how a site drifts into genericness one component at a time. Nothing looks wrong at any single step, and the result is average.

When a needed value is missing from the DNA, stop and ask for it. Do not interpolate.

## 6. Motion baseline

Concrete floors that apply everywhere, unless the project DNA overrides them deliberately.

**Easing.** Pick two curves per project, one for entrances and one for interface states. More than two and motion stops feeling authored.

```css
--ease-out-expo:     cubic-bezier(0.16, 1, 0.30, 1);
--ease-out-quart:    cubic-bezier(0.25, 1, 0.50, 1);
--ease-in-out-quart: cubic-bezier(0.76, 0, 0.24, 1);
--ease-out-circ:     cubic-bezier(0, 0.55, 0.45, 1);
```

**Duration ladder.** Micro (hover, focus, press) 120 to 200ms. Element (card, dropdown, accordion) 350 to 600ms. Section (hero, pinned sequence) 800 to 1400ms. Page transition 600 to 900ms.

**Stagger.** 40 to 70ms between words, 80 to 120ms between cards. Beyond 150ms it reads as slow rather than choreographed.

**Performance.** Only `transform` and `opacity` reach 60fps reliably. Entrance distances of 16 to 40px read as expensive; 100px reads as cheap.

**Reduced motion.** Content still arrives, just without the movement. Never leave an element stranded at `opacity: 0` because its reveal was disabled.

## 7. Tensions worth naming

Real, and pretending otherwise produces bad advice.

- **Motion versus performance.** Mandatory motion and Lighthouse 95+ pull against each other, especially with scroll choreography. Resolve per project: CSS scroll-driven animation before GSAP, libraries loaded only on the pages that use them, a stated budget rather than a hope.
- **Signature versus conversion.** An unusual presentation can cost clicks early, because visitors scan for shapes they know. On commerce, keep the conventional view available and test the unconventional one rather than assuming.
- **Redesign versus rankings.** A rebuild is where good design destroys existing value. See `seo/SEO-MASTER.md`. Redirect maps and per-page verification are design work, not an afterthought.

## 8. Definition of done

A page is finished when all of the following are true.

- [ ] Every value traces back to `design-dna/DESIGN-DNA.md`
- [ ] The signature moment is present, or its absence here is deliberate and noted
- [ ] Density check passed: three or more deliberate visual decisions per section
- [ ] Nothing from the anti-generic list is present
- [ ] Motion uses the project's two curves and the duration ladder
- [ ] Reduced motion verified, with no stranded elements
- [ ] Keyboard reachable, focus visible, contrast verified in the browser
- [ ] Lighthouse 95+ on mobile throttling
- [ ] Existing URLs, ids, analytics hooks and form endpoints untouched
- [ ] Opened cold on a phone: does it deliver the project's positioning sentence within four seconds?
