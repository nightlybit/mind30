-- Mind30 cloud sync schema for Supabase. Safe to run in the SAME Supabase project as Cyber30:
-- Mind30 uses its own table (mind_records) and function (mind_sync), and shares the feedback table.
-- Paste this whole file into: Dashboard -> SQL Editor -> New query -> Run.

create table if not exists public.mind_records (
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  tbl     text not null check (tbl in ('kv', 'progress', 'quiz', 'journal', 'flash', 'activity', 'scen', 'qa', 'tests')),
  pk      text not null check (char_length(pk) between 1 and 200),
  data    jsonb not null check (pg_column_size(data) < 20000),
  updated double precision not null,
  primary key (user_id, tbl, pk)
);

alter table public.mind_records enable row level security;

drop policy if exists "read own rows" on public.mind_records;
drop policy if exists "insert own rows" on public.mind_records;
drop policy if exists "update own rows" on public.mind_records;
create policy "read own rows" on public.mind_records for select to authenticated
  using (user_id = (select auth.uid()));
create policy "insert own rows" on public.mind_records for insert to authenticated
  with check (user_id = (select auth.uid()));
create policy "update own rows" on public.mind_records for update to authenticated
  using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));

-- One call does the whole sync: merge the device's records (newest "updated" wins), return everything.
create or replace function public.mind_sync(items jsonb)
returns setof public.mind_records
language sql
security invoker
set search_path = ''
as $$
  insert into public.mind_records (user_id, tbl, pk, data, updated)
  select auth.uid(), i ->> 'tbl', i ->> 'pk', i -> 'data', (i ->> 'updated')::double precision
  from jsonb_array_elements(coalesce(items, '[]'::jsonb)) as i
  where auth.uid() is not null
  on conflict (user_id, tbl, pk) do update
    set data = excluded.data, updated = excluded.updated
    where public.mind_records.updated < excluded.updated;
  select * from public.mind_records where user_id = auth.uid();
$$;

revoke execute on function public.mind_sync(jsonb) from public, anon;
grant execute on function public.mind_sync(jsonb) to authenticated;

-- Feedback: if you already ran Cyber30's feedback.sql in this project, the table exists and Mind30
-- reuses it (rows are tagged app_version = 'mind30-1.0'). Otherwise run Cyber30's supabase/feedback.sql too.
