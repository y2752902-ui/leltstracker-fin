-- IELTS Tracker V3 database schema. Run once in Supabase SQL Editor.
create extension if not exists pgcrypto;

create table if not exists public.practice_records (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  skill text not null check (skill in ('Listening','Reading','Speaking')),
  practiced_on date not null default current_date,
  band numeric(2,1) not null check (band >= 0 and band <= 9 and band * 2 = trunc(band * 2)),
  correct_count integer check (correct_count is null or correct_count >= 0),
  total_count integer check (total_count is null or total_count > 0),
  notes text not null default '',
  created_at timestamptz not null default now(),
  check (correct_count is null or total_count is null or correct_count <= total_count)
);

create table if not exists public.writing_records (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  task text not null check (task in ('Task 1','Task 2')),
  title text not null,
  question_type text not null,
  practiced_on date not null default current_date,
  band numeric(2,1) not null check (band >= 0 and band <= 9 and band * 2 = trunc(band * 2)),
  feedback text not null default '',
  created_at timestamptz not null default now()
);

alter table public.practice_records enable row level security;
alter table public.writing_records enable row level security;

drop policy if exists "Users can view their practice records" on public.practice_records;
create policy "Users can view their practice records" on public.practice_records for select using (auth.uid() = user_id);
drop policy if exists "Users can insert their practice records" on public.practice_records;
create policy "Users can insert their practice records" on public.practice_records for insert with check (auth.uid() = user_id);
drop policy if exists "Users can delete their practice records" on public.practice_records;
create policy "Users can delete their practice records" on public.practice_records for delete using (auth.uid() = user_id);

drop policy if exists "Users can view their writing records" on public.writing_records;
create policy "Users can view their writing records" on public.writing_records for select using (auth.uid() = user_id);
drop policy if exists "Users can insert their writing records" on public.writing_records;
create policy "Users can insert their writing records" on public.writing_records for insert with check (auth.uid() = user_id);
drop policy if exists "Users can delete their writing records" on public.writing_records;
create policy "Users can delete their writing records" on public.writing_records for delete using (auth.uid() = user_id);

create index if not exists practice_records_user_date_idx on public.practice_records(user_id, practiced_on desc);
create index if not exists writing_records_user_date_idx on public.writing_records(user_id, practiced_on desc);
