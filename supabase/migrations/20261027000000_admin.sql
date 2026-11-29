-- =====================================================================
-- ADMIN PANELİ
-- Sadece "admins" tablosundaki hesaplar kitap ekler / düzenler / siler.
-- Bu tabloya uygulamadan kimse kendini ekleyemez (yazma kuralı yok);
-- sadece sen Supabase SQL Editor'den eklersin.
-- =====================================================================

create table public.admins (
  user_id uuid primary key references auth.users (id) on delete cascade,
  created_at timestamptz not null default now()
);
alter table public.admins enable row level security;
-- politika YOK → kimse okuyamaz, yazamaz (sadece aşağıdaki fonksiyon bakar)

create or replace function public.is_admin()
returns boolean
language sql
stable
security definer
set search_path = public
as $$
  select exists (select 1 from public.admins where user_id = auth.uid());
$$;
revoke all on function public.is_admin() from public, anon;
grant execute on function public.is_admin() to authenticated;

-- ---------------------------------------------------------------------
-- kitaplara kapak resmi ve güncellenme zamanı
-- ---------------------------------------------------------------------
alter table public.books add column if not exists cover_path text check (cover_path is null or cover_path ~ '^[a-z0-9-]+/[a-z0-9-]+\.(jpg|png|webp)$');
alter table public.books add column if not exists updated_at timestamptz not null default now();
alter table public.books add column if not exists sort int not null default 0;

-- çok uzun metinleri engelle (bir bölüm en fazla ~200 bin karakter)
alter table public.chapters add constraint chapters_body_len check (char_length(body) <= 200000);
alter table public.chapters add constraint chapters_title_len check (char_length(title) between 1 and 200);
alter table public.editions add constraint editions_title_len check (char_length(title) between 1 and 200);
alter table public.books add constraint books_author_len check (char_length(author) between 1 and 200);

create or replace function public.touch_book()
returns trigger
language plpgsql
set search_path = public
as $$
begin
  update public.books set updated_at = now() where id = coalesce(new.book_id, old.book_id);
  return null;
end;
$$;
create trigger editions_touch after insert or update or delete on public.editions for each row execute function public.touch_book();
create trigger chapters_touch after insert or update or delete on public.chapters for each row execute function public.touch_book();

-- ---------------------------------------------------------------------
-- admin kuralları: admin her şeyi görür ve düzenler
-- ---------------------------------------------------------------------
create policy "admin: kitaplar" on public.books for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admin: baskılar" on public.editions for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admin: bölümler" on public.chapters for all to authenticated using (public.is_admin()) with check (public.is_admin());
create policy "admin: sesleri gör" on public.chapter_audio for select to authenticated using (public.is_admin());
create policy "admin: sesleri sil" on public.chapter_audio for delete to authenticated using (public.is_admin());

-- ---------------------------------------------------------------------
-- bölüm listesi (metinsiz): kilitli bölümlerin adı ve süresi herkese görünür,
-- metni ise "bölüm erişimi" kuralına göre sadece abonelere açılır
-- ---------------------------------------------------------------------
create or replace function public.chapter_list()
returns table (book_id text, lang text, idx int, title text, duration_sec int)
language sql
stable
security definer
set search_path = public
as $$
  select c.book_id, c.lang, c.idx, c.title, c.duration_sec
  from public.chapters c
  join public.books b on b.id = c.book_id and b.published
  order by c.book_id, c.lang, c.idx;
$$;
revoke all on function public.chapter_list() from public, anon;
grant execute on function public.chapter_list() to authenticated;

-- ---------------------------------------------------------------------
-- KAPAK DEPOSU: herkes görebilir (herkese açık), sadece admin yükler
-- yol: kitap-id/dosya.jpg
-- ---------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values ('covers', 'covers', true, 5242880, array['image/jpeg', 'image/png', 'image/webp'])
on conflict (id) do nothing;

create policy "kapak: admin yükler" on storage.objects for insert to authenticated with check (bucket_id = 'covers' and public.is_admin());
create policy "kapak: admin günceller" on storage.objects for update to authenticated using (bucket_id = 'covers' and public.is_admin());
create policy "kapak: admin siler" on storage.objects for delete to authenticated using (bucket_id = 'covers' and public.is_admin());
create policy "kapak: admin listeler" on storage.objects for select to authenticated using (bucket_id = 'covers' and public.is_admin());
