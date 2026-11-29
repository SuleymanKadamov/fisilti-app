-- =====================================================================
-- Pride and Prejudice iki kez eklenmiş: 'pride-prejudice' (en2, temiz metin) ve 'pride-and-prejudice' (EPUB).
-- Tek kitapta birleştirir. Tekrar çalıştırmak zararsız.
--  * Hangisinde ses kaydı varsa o kalır; ikisinde de yoksa 'pride-prejudice' kalır.
--  * Silinen kayıtta olup kalanda olmayan diller (çeviriler) bölümleri ve sesleriyle kalana taşınır.
--  * Yorumlar taşınır (aynı kullanıcının iki kitapta da yorumu varsa kalandaki korunur).
-- =====================================================================
begin;
do $$
declare
  keep text; drop_id text; l record;
begin
  if not exists (select 1 from public.books where id = 'pride-prejudice')
     or not exists (select 1 from public.books where id = 'pride-and-prejudice') then
    raise notice 'çift kayıt yok, bir şey yapılmadı'; return;
  end if;

  if (select count(*) from public.chapter_audio where book_id = 'pride-and-prejudice') >
     (select count(*) from public.chapter_audio where book_id = 'pride-prejudice') then
    keep := 'pride-and-prejudice'; drop_id := 'pride-prejudice';
  else
    keep := 'pride-prejudice'; drop_id := 'pride-and-prejudice';
  end if;

  for l in select e.lang, e.title from public.editions e
           where e.book_id = drop_id and not exists (select 1 from public.editions k where k.book_id = keep and k.lang = e.lang)
  loop
    insert into public.editions (book_id, lang, title) values (keep, l.lang, l.title);
    insert into public.chapters (book_id, lang, idx, title, body, duration_sec, audio_path)
      select keep, lang, idx, title, body, duration_sec, audio_path from public.chapters where book_id = drop_id and lang = l.lang;
    update public.chapter_audio set book_id = keep where book_id = drop_id and lang = l.lang;
    raise notice 'taşındı: % dili', l.lang;
  end loop;

  update public.reviews r set book_id = keep
   where r.book_id = drop_id and not exists (select 1 from public.reviews x where x.book_id = keep and x.user_id = r.user_id);

  delete from public.books where id = drop_id;   -- kalan baskı, bölüm ve sesler de silinir
  update public.books set published = true where id = keep;
  raise notice 'kalan: %, silinen: %', keep, drop_id;
end $$;
commit;
