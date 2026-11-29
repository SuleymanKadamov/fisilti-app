// Admin paneli için sunucu işlemleri.
// ÖNEMLİ: Asıl güvenlik sunucuda (veritabanı kuralları). Admin olmayan biri bu
// fonksiyonları çağırsa bile veritabanı reddeder. Buradaki kontroller sadece arayüz içindir.
import { BUILTIN_BOOKS, estimateDuration, type Lang } from '@/data/books';
import type { EpubBook } from './epub';
import { supabase } from './supabase';

export type AdminChapter = { title: string; body: string };
export type AdminEdition = { title: string; chapters: AdminChapter[] };
export type AdminBook = {
  id: string;
  author: string;
  categories: string[];
  color: string;
  ink: string;
  kids_age_group: '3-5' | '6-8' | '9-12' | null;
  description: { tr: string; en: string; uz: string };
  published: boolean;
  cover_path: string | null;
  sort: number;
  updated_at?: string;
};
export type AdminListItem = AdminBook & { langs: Lang[]; title: string };

const need = () => {
  if (!supabase) throw new Error('Sunucu bağlı değil');
  return supabase;
};

/** Sunucu tek seferde en fazla 1000 satır verir: uzun listeler sayfa sayfa çekilir
 *  (yoksa 1000+ bölümlü bir kitabı kaydederken sondaki bölümler silinirdi) */
async function all<T>(page: (from: number, to: number) => PromiseLike<{ data: unknown; error: unknown }>) {
  const out: T[] = [];
  for (let from = 0; ; from += 1000) {
    const { data, error } = await page(from, from + 999);
    if (error) return { data: null, error };
    out.push(...((data ?? []) as T[]));
    if (!Array.isArray(data) || data.length < 1000) return { data: out, error: null };
  }
}

export async function isAdmin() {
  if (!supabase) return false;
  const { data, error } = await supabase.rpc('is_admin');
  return !error && data === true;
}

export async function listBooks(): Promise<AdminListItem[]> {
  const sb = need();
  const [b, e] = await Promise.all([
    all((a, z) => sb.from('books').select('id,author,categories,color,ink,kids_age_group,description,published,cover_path,sort,updated_at').order('sort').order('created_at').order('id').range(a, z)),
    all((a, z) => sb.from('editions').select('book_id,lang,title').order('book_id').order('lang').range(a, z)),
  ]);
  if (b.error) throw b.error;
  if (e.error) throw e.error;
  return (b.data as AdminBook[]).map((book) => {
    const eds = (e.data as { book_id: string; lang: Lang; title: string }[]).filter((x) => x.book_id === book.id);
    return { ...book, langs: eds.map((x) => x.lang), title: eds.find((x) => x.lang === 'tr')?.title ?? eds[0]?.title ?? book.id };
  });
}

export async function loadBook(id: string) {
  const sb = need();
  const [b, e, c, a] = await Promise.all([
    sb.from('books').select('id,author,categories,color,ink,kids_age_group,description,published,cover_path,sort,updated_at').eq('id', id).maybeSingle(),
    sb.from('editions').select('lang,title').eq('book_id', id),
    all((a2, z) => sb.from('chapters').select('lang,idx,title,body').eq('book_id', id).order('lang').order('idx').range(a2, z)),
    all((a2, z) => sb.from('chapter_audio').select('lang,idx,narrator').eq('book_id', id).order('lang').order('idx').order('narrator').range(a2, z)),
  ]);
  if (b.error) throw b.error;
  if (c.error) throw c.error; // bölümler eksik gelirse kaydetmek onları silebilirdi: hiç açma
  if (!b.data) return null;
  const editions: Partial<Record<Lang, AdminEdition>> = {};
  for (const ed of (e.data ?? []) as { lang: Lang; title: string }[]) {
    editions[ed.lang] = {
      title: ed.title,
      chapters: ((c.data ?? []) as { lang: Lang; idx: number; title: string; body: string }[]).filter((x) => x.lang === ed.lang).map((x) => ({ title: x.title, body: x.body })),
    };
  }
  const audio: Record<string, string[]> = {};
  for (const x of (a.data ?? []) as { lang: Lang; idx: number; narrator: string }[]) (audio[`${x.lang}:${x.idx}`] ??= []).push(x.narrator);
  const desc = (b.data.description ?? {}) as Partial<AdminBook['description']>;
  return { book: { ...(b.data as AdminBook), description: { tr: desc.tr ?? '', en: desc.en ?? '', uz: desc.uz ?? '' } }, editions, audio };
}

