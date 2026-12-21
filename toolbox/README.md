# Toolbox

What Ard builds with: which tool he picked per job, why, where it runs, which project uses it, and which recipe to copy for a new project.

Captured on 21 December 2026 from a conversation between Ard and Claude, then filled with facts from the repositories and from Ard's own earlier statements. A web search shows which tools exist. This toolbox shows what Ard chose, why, and what he dropped.

## How it works

| Question | Page |
|---|---|
| Which tool do I use for this job? | the category page below |
| What does this project run on? | [`PROJECTS.md`](PROJECTS.md) |
| How do I start a new project like an existing one? | [`recipes/`](recipes/) |

A toolbox, not a rule book. A new project does not have to follow a recipe. Take what fits. The standards for design, search engine optimization (SEO) and writing in the rest of this repository still apply.

## Category pages

| Category | Main pick |
|---|---|
| [Websites and hosting](websites-and-hosting.md) | Next.js on Vercel, with Supabase |
| [SEO](seo.md) | Google Search Console plus our own `seo-toolkit` |
| [Agents and AI models](agents.md) | Hermes on the Hetzner server. Jev is on the watch list |
| [Writing](writing.md) | Gemini, then ChatGPT, then Claude |
| [Video and images](video-and-images.md) | Moving to open source |
| [Payments and admin](payments-and-admin.md) | Mollie, with Stripe next to it |

No pick yet: a research tool, and a keyword and competitor data tool. Do not create a page before there is something to put on it.

## Rules

1. **One page per category, no folders.** Folders holding a single tool only cost time.
2. **One main tool per category, at most one backup.** Ten SEO tools are not better than one good one.
3. **For each tool: what it is, why we use it, where it runs.** Cost is left out on purpose, because much of it is or will be open source.
4. **"Tried and dropped" gets one line with the reason,** so no agent suggests the same tool again.
5. **When Ard says "build it like RacketKopen",** use the recipe. Do not reopen the software discussion. Only raise something that clearly does not fit, or a version that is out of date.
6. **Live code beats this toolbox.** Check `package.json` before you rely on it, and correct the page when it is wrong.
7. **Never guess.** Mark what is not checked as "to confirm".
8. **Never store passwords, keys or tokens here.**

## Where project knowledge goes

This toolbox only says which tools a project uses. Strategy, decisions and status stay in the project's own second brain. See [`SECOND-BRAIN.md`](../SECOND-BRAIN.md).
