-- Run this once in Supabase: SQL Editor -> New query -> paste -> Run

create table if not exists cards (
  id text primary key,
  data jsonb not null,
  created_at timestamptz default now()
);
alter table cards enable row level security;
create policy "anyone can read cards" on cards for select using (true);
create policy "anyone can add cards" on cards for insert with check (true);

insert into storage.buckets (id, name, public) values ('media', 'media', true)
on conflict (id) do nothing;
create policy "anyone can read media" on storage.objects for select using (bucket_id = 'media');
create policy "anyone can upload media" on storage.objects for insert with check (bucket_id = 'media');
