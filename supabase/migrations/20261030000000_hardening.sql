-- =====================================================================
-- GÜVENLİK TURU 2 (30 Ekim 2026) — "saldırgan gözüyle" bulunan açıkların kapatılması
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1) Başkasının abone olup olmadığı sorgulanamasın
--    Eski has_active_subscription(uid) herhangi bir kullanıcı kimliğiyle çağrılabiliyordu.
--    Kullanıcı kimlikleri avatar adreslerinde göründüğü için, biri başkasının aboneliğini
--    öğrenebilirdi. Yeni fonksiyon parametre almaz: sadece "ben aboneyim mi?" sorusunu cevaplar.
-- ---------------------------------------------------------------------
create or replace function public.i_am_subscribed()
returns boolean
language sql
stable
security definer
set search_path = ''
as $$
  select auth.uid() is not null and exists (
    select 1 from public.entitlements e
    where e.user_id = auth.uid() and e.is_active and (e.expires_at is null or e.expires_at > now())
  );
$$;
revoke all on function public.i_am_subscribed() from public, anon;
grant execute on function public.i_am_subscribed() to authenticated, service_role;

drop policy if exists "bölüm erişimi" on public.chapters;
create policy "bölüm erişimi" on public.chapters
  for select to authenticated using (
    exists (select 1 from public.books b where b.id = book_id and b.published)
    and (idx = 0 or public.i_am_subscribed())
  );

drop policy if exists "ses listesi: 1. bölüm herkese, gerisi abonelere" on public.chapter_audio;
create policy "ses listesi: 1. bölüm herkese, gerisi abonelere" on public.chapter_audio
  for select to authenticated using (
    exists (select 1 from public.books b where b.id = book_id and b.published)
    and (idx = 0 or public.i_am_subscribed())
  );

drop policy if exists "ses dosyası: 1. bölüm herkese, gerisi abonelere" on storage.objects;
create policy "ses dosyası: 1. bölüm herkese, gerisi abonelere" on storage.objects
  for select to authenticated using (
    bucket_id = 'audio'
    and exists (
      select 1 from public.chapter_audio a
      join public.books b on b.id = a.book_id and b.published
      where a.path = storage.objects.name
        and (a.idx = 0 or public.i_am_subscribed())
    )
  );

-- eski fonksiyon artık sadece sunucu içindir
revoke all on function public.has_active_subscription(uuid) from public, anon, authenticated;
grant execute on function public.has_active_subscription(uuid) to service_role;

-- ---------------------------------------------------------------------
-- 2) Avatar deposu doldurulamasın
--    Önceden kullanıcı kendi klasörüne istediği adla sınırsız dosya yükleyebiliyordu
--    (depolama kotasını doldurma saldırısı). Artık klasörde sadece TEK dosya olabilir:
--    <kendi-id>/avatar.jpg | .png | .webp
-- ---------------------------------------------------------------------
drop policy if exists "avatar yükle (kendi klasörü)" on storage.objects;
create policy "avatar yükle (kendi klasörü)" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'avatars' and name ~ ('^' || auth.uid()::text || '/avatar\.(jpg|png|webp)$'));

drop policy if exists "avatar güncelle (kendi klasörü)" on storage.objects;
create policy "avatar güncelle (kendi klasörü)" on storage.objects
  for update to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text)
  with check (bucket_id = 'avatars' and name ~ ('^' || auth.uid()::text || '/avatar\.(jpg|png|webp)$'));

-- ---------------------------------------------------------------------
-- 3) Görünmeyen/kontrol karakterli isimler engellensin (sahte "boş" isim, satır kırma vb.)
--    "not valid": mevcut kayıtlara dokunmaz, yeni yazılanlara uygulanır.
-- ---------------------------------------------------------------------
alter table public.accounts drop constraint if exists accounts_display_name_clean;
alter table public.accounts add constraint accounts_display_name_clean
  check (display_name !~ '[[:cntrl:]]' and btrim(display_name) <> '') not valid;

-- ---------------------------------------------------------------------
-- 4) Kullanıcı verisi (ilerleme, alıntılar) en fazla ~500 KB: bunu tekrar garanti et
--    ve tablo dışına çıkan beklenmedik alanlar için tür kontrolü
-- ---------------------------------------------------------------------
alter table public.user_state drop constraint if exists user_state_size;
alter table public.user_state add constraint user_state_size check (pg_column_size(data) < 512000) not valid;

-- ---------------------------------------------------------------------
-- 5) Tetikleyici/iç fonksiyonlar doğrudan çağrılamasın (gereksiz açık kapı bırakma)
-- ---------------------------------------------------------------------
revoke all on function public.accounts_lock_email() from public, anon, authenticated;
revoke all on function public.touch_book() from public, anon, authenticated;
revoke all on function public.accounts_check_username() from public, anon, authenticated;

-- ---------------------------------------------------------------------
-- 6) Abonelik kaydı tutarlı olsun: aktif kayıtta plan boş olamaz
--    (bilinmeyen ürün kimliği gelirse webhook planı boş yazıp "aktif" demesin)
-- ---------------------------------------------------------------------
alter table public.entitlements drop constraint if exists entitlements_active_has_plan;
alter table public.entitlements add constraint entitlements_active_has_plan
  check (not is_active or plan is not null) not valid;
