# Checklist

Use it before every launch and every three months for each live project. Write the result with a date in the private `second-brain/security.md`. Not checked is not the same as safe, so write "not checked" when that is the truth.

## Must be right before going live

**Database**
- [ ] Security Advisor opened, every warning solved or explained
- [ ] [check-access.sql](sql/check-access.sql) shows no table without Row Level Security
- [ ] Tested: with only the public key, private data cannot be read or changed
- [ ] Storage buckets checked: public only when meant to be

**Secrets**
- [ ] No secrets in the code or in the git history
- [ ] No secret in a variable that starts with `NEXT_PUBLIC_`
- [ ] `.env*` is in `.gitignore`

**Website**
- [ ] Next.js is on a version without known high severity problems
- [ ] Every Server Action and Route Handler checks the user and the input
- [ ] Forms have a limit on the number of tries
- [ ] Prices and payment status come from the server

**Accounts**
- [ ] Two-step verification on for every service of this project
- [ ] People and agents who no longer need access are removed

**Agents**
- [ ] Every agent has its own key, a spending limit and a working stop button
- [ ] Red actions really wait for Ard

**Recovery**
- [ ] A backup exists, and we know how to put it back

## Every month

- [ ] Look at Dependabot alerts in every live repository
- [ ] Look at the security pages of [Next.js](https://nextjs.org/blog) and [Supabase](https://supabase.com/changelog)
- [ ] Look at the bills: a strange peak can be abuse

## Who does it

An agent can do most checks that only read, and make a report. Repairs in a live database, login or payment always go through Ard.
