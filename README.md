# my-standards

Cross-project standards. One canonical place for the rules that apply to everything, so each project only has to hold what makes it different.

## Structure

```
my-standards/
├── design/
│   ├── DESIGN-STANDARD.md    the quality bar. Normative, identical everywhere.
│   └── design.mdc            Cursor rule file. Copy into each project.
├── seo/
│   └── SEO-MASTER.md         technical SEO, and rebuild discipline above all.
├── templates/
│   ├── DESIGN-DNA.md         per-project design decisions
│   ├── BRAND.md              per-project positioning, short
│   └── REFERENCES.md         per-project research
└── README.md
```

## Which document governs what

| Question | Document |
|---|---|
| What does good design mean here? | `design/DESIGN-STANDARD.md` |
| How should Cursor behave? | `design/design.mdc` |
| How do I not destroy my rankings? | `seo/SEO-MASTER.md` |
| What does *this* project look like? | the project's own `design-dna/` |
| How do I get to a design DNA? | the `flagship-design` Claude skill |

## The distinction that matters

**A standard is applied, not copied.**

`DESIGN-STANDARD.md` is the quality bar and it is identical in every project, so it stays here and is read from here. Nothing gets copied into projects, so nothing can go stale.

What each project holds is the *outcome* of applying that standard: its own `design-dna/`. Those files are supposed to differ from each other. RacketKopen and HormuzEye should not look alike, so there is no master version of them to drift out of date.

The one file that does get copied is `design/design.mdc`, because Cursor requires it to live inside the project. Treat it as generated: when it changes here, re-copy it, do not edit the copies.

## Setting up a new project

```powershell
# from the project root
mkdir design-dna
copy C:\Users\adria\Repos\my-standards\templates\*.md design-dna\
mkdir .cursor\rules
copy C:\Users\adria\Repos\my-standards\design\design.mdc .cursor\rules\design.mdc
```

Then run the `flagship-design` skill in Claude to fill in `BRAND.md`, `REFERENCES.md` and `DESIGN-DNA.md`. Cursor picks up the rule automatically and reads `design-dna/` before touching UI.

## The one hard rule

**Coding agents read `design-dna/`. They never write to it.**

An agent that rewrites the design source it is supposed to follow turns that source into a record of what the agent happened to do, which is the opposite of a standard. When Cursor finds a contradiction between the DNA and the code, it reports and stops.

## Keeping this repo honest

- When a rule turns out to be wrong in practice, change it here rather than quietly ignoring it in one project. A standard nobody follows is worse than none, because it creates false confidence.
- The `flagship-design` skill and `templates/DESIGN-DNA.md` overlap deliberately: the skill is the source, the template is the readable copy for Cursor and for reading on GitHub. Update the skill first.
- Keep a short changelog in commit messages. When a project's design goes wrong six months from now, the first question is which version of the standard it was built against.