/** Kitabı ve bütün dillerini kaydeder. Bir dilin başlığı boşsa o dil silinir. */
export async function saveBook(book: AdminBook, editions: Partial<Record<Lang, AdminEdition>>, before: Partial<Record<Lang, number>>) {
  const sb = need();
  const { updated_at: _u, ...row } = book;
  const r = await sb.from('books').upsert(row);
  if (r.error) throw r.error;
  for (const [lang, ed] of Object.entries(editions) as [Lang, AdminEdition][]) {
    const chapters = ed.chapters.filter((c) => c.title.trim() && c.body.trim());
    const had = before[lang] ?? 0;
    if (!ed.title.trim() || chapters.length === 0) {
      if (had) {
        const d = await sb.from('editions').delete().eq('book_id', book.id).eq('lang', lang);
        if (d.error) throw d.error;
      }
      continue;
    }
    const er = await sb.from('editions').upsert({ book_id: book.id, lang, title: ed.title.trim() });
    if (er.error) throw er.error;
    const rows = chapters.map((c, idx) => ({ book_id: book.id, lang, idx, title: c.title.trim(), body: c.body.replace(/\r\n/g, '\n').trim(), duration_sec: estimateDuration(c.body) }));
    // Büyük kitaplarda tek istekte göndermek sunucu sınırını aşar → ~1 MB'lık parçalar
    for (let i = 0; i < rows.length; ) {
      let size = 0;
      let j = i;
      while (j < rows.length && (j === i || size + rows[j].body.length < 1_000_000)) size += rows[j++].body.length;
      const cr = await sb.from('chapters').upsert(rows.slice(i, j));
      if (cr.error) throw cr.error;
      i = j;
    }
    if (had > chapters.length) {
      const d = await sb.from('chapters').delete().eq('book_id', book.id).eq('lang', lang).gte('idx', chapters.length);
      if (d.error) throw d.error;
    }
  }
}

export async function deleteBook(id: string) {
  const sb = need();
  const { error } = await sb.from('books').delete().eq('id', id);
  if (error) throw error;
  const files = await sb.storage.from('covers').list(id);
  if (files.data?.length) await sb.storage.from('covers').remove(files.data.map((f) => `${id}/${f.name}`));
}

/** Kapak resmini yükler ve kitaba bağlar (kitap önce kaydedilmiş olmalı). Eski kapak silinir. */
export async function uploadCover(id: string, localUri: string, mime?: string | null) {
  const buf = await (await fetch(localUri)).arrayBuffer();
  const type = mime === 'image/png' ? 'image/png' : mime === 'image/webp' ? 'image/webp' : 'image/jpeg';
  return uploadCoverBytes(id, buf, type);
}

export async function uploadCoverBytes(id: string, buf: ArrayBuffer | Uint8Array, type: 'image/jpeg' | 'image/png' | 'image/webp') {
  const sb = need();
  if (buf.byteLength > 5 * 1024 * 1024) throw new Error('Resim 5 MB’tan büyük olamaz');
  const ext = type === 'image/png' ? 'png' : type === 'image/webp' ? 'webp' : 'jpg';
  const path = `${id}/cover-${Date.now().toString(36)}.${ext}`;
  const { error } = await sb.storage.from('covers').upload(path, buf, { contentType: type, upsert: true });
  if (error) throw error;
  const u = await sb.from('books').update({ cover_path: path }).eq('id', id);
  if (u.error) throw u.error;
  const old = await sb.storage.from('covers').list(id);
  const stale = (old.data ?? []).map((f) => `${id}/${f.name}`).filter((p) => p !== path);
  if (stale.length) await sb.storage.from('covers').remove(stale);
  return path;
}

export const slugify = (s: string) =>
  s
    .toLocaleLowerCase('tr')
    .replace(/ı/g, 'i')
    .replace(/ğ/g, 'g')
    .replace(/ü/g, 'u')
    .replace(/ş/g, 's')
    .replace(/ö/g, 'o')
    .replace(/ç/g, 'c')
    .normalize('NFD')
    .replace(/[̀-ͯ]/g, '')
    .replace(/[^a-z0-9]+/g, '-')
    .replace(/^-+|-+$/g, '')
    .slice(0, 60);

/** Uygulamanın içindeki örnek kitapları sunucuya YAYINDA olarak kopyalar (zaten olanlara dokunmaz) */
export async function importSamples() {
  const existing = new Set((await need().from('books').select('id')).data?.map((r) => r.id as string) ?? []);
  let i = 0;
  for (const b of BUILTIN_BOOKS) {
    if (existing.has(b.id)) continue; // var olan kitaba dokunma
    const eds: Partial<Record<Lang, AdminEdition>> = {};
    for (const [lang, ed] of Object.entries(b.editions) as [Lang, NonNullable<(typeof b.editions)[Lang]>][]) {
      eds[lang] = { title: ed.title, chapters: ed.chapters.map((c) => ({ title: c.title, body: c.text })) };
    }
    await saveBook(
      { id: b.id, author: b.author, categories: b.categories, color: b.color, ink: b.ink, kids_age_group: b.kids?.ageGroup ?? null, description: b.description, published: true, cover_path: null, sort: i++ },
      eds,
      {},
    );
  }
}

