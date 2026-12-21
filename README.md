# my-standards

Cross-project standards. One canonical place for the rules that apply to everything, so each project only has to hold what makes it different.

This file explains **what this repository is**. How to use it on a real project is in [`CORE-WORKFLOW.md`](CORE-WORKFLOW.md): study the standards, audit the project, select what applies, ask before guessing, then implement in verified phases. Prefer that loop over one giant implementation prompt.

Global standards stay here. Project-specific decisions stay in the project repository.

## Structure

```
my-standards/
├── README.md                 what this repository is
├── CORE-WORKFLOW.md          how to use the standards in a real project
├── SECOND-BRAIN.md           where every project's second brain lives
├── install.ps1               copies the Cursor rule into every repo
├── design/
│   ├── DESIGN-STANDARD.md    the quality bar. Normative, identical everywhere.
│   ├── FIRST-IMPRESSION-UX.md first second, findability, interaction polish, trust
│   └── design.mdc            Cursor rule file. Self-contained, installed per repo.
├── seo/
│   └── SEO-MASTER.md         technical SEO, and rebuild discipline above all.
├── engineering/
│   └── MIGRATION-PLAYBOOK.md static HTML to Next.js, step by step, with agent safety lines
├── toolbox/
│   ├── README.md             which tool for which job, one page per category
│   ├── PROJECTS.md           which project runs on what
│   └── recipes/              a proven setup to copy for a new project
└── templates/
    ├── DESIGN-DNA.md         per-project design decisions
    ├── BRAND.md              per-project positioning, short
    └── REFERENCES.md         per-project research
```

## Which document governs what

| Question | Document |
|---|---|
| How do I apply these standards to a project? | [`CORE-WORKFLOW.md`](CORE-WORKFLOW.md) |
| Where does a project's second brain live? | [`SECOND-BRAIN.md`](SECOND-BRAIN.md) |
| What does good design mean here? | `design/DESIGN-STANDARD.md` |
| Does the site win the first second, and can visitors find things fast? | `design/FIRST-IMPRESSION-UX.md` |
| How should Cursor behave? | `design/design.mdc` |
| How do I not destroy my rankings? | `seo/SEO-MASTER.md` |
| How do I move a site from HTML to Next.js safely? | `engineering/MIGRATION-PLAYBOOK.md` |
| Which software do we use, and why? | [`toolbox/README.md`](toolbox/README.md) |
| How do I build a new site like an existing one? | [`toolbox/recipes/`](toolbox/recipes/) |
| What does *this* project look like? | the project's own `design-dna/` |
| How do I get to a design DNA? | the `flagship-design` Claude skill |

## The distinction that matters

**A standard is applied, not copied.**

`DESIGN-STANDARD.md` is the quality bar and it is identical in every project, so it lives here and is read from here. Nothing gets copied into projects, so nothing can go stale.

What each project holds is the *outcome* of applying that standard: its own `design-dna/`. Those files are supposed to differ from each other. RacketKopen and HormuzEye should not look alike, so there is no master version of them to drift out of date.

The one exception is `design/design.mdc`, because Cursor requires the rule to live inside the project. It is therefore written to be **self-contained**: it carries the baseline itself rather than pointing at a file outside the repo. Treat the copies as generated. When the rule changes here, re-run the installer; never edit a copy.

## The rule works in two modes

**Project with `design-dna/`.** Cursor reads `DESIGN-DNA.md` and `BRAND.md` first and follows those values exactly. The baseline still applies where the DNA is silent.

**Project without `design-dna/`.** Cursor follows the baseline in the rule itself: no default easing, no pure black and white, no symmetric hero, density check, hands off URLs and analytics. It also says once that there is no project DNA yet, so defining one stays a deliberate decision rather than something that quietly never happens.

This is why the rule can go into every repository straight away, while `design-dna/` is only created for projects actually being worked on.

**Do not put empty templates in repositories you are not working on.** An unfilled `DESIGN-DNA.md` is worse than none: it removes the "no DNA here" signal without providing any decisions, so the agent proceeds as if a system exists.

## Rolling the rule out to every repository

From the `my-standards` folder:

```powershell
.\install.ps1
```

It finds every git repository directly under `C:\Users\adria\Repos`, shows what it will do per repo, and asks for confirmation before writing. It only ever creates `.cursor\rules\design.mdc`. It deletes nothing and touches no source files.

Another root folder, or no confirmation prompt:

```powershell
.\install.ps1 -ReposRoot "D:\Code" -Force
```

Re-run it whenever `design/design.mdc` changes. Repositories that already have the current version are skipped.

The new files are not committed for you. Commit `.cursor/rules/design.mdc` per project when you next work in it.

## Setting up a project properly

Do this when you actually start design work on a project, not in advance.

```powershell
mkdir design-dna
copy C:\Users\adria\Repos\my-standards\templates\*.md design-dna\
```

Then run the `flagship-design` skill in Claude to fill in `BRAND.md`, `REFERENCES.md` and `DESIGN-DNA.md`. Cursor picks the rule up automatically and switches to the strict mode as soon as `DESIGN-DNA.md` exists.

## The one hard rule

**Coding agents read `design-dna/`. They never write to it.**

An agent that rewrites the design source it is supposed to follow turns that source into a record of what the agent happened to do, which is the opposite of a standard. When Cursor finds a contradiction between the DNA and the code, it reports and stops.

## Keeping this repo honest

- When a rule turns out to be wrong in practice, change it here rather than quietly ignoring it in one project. A standard nobody follows is worse than none, because it creates false confidence.
- The `flagship-design` skill and `templates/DESIGN-DNA.md` overlap deliberately: the skill is the source, the template is the readable copy for Cursor and for GitHub. Update the skill first.
- Keep a short changelog in commit messages. When a project's design goes wrong six months from now, the first question is which version of the standard it was built against.
