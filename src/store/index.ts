// Uygulamanın tüm durumu (state) burada tutulur ve telefona kalıcı olarak kaydedilir.
// Sunucu bağlıysa (Supabase) kullanıcı verisi src/lib/sync.ts ile buluta da yedeklenir.

import AsyncStorage from '@react-native-async-storage/async-storage';
import { create } from 'zustand';
import { AppState } from 'react-native';
import { type PersistStorage, persist, type StorageValue } from 'zustand/middleware';
import { BOOKS, type CategoryId, type Lang, getBook, NARRATORS, pickLang } from '@/data/books';
import type { UiLang } from '@/i18n';
import { backendEnabled } from '@/lib/supabase';
import type { ReaderThemeKey } from '@/theme';

// Telefona kayıt: durum her değiştiğinde (çalarken saniyede 4 kez) tamamını diske yazmak telefonu yavaşlatıyordu.
// Artık son durum bekletilir ve en çok 2 saniyede bir yazılır; uygulama arka plana geçince hemen yazılır.
const pendingSave = new Map<string, StorageValue<unknown>>();
let saveTimer: ReturnType<typeof setTimeout> | null = null;
/** Bekleyen kaydı hemen diske yaz (okuyucu arka plana geçerken kullanır) */
export function flushSave() {
  if (saveTimer) clearTimeout(saveTimer);
  saveTimer = null;
  for (const [k, v] of pendingSave) AsyncStorage.setItem(k, JSON.stringify(v)).catch(() => {});
  pendingSave.clear();
}
AppState.addEventListener('change', (st) => {
  if (st !== 'active') flushSave();
});
const lazyStorage: PersistStorage<unknown> = {
  getItem: async (name) => {
    const v = pendingSave.get(name);
    if (v) return v;
    const raw = await AsyncStorage.getItem(name);
    return raw ? (JSON.parse(raw) as StorageValue<unknown>) : null;
  },
  setItem: (name, value) => {
    pendingSave.set(name, value);
    if (!saveTimer) saveTimer = setTimeout(flushSave, 2000);
  },
  removeItem: async (name) => {
    pendingSave.delete(name);
    await AsyncStorage.removeItem(name);
  },
};

/** Dinlerken ilerleme: okuyucudaki yer (aynı bölümdeyse) ve kutlamalar silinmesin */
function playerProgress(prev: Progress | undefined, lang: Lang, chapter: number, position: number): Progress {
  const same = prev?.lang === lang && prev.chapter === chapter;
  return { lang, chapter, position, updatedAt: Date.now(), frac: same ? prev.frac : 0, ms: prev?.ms, via: 'listen' };
}

export const TRIAL_DAYS = 7; // ücretsiz deneme süresi
export const KIDS_DAILY_LIMIT_MIN = 30; // çocuk profili için günlük süre

export type Account = {
  id: string; // sunucudaki kullanıcı kimliği (demo modunda yerel)
  email: string;
  name: string;
  birthday: string; // YYYY-MM-DD
  username?: string; // takma ad (@kullanici_adi), sunucuda benzersiz
  birthdayEmails?: boolean; // doğum günü e-postası (açık rıza, kapatılabilir; varsayılan açık)
  avatarUri?: string;
  demo: boolean; // true = sunucu bağlı değil
};
export type Profile = { id: string; name: string; kind: 'adult' | 'kid'; color: string; avatarUri?: string };
export type Plan = 'monthly' | 'yearly' | 'family';
/** frac: okuyucuda bölümün neresinde kalındı (0–1) · ms: kutlanan en yüksek dilim (1 = %25, 2 = %50, 3 = %75) */
/** via: en son okuyarak mı dinleyerek mi ilerlendi (ana sayfadaki "devam et" düğmesi buna göre) */
export type Progress = { lang: Lang; chapter: number; position: number; updatedAt: number; frac?: number; ms?: number; via?: 'read' | 'listen' };
/** Bitirilen kitap: okuyarak ve/veya dinleyerek, ilk bitirme tarihi */
export type Finished = { at: number; read?: boolean; listened?: boolean };
export type Collection = { id: string; name: string; color: string };
export type Quote = {
  id: string;
  profileId: string;
  bookId: string;
  lang: Lang;
  chapter: number;
  page: number;
  text: string;
  note: string;
  collectionIds: string[];
  createdAt: number;
};
export type Subscription = {
  plan: Plan | null;
  startedAt: number | null;
  trialEndsAt: number | null;
  periodEndsAt: number | null; // ödenen dönemin (veya denemenin) bittiği an
  willRenew: boolean; // false = iptal edildi, dönem sonunda kapanır
};
export type SleepMode = { kind: 'off' } | { kind: 'minutes'; endsAt: number; total: number } | { kind: 'chapter' };

