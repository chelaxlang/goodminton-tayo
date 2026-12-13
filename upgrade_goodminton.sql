-- Goodminton Tayo: safe upgrade for existing sessions
-- Run once in Supabase SQL Editor. This does NOT delete or reset existing data.

alter table public.sessions
  add column if not exists status text not null default 'active'
    check (status in ('active','ended'));

alter table public.sessions
  add column if not exists scheduling_mode text not null default 'balanced'
    check (scheduling_mode in ('balanced','round_robin'));

do $$
begin
  if not exists (
    select 1 from pg_policies
    where schemaname = 'public'
      and tablename = 'sessions'
      and policyname = 'public update sessions'
  ) then
    create policy "public update sessions"
      on public.sessions
      for update
      to anon, authenticated
      using (true)
      with check (true);
  end if;
end
$$;

grant update on table public.sessions to anon, authenticated;
