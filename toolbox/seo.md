# Search engine optimization (SEO)

Last checked: 21 December 2026.

## Main tools

### Google Search Console
- **What:** Google's own data on which searches show our pages, at which position, and how many people click.
- **Why:** the primary source. See [`SEO-MASTER.md`](../seo/SEO-MASTER.md).
- **Where it runs:** Google cloud.

### seo-toolkit (our own tool)
- **What:** checks every page of a site: titles, meta descriptions, headings, image alt text, canonical addresses, Open Graph tags and Schema.org data. Repository: `ardrotterdam/seo-toolkit`.
- **Why:** built for our own Next.js sites and our own SEO rules. It can also give output that agents can read.
- **Where it runs:** on the laptop, with Node.js. Installation is in its README.
- **What it does not do:** no keyword research, no competitor data and no ranking history.

**Terminal command**, checks every page in the sitemap:

```powershell
node C:\repos\seo-toolkit\audit.mjs https://racketkopen.nl --sitemap
```

## Still missing

Keyword and competitor data. Ard's plan is his own tool on open source, on the Hetzner server, with data paid per use because he does SEO in bursts. Not built as far as this page knows.

## Tried and dropped

- SEMrush: good, Ard values it, but too expensive as a monthly subscription. Stopped around 2025.

## To confirm with Ard

On 21 December 2026 he said he has a really good SEO tool but no longer knows which one. The most likely answer is `seo-toolkit` above. If he meant another tool, add it here.
