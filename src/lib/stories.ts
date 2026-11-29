// Hikâyeler (story): ana sayfanın üstündeki halkalar.
// Her halka bir kitap. Admin panelinden yüklenen videolar varsa önce onlar oynar, ardından kitabın kendi
// animasyonlu sahneleri (kanca, "içinde neler dönüyor", Dinle/Oku) gelir. İzlenenler gri halkaya döner.
import AsyncStorage from '@react-native-async-storage/async-storage';
import { create } from 'zustand';
import { createJSONStorage, persist } from 'zustand/middleware';
import { adultBooks, type Book } from '@/data/books';
import { COVER_ART } from '@/data/coverArt';
import { dayHash, dayKey, hasOwnHook } from '@/data/storyHooks';
import type { UiLang } from '@/i18n';
import { supabase } from './supabase';

export type VideoStory = { id: string; bookId: string; url: string; caption: string | null; lang: string | null; createdAt: number };

// Video oynatıcı yalnızca yeni sürümde (yeni build) var. Eski sürümde yüklenemezse videolar atlanır, uygulama çökmez.
type ExpoVideo = typeof import('expo-video');
let videoModule: ExpoVideo | null = null;
try {
  // eslint-disable-next-line @typescript-eslint/no-require-imports
  videoModule = require('expo-video') as ExpoVideo;
} catch {
  videoModule = null;
}
export const getVideoModule = () => videoModule;
export const canPlayVideo = () => !!videoModule;

export type Narration = Record<string, { d: number; s: number }>; // "kitap/dil-sahne" → süre (sn), metin imzası

type StoriesState = {
  videos: VideoStory[];
  narration: Narration;
  muted: boolean; // hikâyelerde ses kapalı mı
  nudgeOff: string; // "Unutmadın mı?" kartı bu gün kapatıldı (YYYY-MM-DD)
  goalDay: string; // günlük hedef kutlaması en son bu gün yapıldı
  greetDay: string; // Bilge en son bu gün selam verdi
  crewMet: boolean; // ekiple tanışma sahnesi gösterildi
  setCrewMet: () => void;
  setGreetDay: (d: string) => void;
  badgeSeen: Record<string, string>; // profil → görülmüş rozetler (virgülle)
  setGoalDay: (d: string) => void;
  setBadgeSeen: (pid: string, ids: string) => void;
  setMuted: (m: boolean) => void;
  hideNudge: (day: string) => void;
  seen: Record<string, number>; // kitap id → en son izlenme zamanı
  loadedAt: number;
  load: (force?: boolean) => Promise<void>;
  markSeen: (bookId: string) => void;
};

export const useStories = create<StoriesState>()(
  persist(
    (set, get) => ({
      videos: [],
      narration: {},
      muted: false,
      nudgeOff: '',
      goalDay: '',
      greetDay: '',
      crewMet: false,
      setCrewMet: () => set({ crewMet: true }),
      setGreetDay: (greetDay) => set({ greetDay }),
      badgeSeen: {},
      setGoalDay: (goalDay) => set({ goalDay }),
      setBadgeSeen: (pid, ids) => set((s) => ({ badgeSeen: { ...s.badgeSeen, [pid]: ids } })),
      setMuted: (muted) => set({ muted }),
      hideNudge: (nudgeOff) => set({ nudgeOff }),
      seen: {},
      loadedAt: 0,
      load: async (force) => {
        const sb = supabase;
        if (!sb) return;
        if (!force && Date.now() - get().loadedAt < 10 * 60 * 1000) return; // 10 dakikada bir yeter
        // seslendirme listesi (bilgisayardaki betik yükler); yoksa hikâyeler sessiz okunur
        fetch(sb.storage.from('stories').getPublicUrl('narration/index.json').data.publicUrl)
          .then((r) => (r.ok ? r.json() : null))
          .then((j) => {
            if (j && typeof j === 'object') set({ narration: j as Narration });
          })
          .catch(() => {});
        const { data, error } = await sb
          .from('stories')
          .select('id,book_id,video_path,caption,lang,created_at')
          .eq('published', true)
          .order('sort', { ascending: true })
          .order('created_at', { ascending: false })
          .limit(60);
        if (error || !Array.isArray(data)) return; // tablo henüz yoksa sessizce geç
        const videos = (data as { id: string; book_id: string; video_path: string; caption: string | null; lang: string | null; created_at: string }[]).map((r) => ({
          id: r.id,
          bookId: r.book_id,
          url: sb.storage.from('stories').getPublicUrl(r.video_path).data.publicUrl,
          caption: r.caption,
          lang: r.lang,
          createdAt: Date.parse(r.created_at) || 0,
        }));
        set({ videos, loadedAt: Date.now() });
      },
      markSeen: (bookId) => set((s) => ({ seen: { ...s.seen, [bookId]: Date.now() } })),
    }),
    {
      name: 'stories-v1',
      storage: createJSONStorage(() => AsyncStorage),
      partialize: (s) => ({ seen: s.seen, videos: s.videos, narration: s.narration, muted: s.muted, nudgeOff: s.nudgeOff, goalDay: s.goalDay, greetDay: s.greetDay, crewMet: s.crewMet, badgeSeen: s.badgeSeen }),
    },
  ),
);