type Player = {
  bookId: string | null;
  lang: Lang;
  chapter: number;
  position: number;
  playing: boolean;
  volume: number;
  sleep: SleepMode;
  audioMode: boolean; // true = gerçek ses dosyası çalıyor (src/lib/audio.ts)
  noAudio: boolean; // true = bu bölümün ses dosyası henüz yok (sunucuya bağlıyken sahte süre sayılmaz)
  duration: number; // gerçek ses süresi (0 = bilinmiyor → tahmini süre kullanılır)
  seekRequest: number | null; // ses motoruna "şu saniyeye git" isteği
};

export type State = {
  account: Account | null;
  uiLang: UiLang;
  interests: CategoryId[];
  profiles: Profile[];
  activeProfileId: string | null;
  pin: { hash: string; salt: string } | null;
  pinFails: number;
  pinLockedUntil: number;
  subscription: Subscription;
  progress: Record<string, Record<string, Progress>>; // profileId -> bookId -> ilerleme
  activity: Record<string, Record<string, number>>; // profileId -> 'YYYY-MM-DD' -> saniye
  pages: Record<string, Record<string, number>>; // profileId -> 'YYYY-MM-DD' -> okunan sayfa
  stars: Record<string, number>;
  yearGoal: Record<string, number>; // profileId -> bu yıl bitirilecek kitap sayısı (0 = hedef yok)
  finished: Record<string, Record<string, Finished>>; // profileId -> bookId -> bitirme damgası
  downloads: string[]; // "bookId:lang" — bu cihaza özel
  downloadFiles: Record<string, string>; // "bookId:lang:anlatıcı:bölüm" → telefondaki dosya
  quotes: Quote[];
  collections: Collection[];
  reader: { theme: ReaderThemeKey; fontSize: number };
  narratorByLang: Partial<Record<Lang, string>>;
  speed: number;
  dailyGoalMin: number;
  fadeOut: boolean;
  reminders: { daily: boolean; hour: number; minute: number; weekly: boolean }; // bu telefona özel
  player: Player;
  hydrated: boolean;
  catalogRev: number; // kitap listesi sunucudan yenilenince artar (ekranlar yeniden çizilir)

  // eylemler
  completeSignup: (p: { account: Account; interests: CategoryId[]; uiLang: UiLang; collectionNames: [string, string, string] }) => void;
  updateAccount: (p: Partial<Pick<Account, 'name' | 'avatarUri' | 'birthday' | 'username' | 'birthdayEmails'>>) => void;
  setUiLang: (l: UiLang) => void;
  resetAll: () => void;
  addProfile: (name: string, kind: Profile['kind']) => string;
  setActiveProfile: (id: string | null) => void;
  setPinHash: (pin: { hash: string; salt: string } | null) => void;
  pinFailed: (lockMs: number) => void;
  pinOk: () => void;
  subscribe: (plan: Plan, trial?: boolean) => void;
  cancelSubscription: () => void;
  resumeSubscription: () => void;
  play: (bookId: string, opts?: { lang?: Lang; chapter?: number }) => void;
  togglePlay: () => void;
  pause: () => void;
  seek: (deltaSec: number) => void;
  seekTo: (sec: number) => void;
  setChapter: (i: number) => void;
  setSpeed: (s: number) => void;
  setSleep: (mode: 'off' | 'chapter' | number) => void;
  setFadeOut: (v: boolean) => void;
  tick: (dt: number) => void;
  chapterFinished: () => void;
  setAudioStatus: (p: Partial<Pick<Player, 'audioMode' | 'noAudio' | 'playing' | 'position' | 'duration' | 'seekRequest'>>) => void;
  setReadingPosition: (bookId: string, lang: Lang, chapter: number) => void;
  setReadFrac: (bookId: string, frac: number) => void;
  setMilestone: (bookId: string, ms: number) => void;
  addPages: (n: number) => void;
  addCollection: (name: string) => string;
  deleteCollection: (id: string) => void;
  saveQuote: (q: Omit<Quote, 'id' | 'createdAt' | 'profileId'>) => void;
  deleteQuote: (id: string) => void;
  setReader: (p: Partial<State['reader']>) => void;
  setNarrator: (lang: Lang, id: string) => void;
  toggleDownload: (bookId: string, lang: Lang) => void;
  addStar: () => void;
  markFinished: (bookId: string, how: 'read' | 'listen') => void;
  addReadingTime: (sec: number) => void;
  setYearGoal: (n: number) => void;
  unmarkFinished: (bookId: string) => void;
};

