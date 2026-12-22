# Core Workflow — How to Use `my-standards`

## Purpose

`my-standards` is the central toolkit and source of truth for the standards used across projects.

It contains reusable standards, rules, prompts, templates, and quality principles for areas such as:

- Design and UI/UX
- SEO
- Development workflow
- Quality control
- Cursor / AI-agent instructions
- Reusable project templates

The standards are **global**. Project-specific decisions stay inside the project repository.

The goal is not to copy every standard blindly into every project. The goal is to **select and apply the right parts of the toolkit to the specific project**.

---

## Core Principle

**Standards stay stable. Their application is project-specific.**

When working on a project such as Racketkopen.nl, HormuzEye, SafeGrips, or another site:

1. Study `my-standards`.
2. Study the target project.
3. Audit the target project against the standards.
4. Select the standards that are relevant.
5. Ask the user for project-specific preferences where needed.
6. Propose a plan.
7. Implement one controlled phase.
8. Review the result.
9. Continue with the next phase.

Do not treat the standards repository as a one-click website generator.

High-quality work comes from applying strong standards through an iterative process.

---

## Mandatory Customer Confirmation Standard

For every project, audit customer subscriptions, registrations, and applicable customer submissions against the [Customer Confirmation Email Standard](design/CUSTOMER-CONFIRMATION-EMAIL-STANDARD.md) before implementing or releasing those flows. The standard defines mandatory automation, branded email design and UX, visual reference screenshots, and delivery verification. A database-only signup is incomplete. Apply the project's own brand; do not copy the example identity.

## Mandatory Security Standard

For every project, follow the [Security standard](security/README.md) when you work on databases, logins, keys, forms, payments, servers or AI agents. Run the [security checklist](security/CHECKLIST.md) before every launch. Findings about one project stay in the private repository of that project, never in this public repository.

## Mandatory Writing Standard

Apply this rule to all brands and all customer, business and public communications, including emails, articles, website copy, social posts and newsletters.

1. Never use em dashes, en dashes or ordinary hyphens as sentence punctuation. Use a period, comma or a natural sentence break instead.
2. Write in a natural, direct, friendly and respectful voice that matches the author and the audience.
3. Avoid generic AI phrasing, repetitive sentence patterns, unnecessary introductions, filler and excessive formatting.
4. Review the final text for these issues before delivery. Retain hyphens where required in official names, correct spelling, URLs or technical syntax. Preserve factual accuracy and any required disclosures.

## The Working Loop

### Phase 1 — Load the Standards

Before making important changes, study the relevant parts of `my-standards`.

Understand:

- which rules are global
- which rules are optional or contextual
- which standards apply to the current task
- which decisions must remain project-specific

Do not modify the global standards just to make them fit one project.

If a project needs a specific design direction, brand rule, SEO decision, or implementation choice, store that decision in the project repository.

---

### Phase 2 — Audit the Project

Before proposing changes, inspect the current project.

For example:

- existing design system
- typography
- colors
- layout
- navigation
- header
- hero
- footer
- mobile experience
- components
- accessibility
- SEO metadata
- URLs
- internal linking
- schema
- sitemap
- robots.txt
- performance
- conversion elements
- content structure
- Git / deployment setup where relevant

Compare the project with the applicable standards.

Identify:

- what is already strong
- what is weak
- what conflicts with the standards
- what is missing
- what should not be changed
- the highest-value opportunities

Do not make changes during the audit unless explicitly instructed.

---

### Phase 3 — Select the Right Tools

Do not apply every document or rule simply because it exists.

Choose the parts of `my-standards` that make sense for the project and the current phase.

Examples:

- A redesign may require Design Standard + Design DNA + SEO protection rules.
- An SEO improvement may require SEO Master only.
- A new landing page may require Design, copy, SEO, and conversion standards.
- A backend tool may not need marketing-site design rules.
- An existing ranking page may require very conservative design changes.

The toolkit should support the project, not overwhelm it.

---

## Never Assume Taste

A request such as:

> Make this website beautiful.

or:

> Make this award-winning.

is not enough information to determine the correct design.

Routine or small UI work may apply the existing Design Standard and Cursor design rule directly.

For **major subjective visual decisions**, do not invent a direction from the baseline alone. Establish the desired direction first. This includes:

- hero
- header / navigation
- major typography direction
- overall visual language
- major landing-page redesign
- gallery style
- important cards / tables
- large interaction / motion direction

For those, the agent must first:

1. Understand what the user wants.
2. Ask for inspiration when useful: screenshots, websites, brands, previous projects, or examples.
3. If direction is unclear, propose 2–3 refined options and explain the important trade-offs.
4. Wait for approval before implementing the major direction.

The user does not need to know design terminology.

Translate vague preferences into concrete design decisions.

For example:

