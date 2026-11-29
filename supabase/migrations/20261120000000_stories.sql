-- =====================================================================
-- HİKÂYELER (story videoları)
-- Admin panelinden kitaba kısa video yüklenir; uygulamada ana sayfanın üstündeki halkalarda oynar.
-- Videoyu sadece admin yükler/siler. Giriş yapmış herkes yayındaki videoları görür.
-- Tekrar çalıştırmak zararsız.
-- =====================================================================

create table if not exists public.stories (
  id uuid primary key default gen_random_uuid(),
  book_id text not null references public.books (id) on delete cascade,
  video_path text not null check (video_path ~ '^[a-z0-9-]+/[a-z0-9-]+\.(mp4|mov|webm)$'),
  caption text check (caption is null or char_length(caption) <= 300),
  lang text check (lang is null or lang in ('tr', 'en', 'uz')), -- boşsa her dilde görünür
  published boolean not null default true,
  sort int not null default 0,
  created_at timestamptz not null default now()
);
create index if not exists stories_book_idx on public.stories (book_id);
alter table public.stories enable row level security;

drop policy if exists "hikâye: herkes okur" on public.stories;
create policy "hikâye: herkes okur" on public.stories for select to authenticated using (published or public.is_admin());
drop policy if exists "hikâye: admin yönetir" on public.stories;
create policy "hikâye: admin yönetir" on public.stories for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- ---------------------------------------------------------------------
-- VİDEO DEPOSU: herkese açık okuma, sadece admin yükler. Yol: kitap-id/dosya.mp4  (en fazla 50 MB)
-- ---------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('stories', 'stories', true, 52428800, array['video/mp4', 'video/quicktime', 'video/webm'])
on conflict (id) do nothing;

drop policy if exists "hikâye video: admin yükler" on storage.objects;
create policy "hikâye video: admin yükler" on storage.objects for insert to authenticated with check (bucket_id = 'stories' and public.is_admin());
drop policy if exists "hikâye video: admin günceller" on storage.objects;
create policy "hikâye video: admin günceller" on storage.objects for update to authenticated using (bucket_id = 'stories' and public.is_admin());
drop policy if exists "hikâye video: admin siler" on storage.objects;
create policy "hikâye video: admin siler" on storage.objects for delete to authenticated using (bucket_id = 'stories' and public.is_admin());
drop policy if exists "hikâye video: admin listeler" on storage.objects;
create policy "hikâye video: admin listeler" on storage.objects for select to authenticated using (bucket_id = 'stories' and public.is_admin());
