-- EPUB ile eklenen 7 klasiğin kategorilerini ayarlar. Tekrar çalıştırılabilir.
update public.books b set categories = v.cats
from (values
  ('Alice’s Adventures in Wonderland', array['klasik','fantastik','cocuk']),
  ('Around the World in Eighty Days',  array['klasik','roman']),
  ('Frankenstein',                     array['klasik','bilimkurgu','roman']),
  ('Pride and Prejudice',              array['klasik','roman']),
  ('The Picture of Dorian Gray',       array['klasik','roman','felsefe']),
  ('The Wind in the Willows',          array['klasik','cocuk']),
  ('Treasure Island',                  array['klasik','roman'])
) as v(title, cats)
join public.editions e on e.lang = 'en' and e.title = v.title
where b.id = e.book_id;

-- Kontrol: 7 satır görmelisin
select e.title, b.categories from public.books b join public.editions e on e.book_id = b.id and e.lang = 'en'
where e.title in ('Alice’s Adventures in Wonderland','Around the World in Eighty Days','Frankenstein','Pride and Prejudice','The Picture of Dorian Gray','The Wind in the Willows','Treasure Island');