const uid = () => Math.random().toString(36).slice(2, 10);
// yerel tarih (UTC değil): gece yarısından sonra "bugün" doğru gün olsun
export const today = (d = new Date()) => `${d.getFullYear()}-${String(d.getMonth() + 1).padStart(2, '0')}-${String(d.getDate()).padStart(2, '0')}`;
const COLL_COLORS = ['#E8857A', '#7FB7A4', '#F0A35E', '#B9A2E8', '#7FB2E8', '#E8C47A'];
export const OWNER_PROFILE = 'owner';

const initial = {
  account: null,
  uiLang: 'tr' as UiLang,
  interests: [] as CategoryId[],
  profiles: [] as Profile[],
  activeProfileId: null,
  pin: null,
  pinFails: 0,
  pinLockedUntil: 0,
  subscription: { plan: null, startedAt: null, trialEndsAt: null, periodEndsAt: null, willRenew: true } as Subscription,
  progress: {},
  activity: {},
  pages: {} as Record<string, Record<string, number>>,
  stars: {},
  finished: {} as Record<string, Record<string, Finished>>,
  yearGoal: {} as Record<string, number>,
  downloads: [],
  downloadFiles: {} as Record<string, string>,
  quotes: [],
  collections: [] as Collection[],
  reader: { theme: 'sepya' as ReaderThemeKey, fontSize: 18 },
  narratorByLang: {},
  speed: 1,
  dailyGoalMin: 20,
  fadeOut: true,
  reminders: { daily: false, hour: 20, minute: 30, weekly: false },
  player: { bookId: null, lang: 'tr' as Lang, chapter: 0, position: 0, playing: false, volume: 1, sleep: { kind: 'off' } as SleepMode, audioMode: false, noAudio: false, duration: 0, seekRequest: null as number | null },
};

