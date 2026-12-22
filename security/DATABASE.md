# Database

Last checked against the official Supabase pages: 22 December 2026.

## Why this matters

The website holds a public key, so the browser can talk to the database. Everybody can see that key. That is normal. What protects the data is Row Level Security (RLS) together with grants.

- **A grant** decides whether a role may use a table at all.
- **A policy** decides which rows that role may see or change.

You need both. If RLS is off and the grant is there, anyone with the public key can read the table, and maybe change it.

## The rules

1. **Turn RLS on in the same migration that creates the table.** Tables made in the Supabase dashboard get it by default. Tables made in the SQL (Structured Query Language) Editor or by a tool do not.
2. **Set the grants in that same migration.** Give each role only what it needs.
3. **RLS on without a policy means nobody gets in through the public key.** For a table that only the server uses, that is exactly right. Leave it closed.
4. **Write one policy per action:** read, add, change, delete. Never one policy for everything.
5. **Never use `using (true)` for personal data.** That means everybody. It is only fine for content that is public anyway.
6. **A change policy needs both parts.** `using` decides which rows you may touch. `with check` decides what the row may look like afterwards.
7. **Never trust `user_metadata` for rights.** Users can change it themselves. Use `app_metadata`.
8. **Views skip RLS by default.** Create them with `security_invoker = true`.
9. **Functions with `security definer` can skip RLS.** Keep them out of exposed schemas and set `search_path = ''`.
10. **File storage and live channels need their own policies.** A safe table does not make a public storage bucket safe.
11. **The secret key stays on the server.** It bypasses RLS.
12. **All changes go through migrations in the repository.** No loose changes in the dashboard of a live project.

## Example: a newsletter table that only the server uses

```sql
create table public.subscribers (
  id uuid primary key default gen_random_uuid(),
  email text not null unique,
  created_at timestamptz not null default now()
);
alter table public.subscribers enable row level security;
revoke all on table public.subscribers from anon, authenticated;
-- No policy on purpose. Only the server may use this table.
```

## Example: users see and change only their own notes

```sql
create table public.notes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users (id) on delete cascade,
  body text not null
);
alter table public.notes enable row level security;
revoke all on table public.notes from anon, authenticated;
grant select, insert, update, delete on table public.notes to authenticated;

create policy "read own notes" on public.notes
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "add own notes" on public.notes
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "change own notes" on public.notes
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "delete own notes" on public.notes
  for delete to authenticated using ((select auth.uid()) = user_id);
```

## Check an existing project

1. Open the **Security Advisor** in the Supabase dashboard and read every warning.
2. Run [sql/check-access.sql](sql/check-access.sql) in the SQL Editor. It only reads. It changes nothing.
3. Test it for real: try to read a private table with only the public key, without logging in. You should get nothing.

**Do not simply switch RLS on in a live project.** If the website uses that table with the public key, it stops working until the right policies are there. First find out which code uses the table, then write the policies, test them, and only then switch it on.

## Backups

- Know for every live project whether a backup exists and how old it may be. Write it in `second-brain/security.md`.
- Test a restore once a year, in a separate project. A backup you never restored is a hope, not a backup.

## Sources

- [Supabase: Row Level Security](https://supabase.com/docs/guides/database/postgres/row-level-security)
- [Supabase: Securing your API](https://supabase.com/docs/guides/api/hardening-data-api)
- [Supabase: Securing your data](https://supabase.com/docs/guides/database/secure-data)
