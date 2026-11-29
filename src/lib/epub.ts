// EPUB dosyasını okuyup kitaba çevirir: başlık, yazar, dil, kapak ve bölümler.
// EPUB aslında bir ZIP dosyası; içinde XHTML sayfaları ve bir "içindekiler" var.
// Bu dosya hem telefonda hem web'de çalışır (sadece saf JavaScript kullanır).
import { unzipSync } from 'fflate';
import type { Lang } from '@/data/books';

export type EpubChapter = { title: string; body: string };
export type EpubBook = {
  title: string;
  author: string;
  lang: Lang | null; // tanınmayan dil ise null (kullanıcı seçer)
  rawLang: string;
  description: string;
  cover: { bytes: Uint8Array; mime: 'image/jpeg' | 'image/png' | 'image/webp' } | null;
  chapters: EpubChapter[];
  words: number;
};

const MAX_BODY = 190_000; // veritabanı sınırı 200.000 karakter
const MAX_FILE = 80 * 1024 * 1024;
const LANG_IDS: Lang[] = ['tr', 'en', 'uz', 'ar', 'es'];

const td = new TextDecoder('utf-8');
const ENT: Record<string, string> = {
  amp: '&', lt: '<', gt: '>', quot: '"', apos: "'", nbsp: ' ', shy: '', mdash: '—', ndash: '–', hellip: '…',
  lsquo: '‘', rsquo: '’', ldquo: '“', rdquo: '”', laquo: '«', raquo: '»', bull: '•', middot: '·', copy: '©',
  eacute: 'é', egrave: 'è', agrave: 'à', aacute: 'á', iacute: 'í', oacute: 'ó', uacute: 'ú', ntilde: 'ñ',
  ccedil: 'ç', Ccedil: 'Ç', ouml: 'ö', Ouml: 'Ö', uuml: 'ü', Uuml: 'Ü', auml: 'ä', euml: 'ë', iuml: 'ï',
  acirc: 'â', ecirc: 'ê', icirc: 'î', ocirc: 'ô', ucirc: 'û', Eacute: 'É', iexcl: '¡', iquest: '¿', zwnj: '‌',
};
export const decodeEntities = (s: string) =>
  s.replace(/&(#x[0-9a-f]+|#\d+|[a-z]+);/gi, (m, e: string) => {
    if (e[0] === '#') {
      const n = e[1] === 'x' || e[1] === 'X' ? parseInt(e.slice(2), 16) : parseInt(e.slice(1), 10);
      return Number.isFinite(n) && n > 0 && n < 0x110000 ? String.fromCodePoint(n) : '';
    }
    return ENT[e] ?? m;
  });

const clean = (s: string) =>
  decodeEntities(s.replace(/<[^>]*>/g, ' '))
    .replace(/\s+/g, ' ')
    .replace(/\s+([:;,.!?])/g, '$1')
    .trim();

/** XHTML sayfasını düz metne çevirir; paragraflar arasında boş satır bırakır */
export function htmlToText(html: string) {
  let s = html
    .replace(/<head[\s\S]*?<\/head>/gi, '')
    .replace(/<(script|style|svg|math)[\s\S]*?<\/\1>/gi, '')
    .replace(/<!--[\s\S]*?-->/g, '')
    .replace(/<(sup|rt|rp)[^>]*>[\s\S]*?<\/\1>/gi, '') // dipnot numaraları, ruby
    .replace(/<br\s*\/?>/gi, '\u0001')
    .replace(/<\/?(p|div|h[1-6]|li|blockquote|tr|section|article|pre|hr|dd|dt|figcaption|table)[^>]*>/gi, '\n\n')
    .replace(/<[^>]*>/g, '');
  s = decodeEntities(s).replace(/ /g, ' ');
  return s
    .split(/\n{2,}/)
    .map((p) => p.replace(/\s+/g, ' ').split('\u0001').map((l) => l.trim()).filter(Boolean).join('\n'))
    .filter(Boolean)
    .join('\n\n');
}

const firstHeading = (html: string) => {
  const m = html.match(/<h([1-3])[^>]*>([\s\S]*?)<\/h\1>/i);
  return m ? clean(m[2]) : '';
};

const attr = (tag: string, name: string) => {
  const m = tag.match(new RegExp(`\\s${name}\\s*=\\s*("([^"]*)"|'([^']*)')`, 'i'));
  return m ? decodeEntities(m[2] ?? m[3] ?? '') : null;
};

const dirOf = (p: string) => (p.includes('/') ? p.slice(0, p.lastIndexOf('/') + 1) : '');
function resolve(base: string, href: string) {
  let h = href.split('#')[0];
  try {
    h = decodeURIComponent(h);
  } catch {}
  const parts = (base + h).split('/');
  const out: string[] = [];
  for (const p of parts) {
    if (p === '..') out.pop();
    else if (p !== '.' && p !== '') out.push(p);
  }
  return out.join('/');
}

