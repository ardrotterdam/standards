# Recipe: review site

**Copy of:** racketkopen.nl, repository `ardrotterdam/racketkopen`
**Use it for:** an independent review and comparison site that earns through affiliate links.
**Example from Ard:** golfclubskopen.nl, the same idea for golf clubs. An example, not a started project.
**Checked against the code:** 21 December 2026

When Ard says "the same as RacketKopen", this is what he means.

## Ingredients

| Part | Tool |
|---|---|
| Website | Next.js 16 (App Router), React 19, TypeScript |
| Styling and motion | Tailwind CSS 4, Motion, Geist font, Lucide icons |
| Reviews and articles | Markdown files in `content/` |
| Product data | One file, `lib/catalog.ts`, as the single source of truth |
| Newsletter | Supabase for storage, Resend for email, with a confirmation step |
| Hosting and daily clean-up job | Vercel |
| Measuring | Google Analytics with cookie consent and an affiliate click event, Google Search Console |
| Search engines | Sitemap, robots file and an IndexNow script |
| Income | Affiliate links (RacketKopen: Amazon and Decathlon) |

## Steps

1. Ard confirms the name, the domain, the language and that he wants to start.
2. Read [`CORE-WORKFLOW.md`](../../CORE-WORKFLOW.md) and the RacketKopen `AGENTS.md`.
3. Create a private repository. Copy the technical structure, not the content.
4. Give the new brand its own `design-dna/`. Two brands should not look alike.
5. Create `second-brain/README.md` with the strategy and the rules of the new brand.
6. Set up fresh Supabase, Resend, Vercel, Analytics and Search Console settings. Never reuse RacketKopen keys.
7. Apply for the affiliate programmes and put the new tracking codes in.
8. Fill the catalog with checked products, then publish the first pages.
9. Run `seo-toolkit` before launch. See [SEO](../seo.md).

## Copy

- The one-file catalog, with every buy button reading from it.
- The review status system: a page only says "tested" when a real person tested the product.
- The rule against invented scores, quotes, testers and prices.
- The automatic tests that run before every build.

## Do not copy

- Testers, scores, texts and photos. They belong to RacketKopen.
- Brand colours, logo and tone.
- Affiliate tags and account settings.
- The contact form as it is now. It still refers to Web3Forms. Use Resend from the start.
- Padel facts, such as playing levels and racket shapes. Every sport needs its own.
