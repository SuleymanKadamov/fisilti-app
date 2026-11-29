-- =====================================================================
-- EPUB ile eklenen kitapları düzenler (Supabase SQL Editor'de bir kere çalıştır; tekrar çalıştırmak zararsız)
--  1) Çift eklenen kitaplardan birini siler (bölümü en çok / dili en çok olan kalır)
--  2) Kalan kitaba kısa ve temiz bir kimlik verir (uygulamadaki çizilmiş kapak bu kimlikle eşleşir)
--  3) Yazar / kitap adı / kategori düzeltir, Gutenberg'in kapak resmini kaldırır
--  4) "Project Gutenberg" lisans bölümlerini ve metin içindeki Gutenberg başlık/son yazılarını temizler
-- =====================================================================
begin;

drop table if exists pg_temp.m;
create temp table m (pat text, lang text, new_id text, title text, author text, cats text[], kids text, color text, ink text);
insert into m values
  ('Pride and Prejudice%',            'en', 'pride-and-prejudice', 'Pride and Prejudice', 'Jane Austen', '{roman,klasik}', null, '#3E4A5E', '#F4EEE4'),
  ('Around the World in Eighty Days%','en', 'around-the-world', 'Around the World in Eighty Days', 'Jules Verne', '{roman,klasik}', null, '#2E5A6E', '#F4EEE4'),
  ('Frankenstein%',                   'en', 'frankenstein', 'Frankenstein', 'Mary Shelley', '{fantastik,klasik}', null, '#2A3A2E', '#E8F0E4'),
  ('The Wind in the Willows%',        'en', 'wind-in-the-willows', 'The Wind in the Willows', 'Kenneth Grahame', '{roman,klasik}', null, '#3E5A32', '#F2F6E8'),
  ('Alice%',                          'en', 'alice', null, 'Lewis Carroll', '{fantastik,klasik}', null, '#6E4A8A', '#F6F0FA'),
  ('The Picture of Dorian Gray%',     'en', 'dorian-gray', null, null, null, null, null, null),
  ('Treasure Island%',                'en', 'treasure-island', null, null, null, null, null, null),
  ('The Adventures of Sherlock Holmes%','en','sherlock-holmes', 'The Adventures of Sherlock Holmes', 'Arthur Conan Doyle', '{polisiye,klasik}', null, '#2A2A32', '#F0ECE4'),
  ('The Time Machine%',               'en', 'time-machine', 'The Time Machine', 'H. G. Wells', '{bilimkurgu,klasik}', null, '#1E2E4A', '#E8F0FA'),
  ('Crime and Punishment%',           'en', 'crime-and-punishment', 'Crime and Punishment', 'Fyodor Dostoyevsky · tr. Constance Garnett', '{roman,klasik}', null, '#4A1E1E', '#F6E6E0'),
  ('Meditations%',                    'en', 'meditations', 'Meditations', 'Marcus Aurelius · tr. George Long', '{felsefe,klasik}', null, '#5A4A32', '#F6F0E4'),
  ('The Art of War%',                 'en', 'art-of-war', 'The Art of War', 'Sun Tzu · tr. Lionel Giles', '{felsefe,tarih}', null, '#6E2A1E', '#FAEEE4'),
  ('The Jungle Book%',                'en', 'jungle-book', 'The Jungle Book', 'Rudyard Kipling', '{cocuk}', '9-12', '#2E6A3A', '#F0FAEE'),
  ('The Wonderful Wizard of Oz%',     'en', 'wizard-of-oz', 'The Wonderful Wizard of Oz', 'L. Frank Baum', '{cocuk}', '6-8', '#2E8A5A', '#F0FAF4'),
  ('Peter Pan%',                      'en', 'peter-pan', 'Peter Pan', 'J. M. Barrie', '{cocuk}', '6-8', '#3A5AAA', '#EEF2FC'),
  ('Doña Perfecta%',                  'es', 'dona-perfecta', 'Doña Perfecta', 'Benito Pérez Galdós', '{roman,klasik}', null, '#5A3A4A', '#F8EEF2'),
  ('Obras escogidas%',                'es', 'becquer', 'Rimas y leyendas (Obras escogidas)', 'Gustavo Adolfo Bécquer', '{siir,oyku,klasik}', null, '#2E2A4A', '#EEECFA'),
  ('Teatro selecto%',                 'es', 'calderon', 'Teatro selecto (La vida es sueño y otras)', 'Pedro Calderón de la Barca', '{tiyatro,klasik}', null, '#4A3A1E', '#F8F0E0'),
  ('El sombrero de tres picos%',      'es', 'sombrero-tres-picos', 'El sombrero de tres picos', 'Pedro Antonio de Alarcón', '{oyku,klasik}', null, '#8A3A2A', '#FCEEE8');