export const useApp = create<State>()(
  persist(
    (set, get) => ({
      ...initial,
      hydrated: false,
      catalogRev: 0,

      completeSignup: ({ account, interests, uiLang, collectionNames }) =>
        set({
          account,
          uiLang,
          interests,
          profiles: [{ id: OWNER_PROFILE, name: account.name, kind: 'adult', color: '#6E2A2A', avatarUri: account.avatarUri }],
          activeProfileId: OWNER_PROFILE,
          collections: [
            { id: 'ask', name: collectionNames[0], color: '#E8857A' },
            { id: 'hayat', name: collectionNames[1], color: '#7FB7A4' },
            { id: 'motivasyon', name: collectionNames[2], color: '#F0A35E' },
          ],
        }),

      updateAccount: (p) =>
        set((s) => ({
          account: s.account ? { ...s.account, ...p } : s.account,
          profiles: s.profiles.map((x) => (x.id === OWNER_PROFILE ? { ...x, name: p.name ?? x.name, avatarUri: 'avatarUri' in p ? p.avatarUri : x.avatarUri } : x)),
        })),

      setUiLang: (uiLang) => set({ uiLang }),
      resetAll: () => set({ ...initial, uiLang: get().uiLang }),

      addProfile: (name, kind) => {
        const id = uid();
        const palette = kind === 'kid' ? ['#FFC94A', '#7FD4F0', '#FF8A5B'] : ['#2F4F6F', '#3E5A3A', '#4A3A6A'];
        const color = palette[get().profiles.length % palette.length];
        set((s) => ({ profiles: [...s.profiles, { id, name: name.slice(0, 24), kind, color }] }));
        return id;
      },

      setActiveProfile: (id) => set((s) => ({ activeProfileId: id, player: { ...s.player, playing: false, bookId: null } })),

      setPinHash: (pin) => set({ pin, pinFails: 0, pinLockedUntil: 0 }),
      pinFailed: (lockMs) => set((s) => ({ pinFails: s.pinFails + 1, pinLockedUntil: lockMs ? Date.now() + lockMs : 0 })),
      pinOk: () => set({ pinFails: 0, pinLockedUntil: 0 }),

      subscribe: (plan, trial = true) => {
        // Sadece demo / geliştirme: gerçek satın alma RevenueCat ile yapılır (src/lib/purchases.ts).
        // Sunucu bağlıyken abonelik durumu sunucudaki "entitlements" tablosundan okunur (sync.ts).
        const now = Date.now();
        const cur = get().subscription;
        // plan değişikliğinde deneme baştan başlamaz
        if (isSubscribed(cur)) return set({ subscription: { ...cur, plan, willRenew: true } });
        if (!trial) {
          // denemesiz: ilk dönem hemen ücretli başlar
          const end = new Date(now);
          if (plan === 'yearly') end.setFullYear(end.getFullYear() + 1);
          else end.setMonth(end.getMonth() + 1);
          return set({ subscription: { plan, startedAt: now, trialEndsAt: null, periodEndsAt: end.getTime(), willRenew: true } });
        }
        const trialEndsAt = now + TRIAL_DAYS * 86400000;
        set({ subscription: { plan, startedAt: now, trialEndsAt, periodEndsAt: trialEndsAt, willRenew: true } });
      },
      // İptal: hemen kapanmaz, ödenen dönem (veya deneme) bitene kadar açık kalır. Gerçek mağazada bunu Apple/Google yapar.
      cancelSubscription: () => set((s) => ({ subscription: { ...s.subscription, willRenew: false } })),
      resumeSubscription: () => set((s) => ({ subscription: { ...s.subscription, willRenew: true } })),

      play: (bookId, opts) => {
        const book = getBook(bookId);
        if (!book) return;
        const s = get();
        const pid = s.activeProfileId ?? '_';
        const saved = s.progress[pid]?.[bookId];
        const lang = opts?.lang ?? saved?.lang ?? pickLang(book, s.uiLang);
        const sameBook = s.player.bookId === bookId && s.player.lang === lang;
        const chapter = opts?.chapter ?? (sameBook ? s.player.chapter : saved?.lang === lang ? saved.chapter : 0);
        const position =
          opts?.chapter !== undefined && opts.chapter !== (sameBook ? s.player.chapter : saved?.chapter)
            ? 0
            : sameBook
              ? s.player.position
              : saved?.lang === lang && saved.chapter === chapter
                ? saved.position
                : 0;
        const changed = !sameBook || chapter !== s.player.chapter;
        set({
          player: {
            ...s.player,
            bookId,
            lang,
            chapter,
            position,
            playing: true,
            volume: 1,
            ...(changed ? { audioMode: false, noAudio: false, duration: 0, seekRequest: position > 0 ? position : null } : {}),
          },
        });
      },

      // sesi olmayan bölümde "oynat" bir şey yapmaz (oynatıcı ekranı metni gösterir)
      togglePlay: () => set((s) => (s.player.noAudio ? {} : { player: { ...s.player, playing: !s.player.playing, volume: 1 } })),
      pause: () => set((s) => ({ player: { ...s.player, playing: false } })),
      seek: (d) => get().seekTo(get().player.position + d),
      seekTo: (sec) => {
        const { player } = get();
        const dur = chapterDuration(player);
        const position = Math.min(Math.max(0, sec), dur || Infinity);
        set({ player: { ...player, position, seekRequest: player.audioMode ? position : null } });
      },
      setChapter: (i) => set((s) => ({ player: { ...s.player, chapter: i, position: 0, audioMode: false, noAudio: false, duration: 0, seekRequest: null } })),
      setSpeed: (speed) => set({ speed }),

      setSleep: (mode) => {
        let sleep: SleepMode;
        if (mode === 'off') sleep = { kind: 'off' };
        else if (mode === 'chapter') sleep = { kind: 'chapter' };
        else sleep = { kind: 'minutes', endsAt: Date.now() + mode * 60000, total: mode * 60 };
        set((s) => ({ player: { ...s.player, sleep, volume: 1 } }));
      },
      setFadeOut: (fadeOut) => set({ fadeOut }),

      // Her çeyrek saniyede bir çağrılır: uyku zamanlayıcısı, sesin kısılması, günlük süre, ilerleme kaydı.
      // Gerçek ses çalıyorsa konum ses motorundan gelir; yoksa (ses dosyası henüz üretilmediyse) konum burada sayılır.
      tick: (dt) => {
        const s = get();
        const p = s.player;
        if (!p.playing || !p.bookId) return;
        const book = getBook(p.bookId);
        const cur = book?.editions[p.lang]?.chapters[p.chapter];
        if (!book || !cur) return;

        const pid = s.activeProfileId ?? '_';
        const prof = s.profiles.find((x) => x.id === pid);
        const day = today();
        const todaySec = (s.activity[pid]?.[day] ?? 0) + dt;

        // gerçek ses çalıyorsa konum ses motorundan gelir. Sunucuya bağlıyken ses henüz yüklenmediyse konum ilerlemez;
        // sahte (tahmini) süre sadece sunucusuz demo modunda sayılır.
        let position = p.audioMode || p.noAudio || backendEnabled ? p.position : p.position + dt * s.speed;
        let playing = true;
        let volume = 1;
        let sleep = p.sleep;

        if (sleep.kind === 'minutes') {
          const remain = (sleep.endsAt - Date.now()) / 1000;
          if (remain <= 0) {
            playing = false;
            sleep = { kind: 'off' };
          } else if (s.fadeOut && remain < 60) {
            volume = remain / 60; // son dakikada ses yavaşça kısılır
          }
        }
        if (prof?.kind === 'kid' && todaySec >= KIDS_DAILY_LIMIT_MIN * 60) playing = false;

        const dur = chapterDuration(p);
        if (!p.audioMode && position >= dur) position = dur;

        set({
          player: { ...p, position, playing, volume, sleep },
          activity: { ...s.activity, [pid]: { ...(s.activity[pid] ?? {}), [day]: todaySec } },
          progress: {
            ...s.progress,
            [pid]: { ...(s.progress[pid] ?? {}), [p.bookId]: playerProgress(s.progress[pid]?.[p.bookId], p.lang, p.chapter, position) },
          },
        });
        if (!p.audioMode && !backendEnabled && position >= dur && playing) get().chapterFinished();
      },

      // Bölüm bitti: uyku "bölüm sonu"ndaysa dur, değilse (kilidi açıksa) sonraki bölüme geç
      chapterFinished: () => {
        const s = get();
        const p = s.player;
        const book = p.bookId ? getBook(p.bookId) : undefined;
        const chapters = book?.editions[p.lang]?.chapters ?? [];
        const prof = s.profiles.find((x) => x.id === s.activeProfileId);
        if (prof?.kind === 'kid') get().addStar();
        const next = p.chapter + 1;
        if (p.bookId && next >= chapters.length) get().markFinished(p.bookId, 'listen'); // son bölüm de bitti
        if (p.sleep.kind !== 'chapter' && next < chapters.length && chapterUnlocked(s.subscription, next)) {
          set({ player: { ...p, chapter: next, position: 0, audioMode: false, noAudio: false, duration: 0, seekRequest: null, playing: true } });
        } else {
          set({ player: { ...p, playing: false, position: chapterDuration(p), sleep: p.sleep.kind === 'chapter' ? { kind: 'off' } : p.sleep } });
        }
      },

      setAudioStatus: (st) => set((s) => ({ player: { ...s.player, ...st } })),

      setReadingPosition: (bookId, lang, chapter) => {
        const s = get();
        const pid = s.activeProfileId ?? '_';
        const prev = s.progress[pid]?.[bookId];
        set({
          progress: {
            ...s.progress,
            [pid]: {
              ...(s.progress[pid] ?? {}),
              [bookId]: { ...prev, lang, chapter, position: prev?.lang === lang && prev.chapter === chapter ? prev.position : 0, frac: prev?.lang === lang && prev.chapter === chapter ? prev.frac : 0, via: 'read', updatedAt: Date.now() },
            },
          },
        });
      },
      // okuyucunun bölüm içindeki yeri (kaydırma oranı): kitap tam kaldığı yerden açılsın
      setReadFrac: (bookId, frac) => {
        const s = get();
        const pid = s.activeProfileId ?? '_';
        const prev = s.progress[pid]?.[bookId];
        if (!prev) return;
        const f = Math.max(0, Math.min(1, Math.round(frac * 1000) / 1000));
        if (prev.frac === f) return;
        set({ progress: { ...s.progress, [pid]: { ...(s.progress[pid] ?? {}), [bookId]: { ...prev, frac: f, via: 'read', updatedAt: Date.now() } } } });
      },
      setMilestone: (bookId, ms) => {
        const s = get();
        const pid = s.activeProfileId ?? '_';
        const prev = s.progress[pid]?.[bookId];
        if (!prev || (prev.ms ?? 0) >= ms) return;
        set({ progress: { ...s.progress, [pid]: { ...(s.progress[pid] ?? {}), [bookId]: { ...prev, ms } } } });
      },
      addPages: (n) => {
        if (n <= 0) return;
        const pid = get().activeProfileId ?? '_';
        const day = today();
        set((s) => ({ pages: { ...s.pages, [pid]: { ...(s.pages[pid] ?? {}), [day]: (s.pages[pid]?.[day] ?? 0) + n } } }));
      },

      addCollection: (name) => {
        const id = uid();
        set((s) => ({ collections: [...s.collections, { id, name: name.slice(0, 30), color: COLL_COLORS[s.collections.length % COLL_COLORS.length] }] }));
        return id;
      },
      // koleksiyonu siler; alıntılar silinmez, yalnızca bu koleksiyondan çıkar
      deleteCollection: (id) =>
        set((s) => ({
          collections: s.collections.filter((c) => c.id !== id),
          quotes: s.quotes.map((q) => (q.collectionIds.includes(id) ? { ...q, collectionIds: q.collectionIds.filter((x) => x !== id) } : q)),
        })),
      saveQuote: (q) =>
        set((s) => ({
          quotes: [{ ...q, text: q.text.slice(0, 1000), note: q.note.slice(0, 1000), id: uid(), createdAt: Date.now(), profileId: s.activeProfileId ?? '_' }, ...s.quotes],
        })),
      deleteQuote: (id) => set((s) => ({ quotes: s.quotes.filter((q) => q.id !== id) })),
      setReader: (r) => set((s) => ({ reader: { ...s.reader, ...r } })),
      setNarrator: (lang, id) => set((s) => ({ narratorByLang: { ...s.narratorByLang, [lang]: id } })),
      toggleDownload: (bookId, lang) => {
        const key = `${bookId}:${lang}`;
        set((s) => ({ downloads: s.downloads.includes(key) ? s.downloads.filter((k) => k !== key) : [...s.downloads, key] }));
      },
      addStar: () => {
        const pid = get().activeProfileId ?? '_';
        set((s) => ({ stars: { ...s.stars, [pid]: (s.stars[pid] ?? 0) + 1 } }));
      },
      // okuyucuda geçen süre de günlük hedefe ve seriye sayılır
      addReadingTime: (sec) => {
        const pid = get().activeProfileId ?? '_';
        const day = today();
        set((s) => ({ activity: { ...s.activity, [pid]: { ...(s.activity[pid] ?? {}), [day]: (s.activity[pid]?.[day] ?? 0) + sec } } }));
      },
      setYearGoal: (n) => {
        const pid = get().activeProfileId ?? '_';
        set((s) => ({ yearGoal: { ...s.yearGoal, [pid]: Math.max(0, Math.min(365, Math.round(n))) } }));
      },
      markFinished: (bookId, how) => {
        const pid = get().activeProfileId ?? '_';
        set((s) => {
          const prev = s.finished[pid]?.[bookId];
          const key = how === 'read' ? 'read' : 'listened';
          if (prev?.[key]) return {};
          return { finished: { ...s.finished, [pid]: { ...(s.finished[pid] ?? {}), [bookId]: { ...prev, at: prev?.at ?? Date.now(), [key]: true } } } };
        });
      },
      unmarkFinished: (bookId) => {
        const pid = get().activeProfileId ?? '_';
        set((s) => {
          const mine = { ...(s.finished[pid] ?? {}) };
          delete mine[bookId];
          return { finished: { ...s.finished, [pid]: mine } };
        });
      },
    }),
    {
      name: 'kitap-app-v2',
      version: 3,
      migrate: (old) => {
        const o = old as Record<string, unknown> & { player?: Record<string, unknown>; subscription?: Partial<Subscription> };
        const sub = { ...initial.subscription, ...(o.subscription ?? {}) };
        if (sub.plan && !sub.periodEndsAt) sub.periodEndsAt = sub.trialEndsAt;
        return { ...o, subscription: sub, downloadFiles: o.downloadFiles ?? {}, player: { ...initial.player, ...(o.player ?? {}) } } as unknown as State;
      },
      storage: lazyStorage as PersistStorage<State>,
      partialize: (s) => {
        const { player, hydrated, catalogRev, ...rest } = s;
        return { ...rest, player: { ...player, playing: false, sleep: { kind: 'off' }, audioMode: false, noAudio: false, seekRequest: null } } as unknown as State;
      },
      onRehydrateStorage: () => () => useApp.setState({ hydrated: true }),
    },
  ),
);