const PALETTE: [string, string][] = [['#6E2A2A', '#F6E3D3'], ['#2F4F6F', '#FFFFFF'], ['#3E5A3A', '#F6E3D3'], ['#5B3A6E', '#FFFFFF'], ['#B4622A', '#1E1B16'], ['#2F6B5E', '#FFFFFF'], ['#1F1F2A', '#F6E3D3'], ['#E8D9C0', '#3B2A17']];

/** EPUB'dan okunan kitabı TASLAK olarak ekler; kitabın kimliğini döner. Kapak yüklenemezse kitap yine eklenir. */
export async function importEpub(e: EpubBook, lang: Lang, sort = 0): Promise<{ id: string; coverError?: string }> {
  const sb = need();
  const baseId = (slugify(`${e.title} ${e.author}`).slice(0, 52).replace(/-+$/, '') || 'kitap').padEnd(2, 'x');
  const taken = new Set(((await sb.from('books').select('id').like('id', `${baseId}%`)).data ?? []).map((r) => r.id as string));
  let id = baseId;
  for (let n = 2; taken.has(id); n++) id = `${baseId}-${n}`;
  const [color, ink] = PALETTE[Math.floor(Math.random() * PALETTE.length)];
  const descLang = lang === 'en' || lang === 'uz' ? lang : 'tr';
  const description = { tr: '', en: '', uz: '', [descLang]: e.description };
  await saveBook(
    { id, author: e.author, categories: [], color, ink, kids_age_group: null, description: description as AdminBook['description'], published: false, cover_path: null, sort },
    { [lang]: { title: e.title, chapters: e.chapters } },
    {},
  );
  if (e.cover) {
    try {
      await uploadCoverBytes(id, e.cover.bytes, e.cover.mime);
    } catch (err) {
      return { id, coverError: (err as Error).message };
    }
  }
  return { id };
}

// ---------------------------------------------------------------------
// Hikâye videoları (ana sayfadaki halkalar)
// ---------------------------------------------------------------------
export type AdminStory = { id: string; book_id: string; video_path: string; caption: string | null; lang: string | null; published: boolean; sort: number; created_at: string; url: string };

export async function listStories(): Promise<AdminStory[]> {
  const sb = need();
  const { data, error } = await sb.from('stories').select('id,book_id,video_path,caption,lang,published,sort,created_at').order('sort').order('created_at', { ascending: false });
  if (error) throw error;
  return ((data ?? []) as Omit<AdminStory, 'url'>[]).map((r) => ({ ...r, url: sb.storage.from('stories').getPublicUrl(r.video_path).data.publicUrl }));
}

/** Videoyu yükler ve kitaba hikâye olarak bağlar (en fazla 50 MB, mp4/mov/webm) */
export async function uploadStory(bookId: string, buf: ArrayBuffer | Uint8Array, mime: string | null | undefined, caption: string, lang: 'tr' | 'en' | 'uz' | null) {
  const sb = need();
  if (buf.byteLength > 50 * 1024 * 1024) throw new Error('Video 50 MB’tan büyük olamaz. Daha kısa ya da daha düşük kalitede kaydet.');
  const type = mime === 'video/quicktime' ? 'video/quicktime' : mime === 'video/webm' ? 'video/webm' : 'video/mp4';
  const ext = type === 'video/quicktime' ? 'mov' : type === 'video/webm' ? 'webm' : 'mp4';
  const path = `${bookId}/story-${Date.now().toString(36)}.${ext}`;
  const up = await sb.storage.from('stories').upload(path, buf, { contentType: type, upsert: false });
  if (up.error) throw up.error;
  const ins = await sb.from('stories').insert({ book_id: bookId, video_path: path, caption: caption.trim() || null, lang });
  if (ins.error) {
    await sb.storage.from('stories').remove([path]);
    throw ins.error;
  }
}

export async function setStoryPublished(id: string, published: boolean) {
  const { error } = await need().from('stories').update({ published }).eq('id', id);
  if (error) throw error;
}

export async function deleteStory(s: AdminStory) {
  const sb = need();
  const { error } = await sb.from('stories').delete().eq('id', s.id);
  if (error) throw error;
  await sb.storage.from('stories').remove([s.video_path]);
}
