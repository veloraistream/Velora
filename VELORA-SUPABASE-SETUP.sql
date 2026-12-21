-- VELORA STREAM: safe minimal Supabase setup for the supplied index.html
-- Run in Supabase Dashboard > SQL Editor.
-- This script intentionally does NOT alter streams.id or existing views/tables.

create extension if not exists pgcrypto;

create table if not exists public.streams (
  id uuid primary key default gen_random_uuid(),
  title text not null,
  type text not null default 'Movie',
  genre text,
  cat text,
  rating numeric(3,1) not null default 0,
  is_series boolean not null default false,
  season_number integer,
  episode_number integer,
  img_url text,
  video_url text,
  meta text,
  synopsis text,
  created_at timestamptz not null default now()
);

-- Add only the fields used by index.html; leave the existing primary key/type untouched.
alter table public.streams add column if not exists title text;
alter table public.streams add column if not exists type text default 'Movie';
alter table public.streams add column if not exists genre text;
alter table public.streams add column if not exists cat text;
alter table public.streams add column if not exists rating numeric(3,1) default 0;
alter table public.streams add column if not exists is_series boolean default false;
alter table public.streams add column if not exists season_number integer;
alter table public.streams add column if not exists episode_number integer;
alter table public.streams add column if not exists img_url text;
alter table public.streams add column if not exists video_url text;
alter table public.streams add column if not exists meta text;
alter table public.streams add column if not exists synopsis text;
alter table public.streams add column if not exists created_at timestamptz default now();

alter table public.streams enable row level security;
drop policy if exists "Public can read streams" on public.streams;
create policy "Public can read streams" on public.streams for select to anon, authenticated using (true);
drop policy if exists "Signed in users can add streams" on public.streams;
drop policy if exists "Anyone can add streams" on public.streams;
create policy "Anyone can add streams" on public.streams for insert to anon, authenticated with check (true);
drop policy if exists "Signed in users can update streams" on public.streams;
create policy "Signed in users can update streams" on public.streams for update to authenticated using (auth.uid() is not null) with check (auth.uid() is not null);
drop policy if exists "Signed in users can delete streams" on public.streams;
create policy "Signed in users can delete streams" on public.streams for delete to authenticated using (auth.uid() is not null);
grant select on public.streams to anon, authenticated;
grant insert on public.streams to anon, authenticated;
grant update, delete on public.streams to authenticated;

-- Public playback and public uploads (no login/admin account required).
-- Anyone can upload media; public visitors can read/play it. File size limits depend on your Supabase plan.
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('posters', 'posters', true, 52428800, array['image/jpeg','image/png','image/webp','image/gif'])
on conflict (id) do update set public = true;
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('videos', 'videos', true, 2147483648, array['video/mp4','video/webm','video/quicktime','application/vnd.apple.mpegurl','application/x-mpegURL'])
on conflict (id) do update set public = true;

drop policy if exists "Public can view Velora media" on storage.objects;
create policy "Public can view Velora media" on storage.objects for select to anon, authenticated
using (bucket_id in ('posters','videos'));
drop policy if exists "Signed in users can upload Velora media" on storage.objects;
drop policy if exists "Anyone can upload Velora media" on storage.objects;
create policy "Anyone can upload Velora media" on storage.objects for insert to anon, authenticated
with check (bucket_id in ('posters','videos'));
drop policy if exists "Signed in users can update Velora media" on storage.objects;
create policy "Signed in users can update Velora media" on storage.objects for update to authenticated
using (bucket_id in ('posters','videos')) with check (bucket_id in ('posters','videos'));
drop policy if exists "Signed in users can delete Velora media" on storage.objects;
create policy "Signed in users can delete Velora media" on storage.objects for delete to authenticated
using (bucket_id in ('posters','videos'));

-- NOTE: Existing stream_stats / stream_views / stream_ratings objects are left untouched.
-- The website can still save and display films without the optional statistics view.
