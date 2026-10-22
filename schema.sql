-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run.

create table if not exists public.streak_state (
  user_id    uuid primary key references auth.users (id) on delete cascade,
  state      jsonb not null,
  updated_at timestamptz not null default now()
);

alter table public.streak_state enable row level security;

-- Each signed-in user can only see and change their own row.
create policy "select own row" on public.streak_state
  for select to authenticated using ((select auth.uid()) = user_id);

create policy "insert own row" on public.streak_state
  for insert to authenticated with check ((select auth.uid()) = user_id);

create policy "update own row" on public.streak_state
  for update to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

create policy "delete own row" on public.streak_state
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Lets other open devices update live.
alter publication supabase_realtime add table public.streak_state;
