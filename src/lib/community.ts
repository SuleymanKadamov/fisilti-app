// Topluluk: çok okunanlar, kitap puanları, yorumlar, şikâyet ve engelleme.
// Sunucu tarafı: supabase/migrations/20261108000000_community.sql
// Sunucu bağlı değilse (demo) ya da tablo henüz kurulmadıysa her şey sessizce boş döner.
import AsyncStorage from '@react-native-async-storage/async-storage';
import { create } from 'zustand';
import { adultBooks, type Book } from '@/data/books';
import { supabase } from './supabase';

export type Rating = { avg: number; n: number };
export type Review = { id: string; rating: number; body: string | null; lang: string | null; createdAt: string; name: string; mine: boolean };
export type ReportReason = 'spam' | 'offensive' | 'spoiler' | 'other';

type State = { popular: Record<string, number>; ratings: Record<string, Rating>; ready: boolean };
export const useCommunity = create<State>(() => ({ popular: {}, ratings: {}, ready: false }));

const CACHE = 'community-v1';

/** Uygulama açılınca ve giriş yapılınca çağrılır (önce telefondaki kopya, sonra sunucu) */
export async function loadCommunity() {
  try {
    const c = await AsyncStorage.getItem(CACHE);
    if (c) useCommunity.setState({ ...(JSON.parse(c) as Omit<State, 'ready'>), ready: true });
  } catch {}
  const sb = supabase;
  if (!sb) return;
  const { data: s } = await sb.auth.getSession();
  if (!s.session) return;
  const [pop, rat] = await Promise.all([sb.rpc('popular_books', { p_limit: 30 }), sb.rpc('book_ratings')]);
  const next: Omit<State, 'ready'> = { popular: useCommunity.getState().popular, ratings: useCommunity.getState().ratings };
  if (!pop.error && Array.isArray(pop.data)) next.popular = Object.fromEntries((pop.data as { book_id: string; readers: number }[]).map((r) => [r.book_id, r.readers]));
  if (!rat.error && Array.isArray(rat.data)) next.ratings = Object.fromEntries((rat.data as { book_id: string; avg: number; n: number }[]).map((r) => [r.book_id, { avg: Number(r.avg), n: r.n }]));
  useCommunity.setState({ ...next, ready: true });
  AsyncStorage.setItem(CACHE, JSON.stringify(next)).catch(() => {});
}

let watching = false;
export function watchCommunity() {
  if (watching || !supabase) return;
  watching = true;
  supabase.auth.onAuthStateChange((event) => {
    if (event === 'SIGNED_IN') setTimeout(() => loadCommunity().catch(() => {}), 0);
  });
}

// Uygulama yeniyken okunma sayısı az olacağı için raf, bu başlangıç seçkisiyle desteklenir.
// Gerçek okuyucu sayısı arttıkça sıralamayı tamamen kullanıcılar belirler.
const SEED = [
  'kurk-mantolu-madonna', 'otkan-kunlar', 'sherlock-holmes', 'kuyucakli-yusuf', 'icimizdeki-seytan', 'pride-prejudice',
  'dorian-gray', 'kecha-va-kunduz', 'gatsby', 'frankenstein', 'christmas-carol', 'mehrobdan-chayon', 'dracula', 'metamorphosis',
  'semaver', 'don-quijote', 'jane-eyre', 'kagni',
];

/** Çok okunanlar: gerçek okuyucu sayısı + (veri azken) başlangıç seçkisi */
export function popularBooks(popular: Record<string, number>, list: Book[] = adultBooks, limit = 10) {
  const score = (b: Book) => {
    const readers = popular[b.id] ?? 0;
    const seed = SEED.indexOf(b.id);
    return readers * 10 + (seed >= 0 ? (SEED.length - seed) * 0.5 : 0);
  };
  return list
    .map((b) => ({ b, s: score(b) }))
    .filter((x) => x.s > 0)
    .sort((x, y) => y.s - x.s)
    .slice(0, limit)
    .map((x) => x.b);
}

// ---------------------------------------------------------------------------- yorumlar

const toReview = (r: Record<string, unknown>): Review => ({
  id: String(r.id),
  rating: Number(r.rating),
  body: (r.body as string | null) ?? null,
  lang: (r.lang as string | null) ?? null,
  createdAt: String(r.created_at),
  name: String(r.name ?? '—'),
  mine: !!r.mine,
});

/** Kitabın yazılı yorumları, en yeni önce. before: daha eskileri getirmek için son yorumun tarihi */
export async function fetchReviews(bookId: string, before?: string): Promise<Review[] | null> {
  if (!supabase) return null;
  const { data, error } = await supabase.rpc('book_reviews', { p_book: bookId, p_before: before ?? null, p_limit: 20 });
  if (error || !Array.isArray(data)) return null;
  return (data as Record<string, unknown>[]).map(toReview);
}

/** Benim bu kitaba verdiğim puan/yorum */
export async function fetchMyReview(bookId: string): Promise<{ rating: number; body: string | null } | null> {
  if (!supabase) return null;
  const { data: s } = await supabase.auth.getSession();
  const uid = s.session?.user.id;
  if (!uid) return null;
  const { data } = await supabase.from('reviews').select('rating, body').eq('book_id', bookId).eq('user_id', uid).maybeSingle();
  return (data as { rating: number; body: string | null } | null) ?? null;
}

export async function saveReview(bookId: string, rating: number, body: string, lang: string): Promise<boolean> {
  if (!supabase) return false;
  const { data: s } = await supabase.auth.getSession();
  const uid = s.session?.user.id;
  if (!uid) return false;
  const clean = body.trim().slice(0, 1000);
  const { error } = await supabase
    .from('reviews')
    .upsert({ book_id: bookId, user_id: uid, rating: Math.max(1, Math.min(5, Math.round(rating))), body: clean || null, lang }, { onConflict: 'book_id,user_id' });
  if (!error) loadCommunity().catch(() => {});
  return !error;
}

export async function deleteReview(bookId: string): Promise<boolean> {
  if (!supabase) return false;
  const { data: s } = await supabase.auth.getSession();
  const uid = s.session?.user.id;
  if (!uid) return false;
  const { error } = await supabase.from('reviews').delete().eq('book_id', bookId).eq('user_id', uid);
  if (!error) loadCommunity().catch(() => {});
  return !error;
}

export async function reportReview(reviewId: string, reason: ReportReason): Promise<boolean> {
  if (!supabase) return false;
  const { error } = await supabase.from('review_reports').insert({ review_id: reviewId, reason });
  // aynı yorumu ikinci kez şikâyet etmek "zaten var" hatası verir: kullanıcı için ikisi de başarılı
  return !error || error.code === '23505';
}

export async function blockReviewAuthor(reviewId: string): Promise<boolean> {
  if (!supabase) return false;
  const { error } = await supabase.rpc('block_review_author', { p_review: reviewId });
  return !error;
}

/** Engellenen herkesin engelini kaldırır (Ayarlar) */
export async function unblockAll(): Promise<boolean> {
  if (!supabase) return false;
  const { data: s } = await supabase.auth.getSession();
  const uid = s.session?.user.id;
  if (!uid) return false;
  const { error } = await supabase.from('user_blocks').delete().eq('blocker_id', uid);
  return !error;
}
