-- =====================================================================
-- SESLER: her bölümün her anlatıcı sesi için ayrı bir ses dosyası
-- Dosyalar "audio" deposunda (özel). Yolu: kitap/dil/anlatıcı/bölüm.mp3
-- 1. bölüm herkese açık, diğer bölümler sadece abonelere.
-- =====================================================================

create table public.chapter_audio (
  book_id text not null,
  lang text not null,
  idx int not null,
  narrator text not null check (narrator ~ '^[a-z0-9-]{2,30}$'),
  path text not null unique check (path ~ '^[a-z0-9-]+/[a-z]{2}/[a-z0-9-]+/[0-9]+\.mp3$'),
  duration_sec real not null default 0 check (duration_sec >= 0),
  created_at timestamptz not null default now(),
  primary key (book_id, lang, idx, narrator),
  foreign key (book_id, lang, idx) references public.chapters (book_id, lang, idx) on delete cascade
);

alter table public.chapter_audio enable row level security;

create policy "ses listesi: 1. bölüm herkese, gerisi abonelere" on public.chapter_audio
  for select to authenticated using (
    exists (select 1 from public.books b where b.id = book_id and b.published)
    and (idx = 0 or public.has_active_subscription(auth.uid()))
  );
-- yazma politikası YOK → sesleri sadece seslendirme betiği (secret key) ekler

-- eski depo kuralını yenisiyle değiştir (artık chapter_audio tablosuna bakıyor)
drop policy if exists "ses dosyası: 1. bölüm herkese, gerisi abonelere" on storage.objects;

create policy "ses dosyası: 1. bölüm herkese, gerisi abonelere" on storage.objects
  for select to authenticated using (
    bucket_id = 'audio'
    and exists (
      select 1 from public.chapter_audio a
      join public.books b on b.id = a.book_id and b.published
      where a.path = storage.objects.name
        and (a.idx = 0 or public.has_active_subscription(auth.uid()))
    )
  );
