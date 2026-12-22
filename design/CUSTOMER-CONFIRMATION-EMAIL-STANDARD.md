# Customer Confirmation Email Standard

**Status: Mandatory organization-wide standard. Approved 22 December 2026.**

## Scope and purpose

All existing and future projects must provide a professional, reassuring confirmation experience for successful customer subscriptions and registrations, including newsletter sign-ups, waitlists and course registrations. Apply the same standard to comparable customer submissions when an email address is available and a confirmation is appropriate. A confirmation email is part of the customer journey, not merely a technical receipt.

## Mandatory experience

- Immediately confirm a successfully recorded submission through an on-screen success state and an automated email. Never claim success if the submission failed. Where email verification or double opt-in is required, distinguish pending verification from a completed subscription.
- Use the project's own brand identity, logo, colors, typography, spacing and appropriate sender identity. The email should feel like a natural extension of the website, not a generic system message.
- Use a clear subject, friendly personalized greeting where a name is available, a meaningful confirmation headline, and concise context in the customer's chosen language. Use a sensible greeting fallback when no name is available.
- Summarize the relevant submission details, minimizing personal or sensitive information. Never email credentials or confidential data.
- Explain precisely what happens next, whether the customer needs to do anything, and relevant commitments or payment status. Do not promise dates, offers or outcomes that have not been confirmed.
- Offer relevant next actions and an accessible support/contact option. Keep promotional content separate where consent or applicable requirements demand it.
- Include a complete, accurate branded footer with appropriate business and contact details.
- Use readable typography, accessible contrast, comfortable spacing, responsive layout, tested links and a useful plain-text alternative. Test real email clients on mobile and desktop, including with images blocked.

## Implementation and delivery

- If the project uses Supabase and Resend, persist the valid registration in Supabase before triggering the confirmation through Resend. Other stacks must provide equivalent reliable behavior.
- Keep sending server-side, protect secrets, avoid duplicate confirmations on repeated submissions or retries, and record or surface sending failures for resolution.
- Verify actual end-to-end delivery using a controlled test registration and provider delivery records. Gmail Sent is not proof of emails sent through Resend. A delivered provider event indicates acceptance by the recipient mail server, not proof the recipient read it.
- Confirm successful submission and email delivery are independently observable. Define a recovery or retry route for delivery failures; do not silently lose a registration.
- Do not expose customer details or secrets in public repositories, screenshots, tests or shared examples.

## Approved visual benchmark

The SafetyXAcademy NEBOSH waitlist confirmation is the reference for professional design and UX quality across all brands. Its brand identity is project-specific: reproduce the level of polish and structure, not the SafetyXAcademy logo or palette. These three cropped reference screenshots have the customer's personal details removed.

### 1. Branded header, personalized status and submission summary

![Confirmation and submission summary](references/confirmation-email/01-confirmation.webp)

### 2. Clear next steps, reassurance, relevant action and support

![Next steps and support](references/confirmation-email/02-next-steps.webp)

### 3. Warm closing and professional brand footer

![Closing and business footer](references/confirmation-email/03-footer.webp)

On 22 December 2026, the owner reported that all three recent SafetyXAcademy waitlist confirmations were verified as delivered in Resend, with no bounced or missing messages. This is a practical reference outcome, not a substitute for testing each project.

## Agent acceptance gate

Before a registration or subscription feature is released or materially changed, the implementing agent must read this standard, audit the feature against it, implement the applicable requirements, and demonstrate a successful end-to-end test. Check the email design against the visual benchmark. A working database form without a professional confirmation workflow is incomplete. Report any existing gaps during project audits and do not silently waive the standard. Obtain approval before expanding the scope of existing-project changes.
