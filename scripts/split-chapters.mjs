// =====================================================================
// ÇOK UZUN BÖLÜMLERİ BÖLER
// EPUB'dan eklenen bazı kitaplarda bütün kitap tek bir "bölüm" olarak gelmiş. Bu hem okumayı zorlaştırır
// hem de ses dosyası Supabase'in 50 MB sınırını aşar. Bu script çok uzun bölümleri kitabın kendi
// bölüm başlıklarından (I, II, III… / Capítulo / Chapter) ya da başlık yoksa paragraf sınırlarından böler.
//
//   node scripts/split-chapters.mjs                                  → hangi kitaplarda çok uzun bölüm var, listeler (hiçbir şey değiştirmez)
//   node scripts/split-chapters.mjs --book=sombrero-tres-picos --lang=es          → nasıl bölüneceğini gösterir
//   node scripts/split-chapters.mjs --book=sombrero-tres-picos --lang=es --apply  → gerçekten böler
//
//   ... --keep=6-41 → sadece bu sıradaki bölümleri tut, gerisini (önsöz, sözlük, notlar) at
//
// Önce bölümlerin yedeği scripts/yedek/ klasörüne yazılır. Anahtarlar .env.audio dosyasından okunur.
// =====================================================================
import { createClient } from '@supabase/supabase-js';
import { mkdirSync, readFileSync, writeFileSync } from 'node:fs';