/** Bu kitabın, kullanıcının diline uygun videoları */
export function videosFor(videos: VideoStory[], bookId: string, uiLang: UiLang) {
  if (!canPlayVideo()) return [];
  return videos.filter((v) => v.bookId === bookId && (!v.lang || v.lang === uiLang));
}

export const hasArt = (b: Book) => !!COVER_ART[b.id] || !!b.coverUrl;

/**
 * Halkalarda gösterilecek kitaplar — HER GÜN DEĞİŞİR.
 * Sıra: videolu kitaplar → ilgi alanına uyanlardan günün seçtikleri → kalanlardan günün seçtikleri.
 * Günün seçimi tarihe göre karıştırılır: aynı gün herkes kendi listesini tutarlı görür, ertesi gün liste yenilenir.
 * İzlenenler (bugün) sona gider.
 */
export function storyBooks(videos: VideoStory[], seen: Record<string, number>, uiLang: UiLang, interests: string[], max = 15, day = dayKey()): Book[] {
  const picked: Book[] = [];
  const add = (b?: Book) => {
    if (b && !b.kids && !picked.some((x) => x.id === b.id) && picked.length < max) picked.push(b);
  };
  const vids = canPlayVideo() ? videos.filter((v) => !v.lang || v.lang === uiLang) : [];
  for (const v of vids) add(adultBooks.find((b) => b.id === v.bookId));
  const byDay = (list: Book[]) => [...list].sort((a, b) => dayHash(a.id, day) - dayHash(b.id, day));
  const pool = adultBooks.filter(hasArt);
  const mine = pool.filter((b) => !!b.editions[uiLang]);
  // ilgi alanından en fazla 6 kitap, kendi kancası olanlar biraz daha şanslı
  const liked = byDay(mine.filter((b) => b.categories.some((c) => interests.includes(c))));
  for (const b of liked.slice(0, 6)) add(b);
  const special = byDay(mine.filter((b) => hasOwnHook(b.id)));
  for (const b of special.slice(0, 4)) add(b);
  for (const b of byDay(mine)) add(b);
  for (const b of byDay(pool)) add(b);
  const isSeen = (id: string) => isStorySeen(videos, seen, id);
  return [...picked.filter((b) => !isSeen(b.id)), ...picked.filter((b) => isSeen(b.id))];
}

const startOfToday = () => {
  const d = new Date();
  d.setHours(0, 0, 0, 0);
  return d.getTime();
};

/** Bugün izlendi mi (gece yarısı halkalar yeniden renklenir; yeni video gelirse de) */
export function isStorySeen(videos: VideoStory[], seen: Record<string, number>, id: string) {
  const newest = Math.max(0, ...videos.filter((v) => v.bookId === id).map((v) => v.createdAt));
  return !!seen[id] && seen[id] > newest && seen[id] >= startOfToday();
}

/** Hikâye sahnesinin seslendirme adresi ve süresi (yoksa null) */
/** id: "inside" için kitap id; "hook" için günün kancasının ses kimliği (hookOfDay().voice) */
export function narrationFor(narration: Narration, bookId: string, lang: string, kind: 'hook' | 'inside') {
  const sb = supabase;
  const n = narration[`${bookId}/${lang}-${kind}`];
  if (!sb || !n) return null;
  return { url: `${sb.storage.from('stories').getPublicUrl(`narration/${bookId}/${lang}-${kind}.mp3`).data.publicUrl}?v=${n.s}`, sec: n.d };
}