do $$
declare r record; keep text; c record;
begin
  for r in select * from m loop
    -- bu kalıba uyan kitaplar: önce zaten temiz kimlikli olan, sonra dili en çok, bölümü en çok, en eski olan kalır
    keep := null;
    for c in
      select b.id from public.books b
      join public.editions e on e.book_id = b.id and e.lang = r.lang
      where e.title ilike r.pat
      order by (b.id = r.new_id) desc,
               (select count(*) from public.editions x where x.book_id = b.id) desc,
               (select count(*) from public.chapters x where x.book_id = b.id) desc,
               b.created_at asc
    loop
      if keep is null then keep := c.id;
      else
        delete from public.books where id = c.id;          -- çift kayıt (baskıları ve bölümleri de silinir)
        raise notice 'silindi: %', c.id;
      end if;
    end loop;
    continue when keep is null;

    -- temiz kimliğe taşı
    if keep <> r.new_id and not exists (select 1 from public.books where id = r.new_id) then
      if exists (select 1 from public.chapter_audio where book_id = keep) then
        raise notice 'sesi olduğu için taşınmadı: %', keep;
      else
        insert into public.books (id, author, categories, color, ink, kids_age_group, description, published, created_at, sort, cover_path)
          select r.new_id, author, categories, color, ink, kids_age_group, description, published, created_at, sort, null from public.books where id = keep;
        insert into public.editions (book_id, lang, title) select r.new_id, lang, title from public.editions where book_id = keep;
        update public.chapters set book_id = r.new_id where book_id = keep;
        delete from public.books where id = keep;
        raise notice 'taşındı: % → %', keep, r.new_id;
        keep := r.new_id;
      end if;
    end if;

    update public.books set
      author = coalesce(r.author, author),
      categories = coalesce(r.cats, categories),
      kids_age_group = case when r.cats is null then kids_age_group else r.kids end,
      color = coalesce(r.color, color),
      ink = coalesce(r.ink, ink),
      cover_path = case when r.cats is null then cover_path else null end,
      published = true
    where id = keep;
    if r.title is not null then
      update public.editions set title = r.title where book_id = keep and lang = r.lang;
    end if;
  end loop;
end $$;

-- Gutenberg lisans/başlık bölümleri
delete from public.chapters
where title ilike '%gutenberg%'
   or (char_length(body) < 8000 and (body ilike '%project gutenberg license%' or body ilike '%START OF THE PROJECT GUTENBERG%' or body ilike '%START OF THIS PROJECT GUTENBERG%'));
-- metnin içine karışmış Gutenberg baş/son yazıları
update public.chapters set body = btrim(left(body, strpos(body, '*** END OF') - 1))
where body like '%*** END OF THE PROJECT GUTENBERG%' or body like '%*** END OF THIS PROJECT GUTENBERG%';
update public.chapters set body = btrim((select substr(x, strpos(x, '***') + 3) from (select substr(body, strpos(body, '*** START OF') + 12) as x) t))
where body like '%*** START OF THE PROJECT GUTENBERG%' or body like '%*** START OF THIS PROJECT GUTENBERG%';
delete from public.chapters where char_length(btrim(body)) = 0;

-- silinen bölümlerden sonra sıra numaralarını boşluksuz yap (0, 1, 2, ...)
update public.chapters c set idx = 1000000 + n.rn
from (select book_id, lang, idx, row_number() over (partition by book_id, lang order by idx) - 1 as rn from public.chapters) n
where c.book_id = n.book_id and c.lang = n.lang and c.idx = n.idx
  and exists (select 1 from public.chapters g where g.book_id = c.book_id and g.lang = c.lang
              group by g.book_id, g.lang having max(g.idx) + 1 <> count(*) or min(g.idx) <> 0)
  and not exists (select 1 from public.chapter_audio a where a.book_id = c.book_id);
update public.chapters set idx = idx - 1000000 where idx >= 1000000;

commit;

-- sonuç
select b.id, string_agg(e.lang || ': ' || e.title, ' · ') as baskilar, b.author,
       (select count(*) from public.chapters c where c.book_id = b.id) as bolum, b.cover_path
from public.books b join public.editions e on e.book_id = b.id
where b.id in (select new_id from m)
group by b.id, b.author, b.cover_path order by b.id;
