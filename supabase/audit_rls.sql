-- Finora AI: read-only Supabase RLS audit
-- Safe to run in Supabase SQL Editor. This script does NOT modify schema or data.

-- 1) RLS status and all policies on the user-owned tables used by the app.
WITH target_tables AS (
  SELECT
    c.relname AS table_name,
    c.relrowsecurity AS rls_enabled,
    c.relforcerowsecurity AS force_rls
  FROM pg_class c
  JOIN pg_namespace n ON n.oid = c.relnamespace
  WHERE n.nspname = 'public'
    AND c.relkind IN ('r', 'p')
    AND c.relname IN ('accounts', 'transactions')
)
SELECT
  t.table_name,
  t.rls_enabled,
  t.force_rls,
  p.policyname,
  p.permissive,
  p.roles,
  p.cmd AS command,
  p.qual AS using_expression,
  p.with_check AS check_expression
FROM target_tables t
LEFT JOIN pg_policies p
  ON p.schemaname = 'public'
 AND p.tablename = t.table_name
ORDER BY t.table_name, p.policyname;

-- 2) Table privileges granted to client-facing roles.
SELECT
  table_name,
  grantee,
  privilege_type
FROM information_schema.role_table_grants
WHERE table_schema = 'public'
  AND table_name IN ('accounts', 'transactions')
  AND grantee IN ('anon', 'authenticated', 'PUBLIC')
ORDER BY table_name, grantee, privilege_type;

-- What we expect:
-- - RLS enabled for both tables.
-- - Policies restrict SELECT/INSERT/UPDATE/DELETE to rows owned by auth.uid().
-- - INSERT/UPDATE checks validate user_id = auth.uid().
-- - transactions.account_id must reference an account owned by the same user.
-- - No broad anon/PUBLIC grants or permissive policies exposing other users' data.
-- Review the actual results before changing policies; do not blindly apply a generic policy.
