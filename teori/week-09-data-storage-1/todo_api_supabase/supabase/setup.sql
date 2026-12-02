-- Jalankan di Supabase Dashboard > SQL Editor

create table if not exists public.todos (
  id          bigint generated always as identity primary key,
  name        text    not null,
  description text    not null default '',
  is_done     boolean not null default false,
  created_at  timestamptz not null default now()
);

-- Aktifkan Row Level Security
alter table public.todos enable row level security;

-- Policy untuk keperluan BELAJAR: anon boleh CRUD.
-- Untuk aplikasi produksi, batasi per user (auth.uid()).
create policy "anon can select todos" on public.todos
  for select to anon using (true);

create policy "anon can insert todos" on public.todos
  for insert to anon with check (true);

create policy "anon can update todos" on public.todos
  for update to anon using (true) with check (true);

create policy "anon can delete todos" on public.todos
  for delete to anon using (true);