// ---------- yardımcı seçiciler ----------

/** Çalan bölümün süresi: gerçek ses süresi biliniyorsa o, değilse metinden tahmin */
export function chapterDuration(p: Pick<Player, 'bookId' | 'lang' | 'chapter' | 'duration'>) {
  if (p.duration > 0) return p.duration;
  const book = p.bookId ? getBook(p.bookId) : undefined;
  return book?.editions[p.lang]?.chapters[p.chapter]?.durationSec ?? 0;
}

/** İptal edilmiş abonelik, dönem sonuna kadar açık kalır */
export const isSubscribed = (sub: Subscription, now = Date.now()) => !!sub.plan && (sub.willRenew || !sub.periodEndsAt || now < sub.periodEndsAt);
export const inTrial = (sub: Subscription, now = Date.now()) => !!sub.plan && !!sub.trialEndsAt && now < sub.trialEndsAt;

/** Bir sonraki yenileme / bitiş tarihi (demo modunda dönemler kendiliğinden ilerler) */
export function nextBillingAt(sub: Subscription, now = Date.now()): number | null {
  if (!sub.periodEndsAt) return null;
  let t = sub.periodEndsAt;
  if (!sub.willRenew) return t;
  const d = new Date(t);
  let guard = 0;
  while (d.getTime() <= now && guard++ < 1200) {
    if (sub.plan === 'yearly') d.setFullYear(d.getFullYear() + 1);
    else d.setMonth(d.getMonth() + 1);
  }
  t = d.getTime();
  return t;
}
export const chapterUnlocked = (sub: State['subscription'], index: number) => isSubscribed(sub) || index === 0;

