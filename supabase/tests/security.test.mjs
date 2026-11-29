import { PGlite } from '@electric-sql/pglite';
import fs from 'fs';
// Veritabanı güvenlik testleri: Supabase'e yüklemeden önce bilgisayarda çalıştırılır.
// Çalıştır: npm run test:db
const here = (p) => new URL(p, import.meta.url);
const db = new PGlite();
const stub = `
create role anon; create role authenticated; create role service_role bypassrls;
create schema auth; create table auth.users (id uuid primary key, email text);
create function auth.uid() returns uuid language sql stable as $$ select nullif(current_setting('test.uid', true),'')::uuid $$;
create schema storage;
create table storage.buckets (id text primary key, name text, public boolean, file_size_limit bigint, allowed_mime_types text[]);
create table storage.objects (id serial, bucket_id text, name text);
alter table storage.objects enable row level security;
create function storage.foldername(name text) returns text[] language sql immutable as $$ select string_to_array(name,'/') $$;
create schema cron; create function cron.schedule(a text, b text, c text) returns bigint language sql as $$ select 1::bigint $$;
`;
let mig = fs.readFileSync(here('../migrations/20261026000000_init.sql'),'utf8')
  .replace(/create extension[^;]+;/g,'');
await db.exec(stub);
await db.exec(mig);
await db.exec(fs.readFileSync(here('../migrations/20261026120000_audio.sql'),'utf8'));
await db.exec(fs.readFileSync(here('../migrations/20261027000000_admin.sql'),'utf8'));
await db.exec(fs.readFileSync(here('../migrations/20261027010000_security.sql'),'utf8'));
await db.exec(fs.readFileSync(here('../migrations/20261028000000_profile_sub.sql'),'utf8'));
await db.exec(fs.readFileSync(here('../seed.sql'),'utf8'));
await db.exec(`grant usage on schema public, storage, auth to authenticated, service_role;
grant all on all tables in schema public to authenticated, service_role;
grant all on all tables in schema storage to authenticated;
grant execute on all functions in schema public, auth, storage to authenticated, service_role;
grant select on auth.users to authenticated; grant usage on all sequences in schema storage to authenticated;`);
// Supabase'de fonksiyonlar oluşturulunca herkese açılır; sertleştirme bunu geri alır
await db.exec(fs.readFileSync(here('../migrations/20261030000000_hardening.sql'),'utf8'));
await db.exec(fs.readFileSync(here('../migrations/20261030120000_advisor.sql'),'utf8'));
const A='11111111-1111-1111-1111-111111111111', B='22222222-2222-2222-2222-222222222222';
await db.exec(`insert into auth.users values ('${A}','a@gmail.com'),('${B}','b@gmail.com')`);
const as = async (uid, sql, role='authenticated') => {
  try {
    await db.exec(`reset role; select set_config('test.uid','${uid}',false); select set_config('request.jwt.claims','{"role":"${role}"}',false); set role ${role};`);
    const r = await db.query(sql); await db.exec('reset role'); return 'OK ' + JSON.stringify(r.rows);
  } catch (e) { await db.exec('reset role'); return 'ERR ' + e.message; }
};
let failed = 0;
const log = (n, r, expectOk) => {
  const pass = expectOk === undefined ? true : r.startsWith('OK') === expectOk;
  if (!pass) failed++;
  console.log(pass ? '✔' : '✘', n.padEnd(50), r.slice(0, 110));
};
log('A kendi hesabını oluşturur', await as(A, `insert into accounts (id,email,display_name,birthday) values ('${A}','sahte@x.com','Ali','2000-05-01') returning email`), true);
log('A, B adına hesap açmaya çalışır', await as(A, `insert into accounts (id,email,display_name,birthday) values ('${B}','x','Hacker','2000-01-01')`), false);
log('B 10 yaşında hesap açmaya çalışır', await as(B, `insert into accounts (id,email,display_name,birthday) values ('${B}','x','Kid','2016-01-01')`), false);
log('B boş isimle hesap açmaya çalışır', await as(B, `insert into accounts (id,email,display_name,birthday) values ('${B}','x','','2000-01-01')`), false);
log('B, A’nın hesabını okumaya çalışır', await as(B, `select * from accounts`));
log('A e-postasını değiştirmeye çalışır', await as(A, `update accounts set email='evil@x.com', last_birthday_email_year=2099 where id='${A}' returning email, last_birthday_email_year`));
log('A kendine abonelik vermeye çalışır', await as(A, `insert into entitlements (user_id,plan,is_active) values ('${A}','yearly',true)`), false);
log('Sunucu A’ya abonelik yazar', await as(A, `insert into entitlements (user_id,plan,is_active) values ('${A}','yearly',true)`, 'service_role'), true);
log('A aboneliğini okur', await as(A, `select plan,is_active from entitlements`));
log('B, A’nın aboneliğini okumaya çalışır', await as(B, `select * from entitlements`));
log('Sunucu doğum günü yılını yazabilir', await as(A, `update accounts set last_birthday_email_year=2026 where id='${A}' returning last_birthday_email_year`, 'service_role'));
await db.exec(`insert into books (id,author,color,ink,published) values ('test','X','#000000','#FFFFFF',true);
insert into editions values ('test','tr','Test'); insert into chapters (book_id,lang,idx,title,body) values ('test','tr',0,'1','ücretsiz'),('test','tr',1,'2','kilitli');`);
log('B (abone değil) bölümleri okur', await as(B, `select idx from chapters`));
log('A (abone) bölümleri okur', await as(A, `select idx from chapters`));
log('A kitap eklemeye çalışır', await as(A, `insert into books (id,author,color,ink) values ('hack','x','#000000','#000000')`), false);
log('A kendi verisini kaydeder', await as(A, `insert into user_state (user_id,data) values ('${A}','{"x":1}') returning user_id`), true);
log('B, A’nın verisini okumaya çalışır', await as(B, `select * from user_state`));
log('A başkasının klasörüne avatar yüklemeye çalışır', await as(A, `insert into storage.objects (bucket_id,name) values ('avatars','${B}/avatar.jpg')`), false);
log('A kendi klasörüne avatar yükler', await as(A, `insert into storage.objects (bucket_id,name) values ('avatars','${A}/avatar.jpg') returning name`), true);

