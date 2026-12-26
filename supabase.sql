-- 1) En Supabase entra a SQL Editor > New query, pega TODO esto y pulsa RUN
create table if not exists public.tv_users (
  id bigint generated always as identity primary key,
  username text unique not null,
  email text unique not null,
  password text not null,
  voucher text,
  approved boolean default false,
  created_at timestamptz default now()
);
alter table public.tv_users enable row level security;
drop policy if exists "tv_all" on public.tv_users;
create policy "tv_all" on public.tv_users
  for all using (true) with check (true);
