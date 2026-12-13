-- Badminton Tayo database setup (Supabase SQL Editor)
-- This starter is intended for casual open-play sessions. Names, scores and session details
-- are visible to anyone with the session link. Do not store sensitive personal information.

create extension if not exists pgcrypto;

create table if not exists public.sessions (
  id uuid primary key default gen_random_uuid(),
  code text not null unique,
  title text not null,
  venue text,
  play_date date,
  start_time text,
  format text not null check (format in ('singles','doubles')),
  courts integer not null default 1 check (courts between 1 and 20),
  created_at timestamptz not null default now()
);

create table if not exists public.players (
  id uuid primary key default gen_random_uuid(),
  session_id uuid not null references public.sessions(id) on delete cascade,
  name text not null,
  created_at timestamptz not null default now()
);

create table if not exists public.matches (
  id uuid primary key default gen_random_uuid(),
  session_id uuid not null references public.sessions(id) on delete cascade,
  round_no integer not null,
  court_no integer not null,
  team_a jsonb not null,
  team_b jsonb not null,
  score_a integer not null default 0,
  score_b integer not null default 0,
  status text not null default 'upcoming' check (status in ('upcoming','completed')),
  created_at timestamptz not null default now()
);

alter table public.sessions enable row level security;
alter table public.players enable row level security;
alter table public.matches enable row level security;

-- Public access is deliberate for link-based open play. Keep only non-sensitive data here.
create policy "public read sessions" on public.sessions for select to anon, authenticated using (true);
create policy "public create sessions" on public.sessions for insert to anon, authenticated with check (true);
create policy "public read players" on public.players for select to anon, authenticated using (true);
create policy "public join sessions" on public.players for insert to anon, authenticated with check (true);
create policy "public read matches" on public.matches for select to anon, authenticated using (true);
create policy "public create matches" on public.matches for insert to anon, authenticated with check (true);
create policy "public update scores" on public.matches for update to anon, authenticated using (true) with check (true);

-- Enable realtime updates for players and matches.
alter publication supabase_realtime add table public.players;
alter publication supabase_realtime add table public.matches;