const metaText = (opf: string, tag: string) => {
  const m = opf.match(new RegExp(`<(?:dc:)?${tag}\\b[^>]*>([\\s\\S]*?)<\\/(?:dc:)?${tag}>`, 'i'));
  return m ? clean(m[1]) : '';
};

const splitLong = (c: EpubChapter): EpubChapter[] => {
  if (c.body.length <= MAX_BODY) return [c];
  const paras = c.body.split('\n\n');
  const parts: string[] = [];
  let cur = '';
  for (const p of paras) {
    if (cur && cur.length + p.length + 2 > MAX_BODY) {
      parts.push(cur);
      cur = '';
    }
    cur = cur ? `${cur}\n\n${p}` : p.slice(0, MAX_BODY);
  }
  if (cur) parts.push(cur);
  return parts.map((body, i) => ({ title: i ? `${c.title} (${i + 1})`.slice(0, 200) : c.title, body }));
};

export function parseEpub(data: Uint8Array): EpubBook {
  if (data.byteLength > MAX_FILE) throw new Error('Dosya çok büyük (en fazla 80 MB)');
  let files: Record<string, Uint8Array>;
  try {
    files = unzipSync(data, { filter: (f) => !/\.(mp3|mp4|m4a|ogg|woff2?|ttf|otf)$/i.test(f.name) });
  } catch {
    throw new Error('Bu dosya EPUB değil ya da bozuk');
  }
  const get = (p: string) => {
    const f = files[p] ?? files[Object.keys(files).find((k) => k.toLowerCase() === p.toLowerCase()) ?? ''];
    return f ? td.decode(f) : null;
  };
  const container = get('META-INF/container.xml');
  const opfPath = container?.match(/full-path\s*=\s*"([^"]+)"/i)?.[1] ?? Object.keys(files).find((k) => k.endsWith('.opf'));
  const opf = opfPath ? get(opfPath) : null;
  if (!opfPath || !opf) throw new Error('EPUB içinde kitap bilgisi (OPF) bulunamadı');
  const base = dirOf(opfPath);

  // Dosya listesi (manifest)
  const items = new Map<string, { href: string; type: string; props: string }>();
  for (const tag of opf.match(/<item\b[^>]*>/gi) ?? []) {
    const id = attr(tag, 'id');
    const href = attr(tag, 'href');
    if (id && href) items.set(id, { href: resolve(base, href), type: attr(tag, 'media-type') ?? '', props: attr(tag, 'properties') ?? '' });
  }

  // Okuma sırası (spine)
  const spine: string[] = [];
  for (const tag of opf.match(/<itemref\b[^>]*>/gi) ?? []) {
    const it = items.get(attr(tag, 'idref') ?? '');
    if (it && attr(tag, 'linear') !== 'no' && /html|xml/i.test(it.type)) spine.push(it.href);
  }
  if (!spine.length) throw new Error('EPUB içinde okunacak sayfa yok');

  // İçindekiler: EPUB3 "nav" veya EPUB2 "ncx" → dosya başına ilk başlık
  const toc = new Map<string, string>();
  const nav = [...items.values()].find((i) => /\bnav\b/.test(i.props));
  const navHtml = nav ? get(nav.href) : null;
  if (navHtml) {
    const tocPart = navHtml.match(/<nav\b[^>]*(?:epub:)?type\s*=\s*"toc"[^>]*>([\s\S]*?)<\/nav>/i)?.[1] ?? navHtml;
    for (const m of tocPart.matchAll(/<a\b([^>]*)>([\s\S]*?)<\/a>/gi)) {
      const href = attr(m[1], 'href');
      const title = clean(m[2]);
      if (href && title) {
        const f = resolve(dirOf(nav!.href), href);
        if (!toc.has(f)) toc.set(f, title);
      }
    }
  }
  if (!toc.size) {
    const ncx = [...items.values()].find((i) => /dtbncx/i.test(i.type));
    const ncxXml = ncx ? get(ncx.href) : null;
    for (const m of ncxXml?.matchAll(/<navPoint\b[\s\S]*?<text>([\s\S]*?)<\/text>[\s\S]*?<content\b([^>]*)>/gi) ?? []) {
      const src = attr(m[2], 'src');
      const title = clean(m[1]);
      if (src && title) {
        const f = resolve(dirOf(ncx!.href), src);
        if (!toc.has(f)) toc.set(f, title);
      }
    }
  }

  // Bölümler: içindekilerde başlığı olan sayfa yeni bölüm başlatır; olmayan sayfa öncekine eklenir
  const out: EpubChapter[] = [];
  let pending: { title: string; parts: string[]; fromToc: boolean; head: string[] } | null = null;
  const flush = () => {
    if (!pending) return;
    const paras = pending.parts.join('\n\n').trim().split('\n\n');
    const norm = (x: string) => x.replace(/[\s\u2060]+/g, ' ').trim().toLocaleLowerCase();
    // Başlık metnin başında tekrar ediyorsa çıkar ("I" + "Down the Rabbit-Hole" gibi)
    for (let k = 0; k < 3 && paras.length > 1 && paras[0].length < 160 && norm(pending.title).includes(norm(paras[0])); k++) paras.shift();
    // Başlık sadece numara ise ("I", "12") ve ilk satır kısa bir alt başlıksa, başlığa ekle
    if (/^([ivxlcdm]+|\d+)\.?$/i.test(pending.title.trim()) && paras.length > 1 && pending.head.includes(paras[0])) pending.title = `${pending.title.trim()}: ${paras.shift()}`;
    const body = paras.join('\n\n').trim();
    // Kapak, telif sayfası gibi kısa ön sayfaları at
    if (body.length >= (pending.fromToc ? 150 : 1200)) out.push(...splitLong({ title: pending.title.slice(0, 200), body }));
    pending = null;
  };
  for (const href of spine) {
    const html = get(href);
    if (!html) continue;
    // Kapak, iç kapak, künye, telif, içindekiler gibi sayfalar bölüm değildir
    const types = [...html.matchAll(/epub:type\s*=\s*"([^"]+)"/gi)].slice(0, 3).map((m) => m[1]).join(' ');
    const front = /\b(cover|titlepage|halftitlepage|imprint|colophon|copyright-page|loi|toc|frontispiece|landmarks|epigraph|dedication|endnotes|footnotes|rearnotes)\b/.test(types);
    const frontName = /(^|[\/_-])(cover|title|titlepage|copyright|colophon|imprint|toc|nav|uncopyright)[^\/]*\.x?html?$/i.test(href);
    if (front || (frontName && htmlToText(html).length < 4000)) continue;
    const text = htmlToText(html);
    const tocTitle = toc.get(href);
    if (tocTitle || !pending || !toc.size) {
      flush();
      const title = tocTitle || firstHeading(html) || `Bölüm ${out.length + 1}`;
      const head = html.match(/<(header|hgroup)\b[^>]*>([\s\S]*?)<\/\1>/i)?.[2];
      pending = { title, parts: [], fromToc: !!tocTitle, head: head ? htmlToText(head).split('\n\n') : [] };
    }
    if (text) pending!.parts.push(text);
  }
  flush();
  if (!out.length) throw new Error('EPUB içinde metin bulunamadı (resimli/taranmış bir kitap olabilir)');

  // Kapak resmi
  let coverHref = [...items.values()].find((i) => /cover-image/.test(i.props))?.href;
  if (!coverHref) {
    const metaCover = (opf.match(/<meta\b[^>]*>/gi) ?? []).find((t) => attr(t, 'name') === 'cover');
    const cid = metaCover ? attr(metaCover, 'content') : null;
    coverHref = (cid && items.get(cid)?.href) || [...items.entries()].find(([id, i]) => /cover/i.test(id + i.href) && /^image\//.test(i.type))?.[1].href;
  }
  let cover: EpubBook['cover'] = null;
  const cb = coverHref ? files[coverHref] : null;
  if (cb && cb.byteLength <= 5 * 1024 * 1024) {
    const mime = cb[0] === 0x89 && cb[1] === 0x50 ? 'image/png' : cb[0] === 0xff && cb[1] === 0xd8 ? 'image/jpeg' : cb[8] === 0x57 && cb[9] === 0x45 ? 'image/webp' : null;
    if (mime) cover = { bytes: cb, mime };
  }

  const rawLang = metaText(opf, 'language');
  const code = rawLang.toLowerCase().split(/[-_]/)[0];
  const lang = (LANG_IDS as string[]).includes(code) ? (code as Lang) : code === 'tur' ? 'tr' : code === 'eng' ? 'en' : code === 'uzb' ? 'uz' : code === 'ara' ? 'ar' : code === 'spa' ? 'es' : null;
  const words = out.reduce((n, c) => n + c.body.split(/\s+/).length, 0);
  return {
    title: (metaText(opf, 'title') || out[0].title).slice(0, 200),
    author: (metaText(opf, 'creator') || 'Bilinmiyor').slice(0, 200),
    lang,
    rawLang,
    description: clean(metaText(opf, 'description').replace(/&lt;/g, '<').replace(/&gt;/g, '>')).slice(0, 800),
    cover,
    chapters: out,
    words,
  };
}
