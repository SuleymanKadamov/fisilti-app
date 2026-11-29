// Hikâyelerin (story) ilk sahnesindeki "soru – cevap" yazıları ve seslendirme metinleri.
// Yazılar storyHooks.json'da (seslendirme betiği de aynı dosyayı okur: scripts/generate-audio.mjs --stories).
// Bazı kitaplara özel yazıldı; diğerleri türüne göre hazır yazılardan birini alır (kitaba göre hep aynısı seçilir).
// ÖNEMLİ: hookFor ve shortDesc'i değiştirirsen betikteki kopyalarını da aynı yap, yoksa ses yazıyla uyuşmaz.
import type { Book } from '@/data/books';
import type { UiLang } from '@/i18n';
import DATA from './storyHooks.json';

export type Hook = { q: string; a: string };
type Tri = Record<UiLang, Hook>;

const BOOK_HOOKS = DATA.book as Record<string, Tri>;
const GENRE_HOOKS = DATA.genre as Record<string, Tri[]>;

// küçük, kararlı bir karma: aynı kitap hep aynı kancayı alır
export function hash(s: string) {
  let h = 0;
  for (let i = 0; i < s.length; i++) h = (h * 31 + s.charCodeAt(i)) | 0;
  return Math.abs(h);
}

export const hasOwnHook = (id: string) => !!BOOK_HOOKS[id];

export function hookFor(book: Pick<Book, 'id' | 'categories'>, lang: UiLang): Hook {
  const own = BOOK_HOOKS[book.id];
  if (own) return own[lang];
  // ilk eşleşen tür (roman ve klasik en sona: daha özel türler öne)
  const order = [...book.categories].sort((a, b) => (['roman', 'klasik'].includes(a) ? 1 : 0) - (['roman', 'klasik'].includes(b) ? 1 : 0));
  const list = order.map((c) => GENRE_HOOKS[c]).find((x) => x?.length) ?? GENRE_HOOKS.roman;
  return list[hash(book.id) % list.length][lang];
}

/** Güne göre karıştırma: aynı gün hep aynı sonuç, ertesi gün bambaşka (iyi dağılım için 32-bit karıştırıcı) */
export function dayHash(id: string, day: string) {
  let h = hash(`${day}|${id}`);
  h ^= h >>> 16;
  h = Math.imul(h, 0x85ebca6b);
  h ^= h >>> 13;
  h = Math.imul(h, 0xc2b2ae35);
  h ^= h >>> 16;
  return h >>> 0;
}

/** Bugünün anahtarı (yerel saat, YYYY-MM-DD): hikâyeler her gün buna göre değişir */
export function dayKey(d = new Date()) {
  return `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
}

/**
 * Günün kancası: kitabın kendi kancası + türlerinin hazır kancaları arasından her gün başka biri.
 * voice: seslendirme dosyasının kimliği (kitabın kendi kancası → kitap id, hazır kanca → "g-<tür>-<sıra>").
 * ÖNEMLİ: betikteki (scripts/generate-audio.mjs) "g-<tür>-<sıra>" adlandırmasıyla aynı olmalı.
 */
export function hookOfDay(book: Pick<Book, 'id' | 'categories'>, lang: UiLang, day = dayKey()): { hook: Hook; voice: string } {
  const pool: { hook: Hook; voice: string }[] = [];
  const own = BOOK_HOOKS[book.id];
  if (own) pool.push({ hook: own[lang], voice: book.id }, { hook: own[lang], voice: book.id }); // kendi kancası iki kat sık
  const order = [...book.categories].sort((a, b) => (['roman', 'klasik'].includes(a) ? 1 : 0) - (['roman', 'klasik'].includes(b) ? 1 : 0));
  for (const c of order) (GENRE_HOOKS[c] ?? []).forEach((x, i) => pool.push({ hook: x[lang], voice: `g-${c}-${i}` }));
  if (!pool.length) GENRE_HOOKS.roman.forEach((x, i) => pool.push({ hook: x[lang], voice: `g-roman-${i}` }));
  return pool[dayHash(book.id, day) % pool.length];
}

/** Açıklamayı ~260 karakterde, cümle sonunda keser */
export function shortDesc(text: string, max = 260) {
  const t = text.trim();
  if (t.length <= max) return t;
  const cut = t.slice(0, max);
  const end = Math.max(cut.lastIndexOf('. '), cut.lastIndexOf('! '), cut.lastIndexOf('? '));
  return end > 80 ? cut.slice(0, end + 1) : `${cut.slice(0, cut.lastIndexOf(' '))}…`;
}