// e-posta değiştirilemez, doğum günü yılı kullanıcı tarafından değiştirilemez
const e = await as(A, `select email, last_birthday_email_year from accounts`);
log('E-posta ve doğum günü yılı korunuyor', e, true);
if (!e.includes('a@gmail.com')) failed++;
const others = await as(B, `select * from accounts`);
if (others !== 'OK []') failed++;
const free = await as(B, `select count(*)::int as n from chapters where idx > 0`);
log('Abone olmayan kilitli bölüm göremez', free, true);
if (!free.includes('"n":0')) failed++;
// --- sesler ---
await db.exec(`insert into chapter_audio (book_id,lang,idx,narrator,path,duration_sec) values
  ('suc-ve-ceza','tr',0,'deniz','suc-ve-ceza/tr/deniz/0.mp3',30),('suc-ve-ceza','tr',1,'deniz','suc-ve-ceza/tr/deniz/1.mp3',30);
  insert into storage.objects (bucket_id,name) values ('audio','suc-ve-ceza/tr/deniz/0.mp3'),('audio','suc-ve-ceza/tr/deniz/1.mp3');`);
const freeAudio = await as(B, `select idx from chapter_audio where book_id='suc-ve-ceza' order by idx`);
log('Abone olmayan sadece 1. bölüm sesini görür', freeAudio, true);
if (freeAudio !== 'OK [{"idx":0}]') failed++;
const subAudio = await as(A, `select idx from chapter_audio where book_id='suc-ve-ceza' order by idx`);
log('Abone bütün bölüm seslerini görür', subAudio, true);
if (!subAudio.includes('"idx":1')) failed++;
const freeFile = await as(B, `select name from storage.objects where bucket_id='audio' order by name`);
log('Abone olmayan kilitli ses dosyasını indiremez', freeFile, true);
if (freeFile.includes('/1.mp3')) failed++;
log('Kullanıcı ses ekleyemez', await as(A, `insert into chapter_audio (book_id,lang,idx,narrator,path) values ('suc-ve-ceza','tr',0,'kerem','suc-ve-ceza/tr/kerem/0.mp3')`), false);
log('Sahte dosya yolu reddedilir', await as(A, `insert into chapter_audio (book_id,lang,idx,narrator,path) values ('suc-ve-ceza','tr',0,'kerem','../../etc/passwd')`, 'service_role'), false);

