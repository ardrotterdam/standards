# SEO Master Guidelines

The rules that protect and grow organic traffic across all projects.

This document exists mainly because of one recurring situation: **a site that already ranks is about to be rebuilt.** That is when years of accumulated value gets destroyed in an afternoon, by changes that look harmless in a diff. Section 1 is therefore the most important part of this file, and the rest supports it.

---

## 1. Rebuilds and migrations

A design rebuild is the single highest-risk event in a site's life. Rankings are attached to URLs, and URLs are the thing a rebuild casually changes.

### The rule

**Every URL that exists today either still works after launch, or returns a 301 to its closest equivalent.** No exceptions, including URLs you think nobody uses.

### Before starting

1. **Export the full URL inventory.** From the sitemap, from the crawl, and from Search Console (Pages report, last 12 months). The third source matters most: it contains URLs that rank and get traffic but are missing from the sitemap.
2. **Export the ranking pages.** Search Console, last 3 and 12 months, sorted by impressions and by clicks. These are the pages that get verified individually before launch, not sampled.
3. **Export the top queries per page.** You need to know what each page ranks *for*, because that determines whether a redirect target is genuinely equivalent.
4. **Note everything invisible.** Search Console verification files (for example `google35f52431099f8fc7.html` in the site root), DNS verification records, `robots.txt` rules, structured data, canonical patterns, analytics ids. These disappear silently during a rebuild and nobody notices until traffic drops.
5. **Screenshot the baseline.** Impressions, clicks, average position for the site and for the top 20 pages. Without a baseline you cannot tell recovery from decline.

### The redirect map

Build it as a file in the repo, not in someone's head.

- **301, never 302.** A 302 says "temporary" and does not pass authority the same way.
- **One hop maximum.** Chains bleed value and slow crawling. If A points to B and B later points to C, update A to point at C directly.
- **Point at the closest equivalent**, never blanket-redirect everything to the homepage. A redirect to an irrelevant page is treated as a soft 404 and loses the value entirely.
- **A page with no equivalent gets a 410**, not a silent 404 and not a homepage redirect.
- **Keep the map forever.** Old redirects stay in place. There is no expiry date on an inbound link.

### Trailing slashes, www, and protocol

Pick one form of each and enforce it. Every alternative form 301s to the canonical one.

This is a frequent quiet killer on Vercel, because the platform's trailing-slash behaviour can differ between a static site and a framework build. Verify the actual response after a stack change with `curl -I`, do not assume the config carried over.

### Verify before launch, not after

The pre-launch gate, all of which must pass:

- [ ] Every URL from the inventory resolves 200 or 301, checked automatically
- [ ] No redirect chains longer than one hop
- [ ] Titles and meta descriptions carried over deliberately, not regenerated
- [ ] Canonical tags present and self-referential on every indexable page
- [ ] `sitemap.xml` regenerated, containing only indexable canonical URLs
- [ ] `robots.txt` correct, and not blocking anything that should be indexed
- [ ] Structured data intact and validating
- [ ] Search Console verification still working
- [ ] Analytics firing, same property, same id
- [ ] Internal links updated to final URLs, so no internal link goes through a redirect
- [ ] The ranking pages from step 2 opened individually and compared to the old version

### After launch

- Submit the new sitemap in Search Console the same day.
- Watch the Pages report daily for a week, then weekly for a month.
- A dip in the first two weeks is normal. A dip that is still there after six weeks is a problem, and the first place to look is the redirect map.

## 2. Technical baseline

Applies to every project, not only rebuilds.

- **One canonical version** of every page, with a self-referential canonical tag.
- **`robots.txt` blocks crawling, not indexing.** This is the most common technical misunderstanding. A page blocked in `robots.txt` can still appear in results, sourced from links, and Google cannot see the `noindex` because it is not allowed to fetch the page. To remove a page from the index, allow crawling and use `noindex`.
- **`sitemap.xml` contains only indexable, canonical, 200-returning URLs.** No redirects, no `noindex` pages, no parameter variants.
- **Core Web Vitals are ranking-relevant.** LCP under 2.5s, CLS under 0.1, INP under 200ms, measured on mobile. The design standard's Lighthouse 95+ requirement covers this if it is actually measured on throttled mobile rather than desktop.
- **Structured data** where it applies: `Organization` sitewide, plus `Product` and `AggregateRating` for commerce, `Course` for training, `Article` for editorial, `FAQPage` for genuine FAQs, `BreadcrumbList` for hierarchy. Mark up what is actually visible on the page, never what is not.
- **HTTPS everywhere**, HSTS on, no mixed content.
- **Custom 404** that returns an actual 404 status. A soft 404 (a "not found" page returning 200) is worse than a hard one.

