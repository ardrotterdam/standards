# Payments and administration

Last checked: 21 December 2026.

## Main tools

| Tool | What it does | Where it runs |
|---|---|---|
| Mollie | Payments, including iDEAL and direct debit. Connected to Ard's e-commerce | Mollie cloud |
| Stripe | Second payment provider. Ard wants to use both | Stripe cloud |
| Moneybird | Bookkeeping | Moneybird cloud |
| Google Workspace | Email. Brand addresses are aliases on one account | Google cloud |

## Lessons for selling subscriptions

On 21 December 2026 a company took 995 euros from Ard by direct debit instead of 9.95. The cause is not known. A mix-up between cents and euros is one possible explanation. What we take from it:

1. **Check cents against euros.** Many systems store 9.95 as 995. Confirm which format each system expects.
2. **Build in a limit.** Never charge more than double the normal price without a human check.
3. **Test on yourself first.** After any change of price, plan or system, charge your own account and look at the amount before switching it on for customers.
4. **Announce price changes** before you charge them.
5. **Know the reversal right.** For a normal European (SEPA, Single Euro Payments Area) direct debit, a customer can take the money back within 8 weeks without giving a reason. Reversing does not cancel the subscription or the debt.
6. **When it goes wrong:** answer fast, be honest, pay back.
