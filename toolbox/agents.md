# Agents and artificial intelligence (AI) models

Last checked: 21 December 2026.

## Main pick: Hermes
- **What:** the agent harness, the system in which the agent teams run.
- **Why:** Ard wants several separate teams on one system for now, such as the HormuzEye newsroom and a RacketKopen team.
- **Where it runs:** the Hetzner virtual private server (VPS). State and rules are in `ardrotterdam/hermes-second-brain`.

## Which model for which work
- Hard work (complex code, deep strategy): Claude Opus.
- Everyday work: Claude Sonnet.
- Simple, repetitive agent tasks at volume: consider cheaper models such as Qwen or DeepSeek first.

## Speed: two kinds of agent work

- **Somebody is waiting** (customer service): the answer must come in seconds. Use a fast, light model with a ready knowledge base.
- **Nobody is waiting** (research, writing, checks): slower, deeper agents are fine and can run side by side.

## Watch list: Jev (say "Jeff")
- **What:** a decision model from TypeSafe. It does not write text. It makes a choice and returns probabilities. Useful to decide which model, tool or repository a request should go to.
- **Two versions on OpenRouter:** Jev itself makes decisions. Jev Router also picks the model and the effort for each request.
- **Where it runs:** TypeSafe cloud, also reachable through OpenRouter. Sources, read on 21 December 2026: [Jev](https://openrouter.ai/docs/guides/community/jev), [Jev Router](https://openrouter.ai/docs/guides/routing/routers/jev-router).
- **Status:** not installed as far as this page knows. Claude's advice of 21 December 2026 is to wait.
- **Start when:** there is volume, for example 1,000 customers with questions, many agents or many brands. Until then, simple written rules do the job ("Substack ideas go to `editorial-ideas`").
- **What it will not do:** make the work itself faster. It speeds up the choice, not the writing, checking or saving.
- **Later idea from Ard:** Jev as the router that decides which part of the second brains each agent needs.
- **Check first:** in December 2026 OpenRouter listed Jev Router as not available through its European Union (EU) routing. Look into privacy before using it with customer data.

## Also on the list
- Composio, to connect agents to other apps. Ard wants to try it with RacketKopen.
