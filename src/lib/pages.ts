// Basılı kitap gibi sayfa numaraları.
// Sayfa sayısı bölümün uzunluğundan hesaplanır (yazı boyutundan bağımsız): herkes "48. sayfa"
// dediğinde aynı yeri görür. ~250 kelime = 1 sayfa (basılı bir romanın ortalama sayfası).
// Bölüm uzunluğu için sunucudaki tahmini okuma süresi kullanılır (≈2,5 kelime/sn → 100 sn ≈ 250 kelime).
import type { Edition } from '@/data/books';

const SEC_PER_PAGE = 100;
/** Ortalama sessiz okuma hızı (kelime/dk): "bölümde ~6 dk kaldı" için */
export const READ_WPM = 220;

export const chapterPages = (ed: Edition, i: number) => Math.max(1, Math.round((ed.chapters[i]?.durationSec ?? 0) / SEC_PER_PAGE));

/** Bölümün ilk sayfasının numarası (1'den başlar) */
export function chapterStart(ed: Edition, i: number) {
  let n = 1;
  for (let k = 0; k < i && k < ed.chapters.length; k++) n += chapterPages(ed, k);
  return n;
}

export function bookPages(ed: Edition) {
  return chapterStart(ed, ed.chapters.length) - 1;
}

/** Bölümdeki konumdan (0–1) sayfa numarası */
export function pageAt(ed: Edition, chapter: number, frac: number) {
  const n = chapterPages(ed, chapter);
  return chapterStart(ed, chapter) + Math.min(n - 1, Math.floor(Math.max(0, frac) * n));
}

/** Sayfa numarasından bölüm ve bölüm içi konum */
export function locatePage(ed: Edition, page: number) {
  const total = bookPages(ed);
  const p = Math.max(1, Math.min(total, Math.round(page)));
  for (let i = 0; i < ed.chapters.length; i++) {
    const start = chapterStart(ed, i);
    const n = chapterPages(ed, i);
    if (p < start + n) return { chapter: i, frac: (p - start) / n };
  }
  return { chapter: ed.chapters.length - 1, frac: 0 };
}

/** Kitabın tamamında ne kadar ilerlendi (0–1) */
export function bookFrac(ed: Edition, chapter: number, frac: number) {
  const total = bookPages(ed);
  if (!total) return 0;
  const done = chapterStart(ed, chapter) - 1 + Math.max(0, Math.min(1, frac)) * chapterPages(ed, chapter);
  return Math.min(1, done / total);
}