const args = Object.fromEntries(process.argv.slice(2).map((a) => { const [k, v] = a.replace(/^--/, '').split('='); return [k, v ?? true]; }));
const env = Object.fromEntries(
  readFileSync('.env.audio', 'utf8').split(/\r?\n/).map((l) => l.match(/^\s*([A-Z0-9_]+)\s*=\s*(.*?)\s*$/)).filter(Boolean).map((m) => [m[1], m[2].replace(/^["']|["']$/g, '')]),
);
const db = createClient(env.SUPABASE_URL, env.SUPABASE_SECRET_KEY, { auth: { persistSession: false } });
const LIMIT = Number(args.limit ?? 60000); // bundan uzun bölümler bölünür (~45 dk ses)
const TARGET = 25000; // başlık bulunamazsa her parça yaklaşık bu kadar

async function all(make) {
  const out = [];
  for (let from = 0; ; from += 500) {
    const { data, error } = await make().range(from, from + 499);
    if (error) throw error;
    out.push(...data);
    if (data.length < 500) return out;
  }
}

// ---- liste modu ----
if (!args.book) {
  const rows = await all(() => db.from('chapters').select('book_id, lang, idx, title, body').order('book_id').order('lang').order('idx'));
  const long = rows.filter((r) => r.body.length > LIMIT);
  if (!long.length) console.log('Çok uzun bölüm yok 👍');
  for (const r of long) console.log(`${r.book_id} (${r.lang}) · ${r.idx + 1}. bölüm "${r.title.slice(0, 40)}" · ${Math.round(r.body.length / 1000)}K karakter (~${Math.round(r.body.length / 11.5 / 60)} dk ses)`);
  if (long.length) console.log('\nBölmek için:  node scripts/split-chapters.mjs --book=KİTAP --lang=DİL --apply');
  process.exit(0);
}

const lang = args.lang;
if (!lang) { console.error('✘ --lang=… gerekli (örn. --lang=es)'); process.exit(1); }
const chapters = await all(() => db.from('chapters').select('idx, title, body, duration_sec').eq('book_id', args.book).eq('lang', lang).order('idx'));
if (!chapters.length) { console.error('✘ Bu kitap/dilde bölüm yok'); process.exit(1); }

const ROMAN = /^(?:[IVXLC]{1,7})\.?$/;
const HEAD = /^(?:(?:cap[ií]tulo|chapter|chapitre|bölüm|bob|tratado|parte|jornada|acto)\s+[\wIVXLCÁÉÍÓÚáéíóú]+\.?|[IVXLC]{1,7}\.?(?:\s*[—–.-]\s*.{1,80})?)$/i;
// "VIII A toda prisa" gibi: Romen rakamı + boşluk + büyük harfle başlayan kısa başlık (sonunda nokta yok)
const ROMAN_TITLE = /^(?:[IVXLC]{2,7}|[IVX])\s+[A-ZÁÉÍÓÚÑ¿¡][^.!?]{1,70}$/;
const STAGE = /^(?:jornada|acto)\b/i;
// kitabın sonundaki ekler: ayrı parça olsun ki --keep ile atılabilsin
const BACK = /^(?:notes?|footnotes?|vocabulary|glossary|index|índice|indice|notas|vocabulario)\s*[:.]?$/i;
function isHead(p) {
  const s = p.trim();
  return s.length <= 90 && !/[,;:]$/.test(s) && (ROMAN.test(s) || HEAD.test(s) || ROMAN_TITLE.test(s) || BACK.test(s));
}

function split(ch) {
  const paras = ch.body.split(/\n\s*\n/).map((p) => p.trim()).filter(Boolean);
  const heads = paras.map((p, i) => (isHead(p) ? i : -1)).filter((i) => i >= 0);
  const parts = [];
  if (heads.length >= 3) {
    // kitabın kendi bölüm başlıklarından böl (başlık + hemen arkasındaki kısa alt başlık bölüm adı olur)
    if (heads[0] > 0) parts.push({ title: ch.title, paras: paras.slice(0, heads[0]), lead: true });
    heads.forEach((h, k) => {
      const end = heads[k + 1] ?? paras.length;
      let title = paras[h];
      let from = h + 1;
      if (from < end && paras[from].length <= 80 && !/[.!?…]$/.test(paras[from])) title = `${title}. ${paras[from++]}`;
      title = title.replace(/\.\.+/g, '.');
      // oyunlarda "JORNADA PRIMERA" tek başına anlamsız: oyunun adını başına ekle
      if (STAGE.test(title)) title = `${ch.title.replace(/\.$/, '')} — ${title.charAt(0) + title.slice(1).toLowerCase()}`;
      parts.push({ title, paras: paras.slice(from, end) });
    });
  } else {
    let cur = [];
    let n = 0;
    for (const p of paras) {
      cur.push(p);
      n += p.length;
      if (n >= TARGET) { parts.push({ paras: cur }); cur = []; n = 0; }
    }
    if (cur.length) {
      if (n < TARGET / 4 && parts.length) parts[parts.length - 1].paras.push(...cur);
      else parts.push({ paras: cur });
    }
    parts.forEach((p, k) => (p.title = `${ch.title} (${k + 1})`));
  }
  // çok kısa parçaları (boş başlıklar vb.) bir öncekine ekle; çok uzunları yine böl
  const out = [];
  for (const p of parts) {
    const body = p.paras.join('\n\n');
    if (body.length < 300 && out.length) out[out.length - 1].body += '\n\n' + body;
    else if (body.length > 0) out.push({ title: p.title.slice(0, 200), body, lead: p.lead });
  }
  return out.flatMap((p) => (p.body.length > LIMIT * 1.5 && heads.length >= 3 ? split({ title: p.title, body: p.body }) : [p]));
}

const next = [];
let changed = -1;
for (const ch of chapters) {
  if (ch.body.length > LIMIT) {
    if (changed < 0) changed = next.length;
    const parts = split(ch);
    // bölümün ilk başlıktan önceki kısmı aslında bir önceki bölümün devamı (EPUB bölümü yarıda kesmiş)
    if (parts[0]?.lead && next.length > changed) next[next.length - 1].body += '\n\n' + parts.shift().body;
    next.push(...parts);
  } else next.push({ title: ch.title, body: ch.body, duration_sec: ch.duration_sec });
}
// --keep=6-41: sadece bu bölümleri tut (editör önsözü, sözlük, notlar gibi kitaba ait olmayan kısımları atmak için)
if (args.keep) {
  const [a, b] = String(args.keep).split('-').map(Number);
  const kept = next.slice(a - 1, (b || a));
  next.length = 0;
  next.push(...kept);
  changed = 0;
}
if (changed < 0) { console.log(`Bu kitapta ${LIMIT / 1000}K karakterden uzun bölüm yok.`); process.exit(0); }

console.log(`\n${args.book} (${lang}): ${chapters.length} bölüm → ${next.length} bölüm\n`);
next.forEach((c, i) => console.log(`${String(i + 1).padStart(3)}. ${c.title.slice(0, 45).padEnd(45)} ${String(Math.round(c.body.length / 1000)).padStart(3)}K  ${c.body.replace(/\s+/g, ' ').slice(0, 55)}`));

const { data: audio } = await db.from('chapter_audio').select('idx, narrator').eq('book_id', args.book).eq('lang', lang).gte('idx', changed);
if (audio?.length) console.log(`\n⚠ ${changed + 1}. bölümden sonraki ${audio.length} ses kaydı silinecek (sıra numaraları değişiyor). Seslendirme scripti onları yeniden yapar.`);

if (!args.apply) {
  console.log('\nBu sadece önizleme. Uygun görünüyorsa sonuna --apply ekleyip tekrar çalıştır.\n');
  process.exit(0);
}

mkdirSync('scripts/yedek', { recursive: true });
const backup = `scripts/yedek/${args.book}-${lang}-${new Date().toISOString().slice(0, 19).replace(/[:T]/g, '-')}.json`;
writeFileSync(backup, JSON.stringify(chapters, null, 1));
console.log(`\nYedek: ${backup}`);

// değişen bölümden itibaren sil ve yeniden yaz (bu bölümlerin ses kayıtları da otomatik silinir)
const del = await db.from('chapters').delete().eq('book_id', args.book).eq('lang', lang).gte('idx', changed);
if (del.error) { console.error('✘ Silinemedi:', del.error.message); process.exit(1); }
const rows = next.slice(changed).map((c, k) => ({ book_id: args.book, lang, idx: changed + k, title: c.title, body: c.body, duration_sec: Math.round(c.body.length / 11.5) }));
for (let i = 0; i < rows.length; i += 50) {
  const ins = await db.from('chapters').insert(rows.slice(i, i + 50));
  if (ins.error) {
    console.error(`✘ Yazılamadı: ${ins.error.message}\nYedekten geri yüklemek için bana yaz; yedek dosyası: ${backup}`);
    process.exit(1);
  }
}
console.log(`✔ Bitti: ${rows.length} bölüm yazıldı. Şimdi sesi üret:\n   node scripts/generate-audio.mjs --book=${args.book} --lang=${lang} --first --one --azure\n`);