> “I like the feeling of Apple, Nike and Linear.”

should be converted into specific choices about:

- typography
- whitespace
- hierarchy
- contrast
- motion
- imagery
- information density
- interaction
- tone

Do not copy another brand. Use references to understand the desired quality and direction.

---

## ChatGPT and Cursor Have Different Roles

### ChatGPT

Use ChatGPT primarily for:

- understanding the standards
- analyzing the project
- asking strategic questions
- helping define taste and direction
- comparing options
- deciding which standards apply
- creating implementation plans
- writing precise Cursor prompts
- reviewing Cursor's audits and results

### Cursor

Use Cursor primarily for:

- reading the actual codebase
- technical audits
- implementing approved changes
- refactoring
- testing
- verifying files and routes
- checking build/lint/type errors
- reporting exactly what changed

A useful default workflow is:

**ChatGPT → strategy and decisions → Cursor → implementation → ChatGPT/user review → next phase**

---

## Work in Phases, Not One Giant Prompt

Do not expect one large prompt to transform an entire project perfectly.

Prefer controlled phases.

Example:

### Session 1
- Audit the existing project.
- Select the highest-value design problem.
- Define the desired direction.
- Improve the header and hero.
- Test and review.

### Session 2
- Re-read the relevant standards.
- Review the previous work.
- Improve typography, spacing, and components.
- Test and review.

### Session 3
- Audit SEO against the SEO standard.
- Fix the highest-priority issues.
- Verify that rankings, URLs, metadata, schema, and analytics are protected.

### Session 4
- Improve conversion, mobile UX, accessibility, or performance.

A project does not need to reach its final quality level in one evening.

**Two elements implemented exceptionally well are better than twenty rushed improvements.**

---

## Plan Before Implementation

For substantial work, use this sequence:

### 1. Audit
Understand the existing state.

### 2. Questions
Resolve important unknowns.

### 3. Options
Present strong alternatives when there is no obvious answer.

### 4. Decision
Get approval on the direction.

### 5. Implementation Plan
Define exactly what will change and what will remain untouched.

### 6. Cursor Implementation
Implement only the approved scope.

### 7. Verification
Check:

- visual result
- desktop and mobile
- accessibility
- SEO preservation
- build
- lint
- types
- functionality
- performance where relevant

### 8. Review
Decide whether the result is good enough or needs another pass.

### 9. Commit
Verification can happen automatically. AI agents must never commit or push automatically. Commit and push only when explicitly instructed by the user.

Then repeat the loop.

---

## Protect What Already Works

Improvement does not mean changing everything.

Before touching an existing project, identify valuable assets that should be preserved.

Examples:

- ranking URLs
- metadata
- schema
- analytics
- Search Console verification
- conversion paths
- working components
- established brand elements
- content that already performs
- redirects
- affiliate tracking
- forms and integrations

A visually ambitious redesign is not successful if it damages SEO, conversion, tracking, or functionality.

---

## Project-Specific Decisions

Global standards belong in `my-standards`.

Project-specific decisions belong in the project.

Examples:

```text
my-standards/
    global rules and reusable tools

racketkopen/
    design-dna/
    project-specific brand decisions
    project-specific SEO decisions
    implementation

hormuzeye/
    design-dna/
    project-specific brand decisions
    project-specific SEO decisions
    implementation
```

Do not make `my-standards` contain the identity of every project.

The standards provide the quality bar.

The project provides the identity.

---

## Continuous Improvement

`my-standards` should evolve from lessons learned across projects.

When a project reveals a genuinely reusable principle:

1. Verify that it is useful beyond one project.
2. Decide whether it belongs in the global standards.
3. Update `my-standards`.
4. Do not add one-off project preferences to the global toolkit.

Over time, the repository should become a stronger operating system for building projects.

The value compounds:

**better standards → better audits → better decisions → better implementation → better standards**

---

## Default Instruction for a New Project

When starting work on an existing project, the intended workflow is:

> First study the relevant standards in `my-standards`.
>
> Then audit this project against those standards.
>
> Do not change anything yet.
>
> Identify which parts of the standards toolkit are relevant to this project and which are not.
>
> Preserve everything that already works, especially SEO, URLs, analytics, conversion paths, and established project-specific decisions.
>
> Ask me the important questions you need before making subjective design or product decisions.
>
> When visual direction is unclear, ask for inspiration or propose 2–3 strong directions with the trade-offs.
>
> Then create a prioritized implementation plan.
>
> We will approve and implement the work phase by phase rather than trying to change the entire project in one pass.

---

## Final Rule

The goal is not maximum change.

The goal is **maximum quality with deliberate decisions**.

Use the standards as a professional toolkit.

Audit first.  
Ask when judgment is required.  
Propose before implementing.  
Implement in controlled phases.  
Verify every phase.  
Keep improving.
