# Websites

For our main stack: Next.js on Vercel, with Supabase and Resend. Last checked: 22 December 2026.

## Logins and rights

1. **Check the user inside every Server Action, Route Handler and data function.** Every time, right before the data.
2. **Proxy (the older name is middleware) is not a lock.** The makers of Next.js say so themselves in their December 2026 security release. Use it to send people to the right page, never as the only check.
3. **Ask two questions, not one.** Who is this? And may this person do this to this record?
4. Every Server Action is a public door. Anyone can call it, also without your button.

## Forms and input

1. Check all input on the server: type, length and allowed values.
2. Limit how often one visitor can submit. Without a limit, somebody can empty your email or AI budget in one night.
3. Error messages to the visitor stay general. Details go to the log, without personal data.
4. Uploads: allow only the file types you need, set a maximum size, and never trust the file name.
5. Only redirect to addresses on your own list, never to an address from the visitor.
6. Webhooks: check the signature before you do anything.

## Payments

1. The price comes from our server, never from the browser.
2. An order is paid when the payment service says so through a verified message, not when the visitor lands on the thank you page.
3. We never store card details.

## Updates

1. Turn on Dependabot alerts in every repository.
2. High severity in something we run: update within two working days. Medium: within a month.
3. Update, build, test the main pages and forms on a preview, then go live.
4. Before installing a new package: is it known, maintained and really needed? AI tools sometimes invent package names, and criminals register them.

**State of 22 December 2026:** the Next.js security release of 15 December 2026 fixes several high severity problems. Safe versions are **16.5.2** and **15.5.31**, or newer. Older than that? Update. [Official announcement](https://nextjs.org/blog/december-2026-security-release)

## Privacy

1. List which personal data the site collects, why, and how long we keep it.
2. No personal data in web addresses, logs or analytics.
3. The European privacy law (General Data Protection Regulation, GDPR) applies to all our sites. This page is not legal advice.
