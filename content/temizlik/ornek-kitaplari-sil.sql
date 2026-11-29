-- İlk baştaki 12 ÖRNEK kitabı siler (her birinde sadece 1-2 kısa bölüm vardı).
-- Güvenlik: listedeki bir kitabın herhangi bir dilinde 3'ten fazla bölüm varsa (yani gerçek kitapsa) DOKUNULMAZ.
-- Bölümler, baskılar ve sesler otomatik silinir (on delete cascade). Çocuk masalları silinmez.
-- Sonuçta silinen kitapların listesi görünür.
with ornek(id) as (values ('suc-ve-ceza'), ('pride'), ('otgan-kunlar'), ('don-quijote'), ('sherlock'), ('zaman-makinesi'), ('alice'), ('savas-sanati'), ('mesnevi'), ('kelile'), ('zenginlik'), ('dusunceler')),
bolum as (
  select b.id, coalesce(max(c.n), 0) as en_cok
  from public.books b
  left join (select book_id, lang, count(*) as n from public.chapters group by book_id, lang) c on c.book_id = b.id
  where b.id in (select id from ornek)
  group by b.id
)
delete from public.books
where id in (select id from bolum where en_cok <= 3)
returning id as silinen_kitap;