export function useActiveProfile() {
  return useApp((s) => s.profiles.find((p) => p.id === s.activeProfileId) ?? null);
}

export function narratorFor(lang: Lang, chosen?: string) {
  const list = NARRATORS.filter((n) => n.lang === lang);
  return list.find((n) => n.id === chosen) ?? list[0];
}

/** Arka arkaya kaç gün okunmuş/dinlenmiş (en az 1 dk) */
export function streakDays(days: Record<string, number> | undefined) {
  if (!days) return 0;
  let n = 0;
  const d = new Date();
  if ((days[today(d)] ?? 0) < 60) d.setDate(d.getDate() - 1);
  while ((days[today(d)] ?? 0) >= 60) {
    n++;
    d.setDate(d.getDate() - 1);
  }
  return n;
}

export function weekSeconds(days: Record<string, number> | undefined) {
  if (!days) return 0;
  let total = 0;
  const d = new Date();
  for (let i = 0; i < 7; i++) {
    total += days[today(d)] ?? 0;
    d.setDate(d.getDate() - 1);
  }
  return total;
}

/** Doğum gününden yaş */
export function ageFrom(birthday: string, now = new Date()) {
  const [y, m, d] = birthday.split('-').map(Number);
  let age = now.getFullYear() - y;
  if (now.getMonth() + 1 < m || (now.getMonth() + 1 === m && now.getDate() < d)) age--;
  return age;
}

/** Sunucuya yedeklenen kısım (cihaza özel olanlar hariç) */
export const SYNC_KEYS = ['interests', 'profiles', 'progress', 'activity', 'pages', 'stars', 'finished', 'yearGoal', 'quotes', 'collections', 'reader', 'narratorByLang', 'speed', 'dailyGoalMin', 'fadeOut', 'uiLang', 'pin'] as const;

export const allBookIds = () => BOOKS.map((b) => b.id);
