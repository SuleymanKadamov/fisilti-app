-- =====================================================================
-- Security Advisor uyarıları (30 Ekim 2026)
-- Kural: Sadece veritabanı kurallarının (RLS) kullandığı "security definer" fonksiyonlar,
-- internetten çağrılamayan özel bir şemaya ("private") taşınır.
-- Uygulamanın bilerek çağırdığı 3 fonksiyon (chapter_list, is_admin, username_available)
-- public'te kalır; içleri zaten sadece kendi verini/zararsız bilgiyi döndürür.
-- =====================================================================

create schema if not exists private;
revoke all on schema private from public, anon;
grant usage on schema private to authenticated, service_role;

-- "ben aboneyim mi?" — sadece RLS kuralları kullanır, API'den çağrılamaz
create or replace function private.i_am_subscribed()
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
revoke all on function private.i_am_subscribed() from public, anon;
grant execute on function private.i_am_subscribed() to authenticated, service_role;

drop policy if exists "bölüm erişimi" on public.chapters;
create policy "bölüm erişimi" on public.chapters
  for select to authenticated using (
    exists (select 1 from public.books b where b.id = book_id and b.published)
    and (idx = 0 or private.i_am_subscribed())
  );

drop policy if exists "ses listesi: 1. bölüm herkese, gerisi abonelere" on public.chapter_audio;
create policy "ses listesi: 1. bölüm herkese, gerisi abonelere" on public.chapter_audio
  for select to authenticated using (
    exists (select 1 from public.books b where b.id = book_id and b.published)
    and (idx = 0 or private.i_am_subscribed())
  );

drop policy if exists "ses dosyası: 1. bölüm herkese, gerisi abonelere" on storage.objects;
create policy "ses dosyası: 1. bölüm herkese, gerisi abonelere" on storage.objects
  for select to authenticated using (
    bucket_id = 'audio'
    and exists (
      select 1 from public.chapter_audio a
      join public.books b on b.id = a.book_id and b.published
      where a.path = storage.objects.name
        and (a.idx = 0 or private.i_am_subscribed())
    )
  );

drop function if exists public.i_am_subscribed();

-- Supabase'in "yeni tablolarda RLS'i otomatik aç" özelliğinin fonksiyonu (varsa).
-- Bu bir olay tetikleyicisidir; internetten çağrılmasına gerek yok.
do $$
begin
  if exists (select 1 from pg_proc p join pg_namespace n on n.oid = p.pronamespace
             where n.nspname = 'public' and p.proname = 'rls_auto_enable') then
    execute 'revoke all on function public.rls_auto_enable() from public, anon, authenticated';
  end if;
end $$;