// --- admin paneli ---
const C='33333333-3333-3333-3333-333333333333';
await db.exec(`insert into auth.users values ('${C}','admin@gmail.com'); insert into admins values ('${C}')`);
log('Admin kendini ekleyemez (B)', await as(B, `insert into admins values ('${B}')`), false);
log('Admin listesini kimse okuyamaz', await as(B, `select * from admins`));
if ((await as(B, `select * from admins`)) !== 'OK []') failed++;
log('B admin mi? (hayır)', await as(B, `select public.is_admin() as a`));
if (!(await as(B, `select public.is_admin() as a`)).includes('false')) failed++;
log('Admin yayında olmayan kitap ekler', await as(C, `insert into books (id,author,color,ink,published) values ('taslak','Y','#111111','#EEEEEE',false) returning id`), true);
log('Admin baskı ekler', await as(C, `insert into editions values ('taslak','tr','Taslak') returning lang`), true);
log('Admin bölüm ekler', await as(C, `insert into chapters (book_id,lang,idx,title,body) values ('taslak','tr',0,'1','metin'),('taslak','tr',1,'2','gizli') returning idx`), true);
const hidden = await as(B, `select id from books where id='taslak'`);
log('Kullanıcı taslak kitabı göremez', hidden, true);
if (hidden !== 'OK []') failed++;
log('Kullanıcı kitabı değiştiremez', await as(A, `update books set author='hack' where id='suc-ve-ceza' returning id`));
if ((await as(A, `update books set author='hack' where id='suc-ve-ceza' returning id`)) !== 'OK []') failed++;
log('Kullanıcı kitabı silemez', await as(A, `delete from books where id='suc-ve-ceza' returning id`));
if ((await as(A, `delete from books where id='suc-ve-ceza' returning id`)) !== 'OK []') failed++;
log('Kullanıcı kapak yükleyemez', await as(A, `insert into storage.objects (bucket_id,name) values ('covers','suc-ve-ceza/kapak.jpg')`), false);
log('Admin kapak yükler', await as(C, `insert into storage.objects (bucket_id,name) values ('covers','taslak/kapak.jpg') returning name`), true);
log('Admin kitabı yayınlar', await as(C, `update books set published=true, cover_path='taslak/kapak.jpg' where id='taslak' returning id`), true);
const list = await as(B, `select idx, title from public.chapter_list() where book_id='taslak'`);
log('Bölüm listesi: kilitli bölüm adı görünür', list, true);
if (!list.includes('"idx":1')) failed++;
const body = await as(B, `select idx from chapters where book_id='taslak'`);
log('…ama kilitli bölüm metni görünmez', body, true);
if (body !== 'OK [{"idx":0}]') failed++;
log('Çok uzun bölüm reddedilir', await as(C, `insert into chapters (book_id,lang,idx,title,body) values ('taslak','tr',2,'x',repeat('a',200001))`), false);
log('Geçersiz kapak yolu reddedilir', await as(C, `update books set cover_path='../x.jpg' where id='taslak'`), false);

// --- güvenlik turu ---
log('Kullanıcı verisi dizi olamaz', await as(A, `update user_state set data='[1,2]'::jsonb where user_id='${A}'`), false);
log('Çok uzun ilgi alanı reddedilir', await as(A, `update accounts set interests=array[repeat('x',500)] where id='${A}'`), false);

