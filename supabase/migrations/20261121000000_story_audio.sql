-- =====================================================================
-- HİKÂYE SESLERİ: "stories" deposu artık seslendirme dosyalarını (mp3) ve listesini (json) de kabul eder.
-- Sesleri bilgisayardaki betik yükler: node scripts/generate-audio.mjs --stories
-- Tekrar çalıştırmak zararsız.
-- =====================================================================
update storage.buckets
set allowed_mime_types = array['video/mp4', 'video/quicktime', 'video/webm', 'audio/mpeg', 'application/json']
where id = 'stories';
