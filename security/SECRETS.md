# Secrets

A secret is everything that opens a door: passwords, secret keys, tokens, database addresses with a password in them, webhook secrets, recovery codes.

## The rules

1. **Secrets live in environment variables**, on the hosting platform or in a local `.env` file that git ignores. Personal passwords live in a password manager.
2. **Never put a secret in** code, a commit, a chat, a prompt, an issue, a screenshot, a second brain or an email.
3. **`.env*` is in `.gitignore` before the first commit.** The repository may hold an `.env.example` with the names only, never the values.
4. **Every project has its own keys.** Never copy a key from one project to another. If one leaks, the others stay safe.
5. **Development, preview and production use different keys** where the service allows it.
6. **Give every key as few rights as possible.** A key that only sends email should not manage the account.
7. **Agents get their own key**, never Ard's personal one. Then you can switch off one agent without stopping everything.
8. **Two-step verification is on** for GitHub, Vercel, Supabase, Resend, the domain registrar, the mailbox, the server host and every payment service.
9. **GitHub secret scanning and push protection are on** in every repository where our plan offers them.

## Public or secret? Know the difference

| Name | May the browser see it? |
| --- | --- |
| Supabase publishable key (older name: anon key) | Yes, but only when Row Level Security is right |
| Supabase secret key (older name: service_role key) | **Never** |
| Any variable that starts with `NEXT_PUBLIC_` | It **will** be visible to everybody. Never put a secret in it |
| Resend, payment and AI provider keys | **Never** |

## A secret leaked. What now?

1. **Make a new key and switch the old one off.** Do this first.
2. Deleting the line or the commit is not enough. Assume somebody copied it.
3. Follow [When something goes wrong](INCIDENTS.md).

## Source

- [Supabase: Securing your data](https://supabase.com/docs/guides/database/secure-data)
