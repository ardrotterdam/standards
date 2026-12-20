# Second brain standard

Decided by Ard Breure on 20 December 2026. Applies to every repository. The only exception is thrillers.

A second brain is the long-term knowledge of a project: strategy, decisions, research, plans, status, notes and agent instructions. It is knowledge, not code. Every agent reads it before it works on the project.

## The rule

**Default (brands, and every other repository including non-thriller books such as the Zonder gedoe series): the brain lives inside the repository.**

- One repository per brand or project. The brain is a folder called `second-brain/` at the root of that repository.
- Start file: `second-brain/README.md`.
- The repository's `AGENTS.md` (and `README.md`) points to `second-brain/README.md`, so every agent finds it straight away.
- Examples: `racketkopen`, `dijkwacht`, `safetyxacademy`.

**The only exception, thrillers: the brain lives in its own repository, next to the book.**

- The thriller repository holds only the book: manuscript, translations, publication files, cover.
- The brain gets its own private repository named `<book-repo>-second-brain`.
- Both READMEs point to each other. On a local computer, clone both folders side by side.
- Examples: `zero-day-directive` with `zero-day-directive-second-brain`; `schaduwen-over-domburg-v2` with `schaduwen-over-domburg-second-brain`.
- Why the difference: a brand repository is a living thing that agents work in every day, so the brain belongs right there. A thriller gets finished. The knowledge around it (story notes, research, marketing) lives on longer, so it stays apart.

**Above the brands: separate brains stay separate.**

- `executive-second-brain`: the portfolio view across all brands.
- `hermes-second-brain`: the state and rules of the Hermes server and the agent teams on it.

## Safety rules for every brain

1. Every repository that holds a brain is **private**.
2. Never put passwords, keys, tokens, customer records or personal data in a brain.
3. In a website repository, the brain is never imported into the app and never deployed. Add `/second-brain` to `.vercelignore` where the project uses one.
4. Never copy partner, customer or business details from a brain onto public pages.
5. Live code beats the brain. When they disagree, the agent reports the conflict to the owner and stops.
6. Every decision gets a date. A changed rule keeps the old line as history, marked as superseded. Nothing is deleted without the owner's explicit instruction.

## Starting a new project

- New brand: create `second-brain/README.md` in the brand repository and point to it from `AGENTS.md`.
- New thriller: create the book repository and an empty private `<book-repo>-second-brain` repository (no README, no license), then fill the brain.
- Do not create a brain in advance for a project nobody is working on. An empty brain looks like knowledge but holds none.
