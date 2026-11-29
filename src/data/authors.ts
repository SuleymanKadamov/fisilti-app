// Yazarlar: kitapların "author" alanından yazar sayfalarına bağlantı. Veri: authorList.ts (otomatik üretilir).
import { adultBooks, type Book } from './books';
import { type Author, AUTHORS } from './authorList';

export type { Author };
type L = 'tr' | 'en' | 'uz';

const norm = (s: string) => s.normalize('NFKD').replace(/[̀-ͯ]/g, '').replace(/[‘’ʻʼ'`]/g, "'").toLowerCase().trim();
const INDEX = new Map<string, Author>();
for (const a of AUTHORS) for (const m of a.match) INDEX.set(norm(m), a);

/** "Qodiriy, Behbudiy, Cho‘lpon" → 3 yazar; "Sophokles · Türkçesi: Sabahattin Ali" → sadece Sophokles (çevirmen sayılmaz) */
export function authorsOfBook(book: Pick<Book, 'author'>): Author[] {
  const parts = book.author
    .split(/[,·;&]| ve | and | va /)
    .map((p) => p.trim())
    .filter((p) => p && !p.includes(':'));
  const out: Author[] = [];
  for (const p of parts) {
    const a = INDEX.get(norm(p));
    if (a && !out.includes(a)) out.push(a);
  }
  return out;
}

export const getAuthor = (id: string) => AUTHORS.find((a) => a.id === id);

export const booksOfAuthor = (id: string, list: Book[] = adultBooks) => list.filter((b) => authorsOfBook(b).some((a) => a.id === id));

/** Katalogda en az bir kitabı olan yazarlar, en çok kitabı olan önce */
export function authorsWithBooks(list: Book[] = adultBooks) {
  const count = new Map<string, number>();
  for (const b of list) for (const a of authorsOfBook(b)) count.set(a.id, (count.get(a.id) ?? 0) + 1);
  return AUTHORS.filter((a) => count.has(a.id))
    .map((a) => ({ author: a, count: count.get(a.id)! }))
    .sort((x, y) => y.count - x.count || x.author.name.tr.localeCompare(y.author.name.tr, 'tr'));
}

export const authorName = (a: Author, lang: L) => a.name[lang] || a.name.tr;

/** "MÖ 497–406", "y. 1240–1320", "16. yy." gibi Türkçe ifadeleri arayüz diline çevirir */
export function authorYears(a: Author, lang: L) {
  let y = a.years;
  if (lang === 'en') y = y.replace(/MÖ /g, '').replace(/^y\. /, 'c. ').replace(/(\d+)\. yy\./, (_, n) => `${n}th c.`) + (a.years.startsWith('MÖ') ? ' BC' : '');
  if (lang === 'uz') y = y.replace(/MÖ /g, 'm.av. ').replace(/^y\. /, 'taxm. ').replace(/(\d+)\. yy\./, (_, n) => `${n}-asr`);
  return y;
}

/** Kitabın ilk yayımlandığı (ya da yazıldığı) yıl — bilinenler */
export const BOOK_YEAR: Record<string, string> = {
  // Türkçe
  'kurk-mantolu-madonna': '1943', 'icimizdeki-seytan': '1940', 'kuyucakli-yusuf': '1937', degirmen: '1935', kagni: '1936',
  'yeni-dunya': '1943', 'sirca-kosk': '1947', semaver: '1936', 'tevfik-fikret': '1900',
  // Özbekçe
  'otkan-kunlar': '1926', 'mehrobdan-chayon': '1929', 'kecha-va-kunduz': '1936', 'turkiy-guliston': '1913',
  'bogchasaroy-fontani': '1824', 'yegor-bulichov': '1932',
  // İngilizce
  'christmas-carol': '1843', 'dorian-gray': '1890', dracula: '1897', gatsby: '1925', 'jane-eyre': '1847', 'lady-with-dog': '1899',
  'treasure-island': '1883', alice: '1865', 'pride-prejudice': '1813', 'pride-and-prejudice': '1813', frankenstein: '1818',
  'sherlock-holmes': '1892', metamorphosis: '1915', 'peter-pan': '1911', 'around-the-world': '1872', 'wind-in-the-willows': '1908',
  'crime-and-punishment': '1866', 'les-miserables-victor-hugo': '1862', 'zaman-makinesi': '1895',
  'hound-baskervilles': '1902', 'study-in-scarlet': '1887', 'sign-of-four': '1890', 'father-brown': '1911', 'arsene-lupin': '1909', 'memoirs-sherlock': '1894',
  'poe-tales': '1841',
  // İspanyolca / Arapça
  'don-quijote': '1605', niebla: '1914', marianela: '1878', azul: '1888', lazarillo: '1554', 'fuente-ovejuna': '1619',
  'cuentos-quiroga': '1917', 'dona-perfecta': '1876', 'sombrero-tres-picos': '1874', calderon: '1635', ajniha: '1912', tawq: '1022',
  // Kasım 2026 eklenenler
  'wuthering-heights': '1847', 'time-machine': '1895', 'jekyll-hyde': '1886', 'call-of-the-wild': '1903', 'tom-sawyer': '1876', 'heart-of-darkness': '1899', 'anne-green-gables': '1908', 'secret-garden': '1911', 'importance-of-being-earnest': '1895', 'pepita-jimenez': '1874', 'hamza-sherlari': '1914', 'padarkush': '1911', 'dede-korkut': 'XV. yy', 'turk-sazi': '1914', 'tanzimat-siirleri': '1856', 'cholpon-hikoyalari': '1924', 'baxtsiz-kuyov': '1915', 'jadid-hikoyalari': '1904',
};