## 3. Structure and internal linking

Site structure is an SEO decision before it is a design decision, which is why it belongs in phase 4 of the design process rather than at the end.

- **URLs describe content, in the site's primary language**, lowercase, hyphenated, without dates or ids where avoidable. Short beats clever.
- **Depth matters.** Anything important should be within three clicks of the homepage.
- **Internal links are the strongest lever you fully control.** Link from strong pages to the pages you want to rank, with descriptive anchor text. "NEBOSH IGC opleiding" beats "lees meer".
- **One page per intent.** Two pages targeting the same query compete with each other and both lose. When you find a pair, merge them and 301 the weaker one.
- **Breadcrumbs** on anything deeper than one level, marked up.

## 4. Commerce specifics

- **Faceted navigation is the biggest crawl risk in any shop.** Filters multiply URLs endlessly. Decide explicitly which facet combinations may be indexed (usually: a single valuable facet like brand or category), and give everything else `noindex, follow` with a canonical to the clean category. Do not solve this with `robots.txt` alone, for the reason in section 2.
- **Some filter pages deserve to rank** and should be treated as real landing pages with their own title, intro copy and internal links. "Padel rackets voor gevorderden" is a search query; treat it like one.
- **Out-of-stock products keep their URL.** Do not delete or redirect them while they still rank. Show the status and offer alternatives on the same page.
- **Product variants**: one canonical product page, variants as parameters pointing back to it.
- **Pagination**: self-referential canonicals on each page, never a canonical to page one, and make sure paginated items are reachable.
- **Unique product copy** wherever the effort is affordable. Supplier feed descriptions duplicated across every shop in the market rank for nothing.

## 5. International

Relevant where a project runs in several languages.

- **One URL per language**, with a clear pattern: subdirectories (`/nl/`, `/de/`) are the simplest to run on one domain.
- **`hreflang` must be reciprocal and complete.** Every language version lists every other version *including itself*. A missing return reference invalidates the whole set.
- **Include `x-default`** pointing at the language selector or the primary version.
- **Translate genuinely.** Machine translation without human review reads as low quality to both readers and search engines, and the keyword research does not transfer: the term people search in German is often not the literal translation of the Dutch one.
- **Keyword research per language**, not per translation.

## 6. Content

- **One page, one intent.** Write for the question behind the query, not for a keyword.
- **Answer first.** The direct answer goes near the top; the depth follows. This serves both readers and featured snippets.
- **Titles under about 60 characters**, meta descriptions around 150 to 160. The description does not affect rankings but strongly affects clicks, which does affect everything.
- **Original material outranks rewrites.** Own analysis, own measurements, own photography, own experience. This is also the only durable defence as generic AI content floods every category.
- **Update rather than accumulate.** Refreshing a page that already ranks usually beats publishing a new one on the same topic, and avoids competing with yourself.
- **Dates matter for freshness-sensitive queries.** Show a real last-updated date, and make it real.

## 7. Measurement

- **Search Console is the primary source.** Analytics tells you what happened after the click; Search Console tells you what happened before it.
- **Track position for the queries that matter**, not vanity totals. Ranking #1 for the brand name means nothing.
- **Watch the Pages report** for pages dropping out, which is the earliest warning of a technical problem.
- **Annotate changes.** When traffic moves, the first question is always what changed and when. Keep a short log per project.

## 8. The rule that overrides the rest

**A page that ranks and produces leads is not a design opportunity.**

When a site is performing, the burden of proof sits with the change, not with leaving it alone. Rebuild it when there is a reason beyond aesthetics, do it with the full redirect discipline in section 1, and verify per page rather than by sampling.

Build the award-level work in the projects where there is nothing to lose yet. There are always plenty of those.
