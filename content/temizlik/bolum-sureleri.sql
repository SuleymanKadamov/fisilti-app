-- =====================================================================
-- Bölüm sürelerini düzeltir (Supabase SQL Editor'de bir kere çalıştır; tekrar çalıştırmak zararsız)
-- EPUB ile eklenen kitaplarda süre 0 kalmıştı, unpxygulama her bölümü "1 dk" gösteriyordu.
--  - Ses dosyası olan bölüm: gerçek ses süresi
--  - Olmayan: metin uzunluğundan tahmin (yaklaşık saniyede 11,5 harf)
-- =====================================================================
update public.chapters c
set duration_sec = greatest(1, round(coalesce(
      (select max(a.duration_sec) from public.chapter_audio a where a.book_id = c.book_id and a.lang = c.lang and a.idx = c.idx),
      char_length(c.body) / 11.5)))
where c.duration_sec = 0
   or exists (select 1 from public.chapter_audio a
              where a.book_id = c.book_id and a.lang = c.lang and a.idx = c.idx and round(a.duration_sec) <> c.duration_sec);

-- sonuç: süresi hâlâ 0 olan bölüm kalmamalı
select count(*) filter (where duration_sec = 0) as sifir_kalan, count(*) as toplam_bolum from public.chapters;
