-- 1) İlk denemeler için konan 3 kısa ÖRNEK masalı siler: Renkli Bulutlar, Uykucu Ayı Pofuduk, Ay'a Giden Kaplumbağa.
--    Gerçek 8 masal (Pıtırcık, Fındık Sincap, ...) kalır. Bölümler/sesler otomatik silinir (on delete cascade).
--    Güvenlik: bir dilinde 3'ten fazla bölümü olan kitaba dokunmaz.
with ornek(id) as (values ('bulutlar'), ('pofuduk'), ('kaplumbaga')),
bolum as (
  select b.id, coalesce(max(c.n), 0) as en_cok
  from public.books b
  left join (select book_id, lang, count(*) as n from public.chapters group by book_id, lang) c on c.book_id = b.id
  where b.id in (select id from ornek)
  group by b.id
)
delete from public.books
where id in (select id from bolum where en_cok <= 3)
returning id as silinen_masal;

-- 2) Sefiller: EPUB'dan gelen mermer desenli iç kapak yerine uygulamadaki çizilmiş kapak görünsün
update public.books set cover_path = null, updated_at = now()
where id = 'les-miserables-victor-hugo'
returning id, cover_path;
