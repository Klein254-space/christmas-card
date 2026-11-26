-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run
-- (Safe to run again.)

create table if not exists cards (
  id text primary key,
  data jsonb not null,
  created_at timestamptz default now()
);

alter table cards enable row level security;

drop policy if exists "anyone can read cards" on cards;
drop policy if exists "anyone can add cards" on cards;
create policy "anyone can read cards" on cards for select using (true);
create policy "anyone can add cards" on cards for insert with check (true);