// --- kullanıcı adı + abonelik iptali ---
await as(B, `insert into accounts (id,email,display_name,birthday) values ('${B}','x','Banu','1999-03-03')`);
log('A kullanıcı adı alır (büyük harf küçülür)', await as(A, `update accounts set username='Ali_kitap' where id='${A}' returning username`), true);
log('B aynı adı farklı harfle almaya çalışır', await as(B, `update accounts set username='ali_kitap' where id='${B}'`), false);
log('Geçersiz kullanıcı adı reddedilir', await as(B, `update accounts set username='1abc' where id='${B}'`), false);
log('Ayrılmış kullanıcı adı reddedilir', await as(B, `update accounts set username='admin' where id='${B}'`), false);
const taken = await as(B, `select public.username_available('ali_kitap') as ok`);
log('B için ali_kitap dolu görünür', taken, true);
if (!taken.includes('false')) failed++;
const mine = await as(A, `select public.username_available('ali_kitap') as ok`);
log('A için kendi adı boşta görünür', mine, true);
if (!mine.includes('true')) failed++;
log('Giriş yapmamış kullanıcı ad soramaz', await as('', `select public.username_available('ali_kitap')`), false);
log('A doğum gününü 10 yaşa çekemez', await as(A, `update accounts set birthday='2018-01-01' where id='${A}'`), false);
log('A kendi aboneliğini yenilemeye açamaz', await as(A, `update entitlements set will_renew=true where user_id='${A}' returning user_id`));
if ((await as(A, `update entitlements set will_renew=true where user_id='${A}' returning user_id`)) !== 'OK []') failed++;
log('Sunucu iptali yazar (will_renew=false)', await as(A, `update entitlements set will_renew=false where user_id='${A}' returning will_renew`, 'service_role'), true);

// --- güvenlik turu 2 ---
log('B, A’nın aboneliğini sorgulayamaz', await as(B, `select public.has_active_subscription('${A}') as x`), false);
const me = await as(A, `select private.i_am_subscribed() as x`);
log('A kendi aboneliğini sorabilir', me, true);
if (!me.includes('true')) failed++;
const meB = await as(B, `select private.i_am_subscribed() as x`);
log('B (abone değil) için hayır', meB, true);
if (!meB.includes('false')) failed++;
const stillLocked = await as(B, `select count(*)::int as n from chapters where idx > 0`);
log('Sertleştirme sonrası kilitli bölüm hâlâ kapalı', stillLocked, true);
if (!stillLocked.includes('"n":0')) failed++;
const stillOpen = await as(A, `select count(*)::int as n from chapters where idx > 0 and book_id='test'`);
log('Abone hâlâ kilitli bölümü okur', stillOpen, true);
if (!stillOpen.includes('"n":1')) failed++;
log('A klasörüne başka adla dosya yükleyemez', await as(A, `insert into storage.objects (bucket_id,name) values ('avatars','${A}/dolu-dolu-1.jpg')`), false);
log('A iç içe klasöre yükleyemez', await as(A, `insert into storage.objects (bucket_id,name) values ('avatars','${A}/x/avatar.jpg')`), false);
log('A avatar.png yükleyebilir', await as(A, `insert into storage.objects (bucket_id,name) values ('avatars','${A}/avatar.png') returning name`), true);
log('Kontrol karakterli isim reddedilir', await as(A, `update accounts set display_name=E'Ali\\nAdmin' where id='${A}'`), false);
log('Sadece boşluk isim reddedilir', await as(A, `update accounts set display_name='   ' where id='${A}'`), false);
log('Tetikleyici fonksiyonu doğrudan çağrılamaz', await as(A, `select public.touch_book()`), false);
log('Sunucu plansız aktif abonelik yazamaz', await as(B, `insert into entitlements (user_id,plan,is_active) values ('${B}',null,true)`, 'service_role'), false);
log('Tetikleyiciler hâlâ çalışır: A adını değiştirir', await as(A, `update accounts set display_name='Ali Veli' where id='${A}' returning display_name`), true);
log('Tetikleyiciler hâlâ çalışır: admin bölüm ekler', await as(C, `insert into chapters (book_id,lang,idx,title,body) values ('taslak','tr',3,'4','yeni') returning idx`), true);
const lockedAudio = await as(B, `select name from storage.objects where bucket_id='audio' order by name`);
log('Sertleştirme sonrası kilitli ses dosyası kapalı', lockedAudio, true);
if (lockedAudio.includes('/1.mp3')) failed++;

log('Eski public.i_am_subscribed kaldırıldı', await as(A, `select public.i_am_subscribed()`), false);
log('Giriş yapmamış biri private şemaya giremez', await as('', `select private.i_am_subscribed()`, 'anon'), false);

console.log(failed ? `\n${failed} test BAŞARISIZ` : '\nTüm güvenlik testleri geçti');
process.exit(failed ? 1 : 0);
