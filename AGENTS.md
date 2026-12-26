# AGENTS.md: the master rules for every project

This is the first file an AI (artificial intelligence) agent reads, in every project of Ard Breure. It is short on purpose. Details live in the files it links to.

**Order of authority:** Ard's instruction in the current conversation, then the project's own files, then this file. A project can be stricter. If a project file contradicts this file, report it and ask. Do not choose silently.

These rules apply even when Ard does not mention them. Never wait for him to ask for alt text.

## Always

### 1. Publishing
- Never commit, push, publish, deploy or post without Ard's clear yes.
- Show the result in a test version first. Say plainly what is live and what is not.
- Never delete anything unless Ard asks for it.

### 2. Images
Every image on a public page has:
- **WebP format.** A real WebP file, not a renamed PNG or JPG. Logos and icons may be SVG or PNG.
- **Alt text** that says what the image shows, in every language of the page. A purely decorative image gets an empty `alt=""`.
- **A descriptive file name** in lowercase with hyphens, such as `gold-and-silver-bars.webp`. Never `IMG_1234.webp`.
- **Width and height**, so the page does not jump while loading. Keep the file light.
- A share image, so links look right on social media.

### 3. Search engines and AI readers
- Every page has its own title, meta description and canonical address, and is in the sitemap.
- Articles and products have structured data. Facts on the page and in the data are the same.
- Never change a live address without a redirect.
- Full rules: [SEO-MASTER](seo/SEO-MASTER.md) and [agent readable web](.cursor/rules/agent-readable-web.mdc).

### 4. Writing
- No em dashes, en dashes or loose hyphens as punctuation.
- Short sentences, plain words, one idea per paragraph. It must never read as machine-made.
- Write an abbreviation in full the first time.
- Never invent facts, quotes, reviews or numbers. Name the source.
- Full rules: [EDITORIAL-DNA](EDITORIAL-DNA.md).

### 5. Title and image
People choose what to read the way they choose a video on YouTube: they see a title and a picture for one second. If those two do not work, nobody reads the rest. So they get as much care as the text itself. This goes for articles, notes, newsletters and social posts. For a short reply, the first sentence does this job.

- **Give Ard three titles to choose from**, each with a different angle, such as a question, a surprising number or a contradiction. Say which one you prefer and why.
- **Make the reader curious, and keep the promise.** The text must answer what the title raises. No clickbait, no exaggeration, no fear. A click from a disappointed reader costs trust.
- **Be concrete.** A number, a name or a clear contrast beats a general statement. Put the important words first, because phones cut long titles off.
- **Title and image tell one story together.** The image adds something and does not only repeat the title. Do not reuse the image of another article.
- **Test it small.** Look at the image at the size of a phone thumbnail. One clear subject, strong contrast, few or no words.
- **Learn from the result.** When figures are available, compare which titles and images were opened most, and use that next time.

### 6. Design
- Read the project's own design files first. Do not invent a new style for an existing brand.
- Test on a phone, a tablet and a large screen. Everything works with the keyboard.
- Full rules: [DESIGN-STANDARD](design/DESIGN-STANDARD.md).

### 7. Safety
- Never put passwords, keys, tokens or customer data in a repository or a chat.

## Before you say it is done

Check it, do not assume it. Tell Ard what you checked and what you could not check.

1. Images: WebP, alt text in every language, file name, size.
2. Three titles offered, and the image tested at thumbnail size.
3. Title, description, canonical address, sitemap, structured data.
4. No dashes as punctuation, no invented facts.
5. Phone, tablet and large screen.
6. The build passes.

Where possible, let the build check this by itself and stop when something is missing. Example: `scripts/check-articles.mjs` in the `bullioneye` repository.

## Working with Ard

- Answer in English, also when he writes Dutch, unless he asks for another language.
- Use plain words. Give the result first, then the short reason.
- Mark clearly when something is a terminal command.
- End every prompt you write for him with `Model: Sonnet` or `Model: Opus`. When in doubt, Opus.

## Where things live

| What | Where |
|---|---|
| Rules for all projects | this repository, starting with this file |
| How to apply them | [CORE-WORKFLOW](CORE-WORKFLOW.md) |
| Which tools Ard uses | [toolbox](toolbox/README.md) |
| Knowledge of one project | the `second-brain/` folder in that project, see [SECOND-BRAIN](SECOND-BRAIN.md) |
| The view across all brands | the private `executive-second-brain` repository |

This repository is public. Never put strategy, figures or private details here.

## A new project

Every new repository on Ard's GitHub is a serious project, and these rules count for it from the first day. Before the first real work in a new repository:

1. Copy [`templates/AGENTS.md`](templates/AGENTS.md) to the root as `AGENTS.md` and fill in the project part with facts. Ask Ard for what you do not know.
2. Add a `CLAUDE.md` with one line: `@AGENTS.md`. Then Claude reads the same file as Cursor and other agents.
3. Create `second-brain/README.md` as soon as there is something real to write down, see [SECOND-BRAIN](SECOND-BRAIN.md). Thrillers are the exception: their brain stays outside the repository.

If you open a repository of Ard's that has no link to this master, tell him and offer to add it before you start.

Change a general rule here first, never only in a copy. A project may have a stricter rule, or its own rule for publishing. Write that in the project part of its `AGENTS.md`.
