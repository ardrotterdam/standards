-- Security check for Supabase. READ ONLY: these queries change nothing.
-- Run them one at a time in the SQL Editor. Official background: see ../DATABASE.md

-- 1. Tables WITHOUT Row Level Security. Goal: no rows.
select n.nspname as schema, c.relname as table_name
from pg_class c join pg_namespace n on n.oid = c.relnamespace
where c.relkind in ('r', 'p') and n.nspname = 'public' and not c.relrowsecurity
order by 1, 2;

-- 2. What the public roles may do on each table. Goal: only what you chose on purpose.
select table_name, grantee, string_agg(privilege_type, ', ' order by privilege_type) as may
from information_schema.role_table_grants
where table_schema = 'public' and grantee in ('anon', 'authenticated')
group by 1, 2 order by 1, 2;

-- 3. Policies that let everybody through. Goal: only for content that is public anyway.
select tablename, policyname, cmd, roles, qual, with_check
from pg_policies
where schemaname = 'public'
  and (trim(both '() ' from coalesce(qual, '')) = 'true'
    or trim(both '() ' from coalesce(with_check, '')) = 'true')
order by 1, 2;

-- 4. Views that skip Row Level Security. Goal: no rows.
select n.nspname as schema, c.relname as view_name
from pg_class c join pg_namespace n on n.oid = c.relnamespace
where c.relkind = 'v' and n.nspname = 'public'
  and not coalesce(c.reloptions::text ~* 'security_invoker=(true|on|1|yes)', false)
order by 1, 2;

-- 5. Functions that run with the rights of their maker. Goal: no rows, or each one explained.
select p.proname as function_name, p.proconfig as settings
from pg_proc p join pg_namespace n on n.oid = p.pronamespace
where n.nspname = 'public' and p.prosecdef
order by 1;
