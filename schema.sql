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

-- Enforce least-privilege table grants.
revoke all on table public.streak_state from anon;
revoke truncate, references, trigger on table public.streak_state from authenticated;
grant select, insert, update, delete on table public.streak_state to authenticated;

-- Keep updated_at accurate on server-side updates.
create or replace function public.set_streak_updated_at()
returns trigger
language plpgsql
security invoker
set search_path = ''
as $$
begin
  new.updated_at := pg_catalog.now();
  return new;
end;
$$;

drop trigger if exists trg_streak_state_updated_at on public.streak_state;
create trigger trg_streak_state_updated_at
  before update on public.streak_state
  for each row
  execute function public.set_streak_updated_at();

-- Lets other open devices update live.
alter publication supabase_realtime add table public.streak_state;
