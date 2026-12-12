# First impression and findability

How a site must feel in the first second, and how fast a visitor must find what they came for.

This standard sits next to [`DESIGN-STANDARD.md`](DESIGN-STANDARD.md). That file sets the quality bar. This one covers the first visit: trust, findability and the feel of every click. Where a rule already lives in the Design Standard, this file links to it instead of repeating it.

---

## Why this matters

Visitors decide in about 50 milliseconds whether a site feels trustworthy. They decide before they read a single word.

Beautiful design also makes people believe a product works better. They also see the company as more professional. This is the aesthetic-usability effect.

So design, beauty, UI (user interface) and UX (user experience) are never optional in any of Ard's projects.

## Rule 1: The first second

A visitor who arrives from Google must feel "this is it, I found it" in the first second. The look and feel alone must do this.

- One clear main message above the fold, in the customer's words.
- One strong, authentic image. No AI look. Stock photo clichés are already banned in the [anti-generic list](DESIGN-STANDARD.md#content).
- Generous whitespace, a calm layout, a clear visual hierarchy.
- Brand colors and typography used consistently on every page. The values come from the project's `design-dna/`, see [token discipline](DESIGN-STANDARD.md#5-token-discipline).
- Fast: LCP (Largest Contentful Paint) under 2.5 seconds on mobile. No layout shift.
- No clutter in the first screen. No popups, no cookie walls that cover content, no competing buttons.

## Rule 2: Find it in seconds

People are busy. What they came for must be found immediately.

- The main action (for example "Book now") is visible above the fold on mobile and desktop.
- Main navigation has at most 6 items. Label them in the words customers search for.
- Every important form or booking flow is reachable from the main navigation in one click.
- Every page answers the question the visitor searched for, near the top.
- Breadcrumbs on deeper pages. A site search once a site has more than about 30 pages.
- A visitor reaches any key page in 3 clicks or fewer.

## Rule 3: Polish in every interaction

- Every link, button and menu item has a clear, visible hover and active state. A slightly lighter background alone is not enough. Focus states are covered in the [quality bar](DESIGN-STANDARD.md#2-the-quality-bar).
- Menus: a smart sticky header. It hides on scroll down and returns on scroll up.
- Small animations feel smooth, never flashy. Timing follows the [duration ladder](DESIGN-STANDARD.md#6-motion-baseline), and reduced motion is always respected.
- Forms: few fields, clear labels, friendly error messages. Send a confirmation email in the brand's house style.

## Rule 4: Trust at a glance

- Real contact details, address and company information are easy to find.
- Prices, dates and availability are concrete and current. Never show expired dates. Placeholder copy is already banned in the [anti-generic list](DESIGN-STANDARD.md#content).
- Quality signals (reviews, certifications, partners) appear only if they are real.

## How to check

- **5-second test.** Show the page for 5 seconds. Can someone say what it is, who it is for and what to do next? This sharpens the last item of the Design Standard's [definition of done](DESIGN-STANDARD.md#8-definition-of-done).
- **Mobile first.** Check every page at 375px before desktop.
- **Click test.** Time how long it takes to reach the main action from the homepage and from a blog post.
- **Lighthouse on mobile.** The bar is set in the [quality bar](DESIGN-STANDARD.md#2-the-quality-bar).
