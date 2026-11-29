// Kitap kataloğu: sunucudaki (admin panelinden eklenen) kitapları uygulamaya yükler.
// Sıra: önce telefondaki son kopya → sonra sunucudan güncel liste (en fazla birkaç saniye beklenir).
// Sunucuya ulaşılamazsa veya hiç yayında kitap yoksa uygulamanın içindeki örnek kitaplar gösterilir.
import AsyncStorage from '@react-native-async-storage/async-storage';
import { type Book, type CategoryId, type Lang, LANGS, setCatalog } from '@/data/books';
import { useApp } from '@/store';
import { supabase } from './supabase';

const CACHE_KEY = 'catalog-v2'; // v2: bölüm metinleri listede yok, okurken tek tek gelir
const PAGE = 1000; // sunucu tek seferde en fazla 1000 satır verir
const LANG_IDS = LANGS.map((l) => l.id);

type BookRow = {
  id: string;
  author: string;
  categories: string[];
  color: string;
  ink: string;
  kids_age_group: '3-5' | '6-8' | '9-12' | null;
  description: Partial<Record<'tr' | 'en' | 'uz', string>>;
  cover_path: string | null;
  updated_at: string;
  sort: number;
};
type EditionRow = { book_id: string; lang: Lang; title: string };
type ChapterMeta = { book_id: string; lang: Lang; idx: number; title: string; duration_sec: number };

export const coverUrl = (path: string, version?: string) => {
  if (!supabase) return undefined;
  const url = supabase.storage.from('covers').getPublicUrl(path).data.publicUrl;
  return version ? `${url}?v=${encodeURIComponent(version)}` : url;
};

function assemble(books: BookRow[], editions: EditionRow[], metas: ChapterMeta[]): Book[] {
  return books
    .map((b): Book => {
      const eds: Book['editions'] = {};
      for (const e of editions.filter((x) => x.book_id === b.id && LANG_IDS.includes(x.lang))) {
        const chapters = metas
          .filter((m) => m.book_id === b.id && m.lang === e.lang)
          .sort((x, y) => x.idx - y.idx)
          // metin burada yok: okuyucu açınca o bölümün metnini sunucudan getirir (fetchChapterText)
          .map((m) => ({ title: m.title, text: '', durationSec: m.duration_sec || 60 }));
        if (chapters.length) eds[e.lang] = { title: e.title, chapters };
      }
      const desc = b.description ?? {};
      return {
        id: b.id,
        title: eds.tr?.title ?? Object.values(eds)[0]?.title ?? b.id,
        author: b.author,
        categories: (b.categories.length ? b.categories : ['roman']) as CategoryId[],
        color: b.color,
        ink: b.ink,
        description: { tr: desc.tr ?? '', en: desc.en ?? desc.tr ?? '', uz: desc.uz ?? desc.tr ?? '' },
        editions: eds,
        kids: b.kids_age_group ? { ageGroup: b.kids_age_group } : undefined,
        coverUrl: b.cover_path ? coverUrl(b.cover_path, b.updated_at) : undefined,
      };
    })
    .filter((b) => Object.keys(b.editions).length > 0);
}

/** 1000 satırdan uzun listeleri sayfa sayfa çeker */
async function all<T>(page: (from: number, to: number) => PromiseLike<{ data: unknown; error: unknown }>): Promise<T[] | null> {
  const out: T[] = [];
  for (let from = 0; ; from += PAGE) {
    const { data, error } = await page(from, from + PAGE - 1);
    if (error || !Array.isArray(data)) return null;
    out.push(...(data as T[]));
    if (data.length < PAGE) return out;
  }
}

async function fetchCatalog(): Promise<Book[] | null> {
  const sb = supabase;
  if (!sb) return null;
  const { data: session } = await sb.auth.getSession();
  if (!session.session) return null; // kitaplar sadece giriş yapanlara açık
  const [books, editions, metas] = await Promise.all([
    all<BookRow>((a, z) => sb.from('books').select('id,author,categories,color,ink,kids_age_group,description,cover_path,updated_at,sort').eq('published', true).order('sort').order('created_at').order('id').range(a, z)),
    all<EditionRow>((a, z) => sb.from('editions').select('book_id,lang,title').order('book_id').order('lang').range(a, z)),
    all<ChapterMeta>((a, z) => sb.rpc('chapter_list').range(a, z)),
  ]);
  if (!books || !editions || !metas) return null;
  return assemble(books, editions, metas);
}

const withTimeout = <T,>(p: Promise<T>, ms: number) => Promise.race([p, new Promise<null>((r) => setTimeout(() => r(null), ms))]);

/** Giriş yapılınca listeyi yeniden çeker (ilk açılışta oturum yoksa liste boş kalıyordu) */
let watching = false;
function watchSignIn() {
  if (watching || !supabase) return;
  watching = true;
  supabase.auth.onAuthStateChange((event) => {
    if (event !== 'SIGNED_IN') return;
    setTimeout(() => {
      fetchCatalog()
        .then((list) => {
          if (!list?.length) return;
          setCatalog(list);
          useApp.setState((s) => ({ catalogRev: s.catalogRev + 1 }));
          AsyncStorage.setItem(CACHE_KEY, JSON.stringify(list)).catch(() => {});
        })
        .catch(() => {});
    }, 0);
  });
}

/** Uygulama açılırken bir kez çağrılır. Ekranlar bu bitmeden gösterilmez. */
export async function loadCatalog() {
  watchSignIn();
  try {
    const cached = await AsyncStorage.getItem(CACHE_KEY);
    if (cached) setCatalog(JSON.parse(cached) as Book[]);
  } catch {}
  const fresh = fetchCatalog().catch(() => null);
  const quick = await withTimeout(fresh, 8000);
  if (quick?.length) setCatalog(quick);
  // geç gelirse bir sonraki açılışta kullanılmak üzere saklanır
  fresh.then((list) => {
    if (list?.length) AsyncStorage.setItem(CACHE_KEY, JSON.stringify(list)).catch(() => {});
  });
}

/** Abone olduktan sonra kilitli bölümün metni telefonda yoksa sunucudan getirir */
export async function fetchChapterText(bookId: string, lang: Lang, idx: number) {
  if (!supabase) return null;
  const { data } = await supabase.from('chapters').select('body').eq('book_id', bookId).eq('lang', lang).eq('idx', idx).maybeSingle();
  return (data?.body as string | undefined) ?? null;
}

/** Kitabın izin verilen bütün bölüm metinleri (indirme için). Sunucu kilitli bölümleri zaten vermez. */
export async function fetchBookTexts(bookId: string, lang: Lang): Promise<Record<number, string> | null> {
  const sb = supabase;
  if (!sb) return null;
  const out: Record<number, string> = {};
  for (let from = 0; ; from += 200) {
    const { data, error } = await sb.from('chapters').select('idx,body').eq('book_id', bookId).eq('lang', lang).order('idx').range(from, from + 199);
    if (error) return null;
    for (const r of data as { idx: number; body: string }[]) out[r.idx] = r.body;
    if (data.length < 200) return out;
  }
}
