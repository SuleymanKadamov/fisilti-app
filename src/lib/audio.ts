// =====================================================================
// SES MOTORU (expo-audio)
// - Bölümün ses dosyasını bulur: önce telefondaki indirilmiş dosya, yoksa sunucudan
//   süreli (1 saat) imzalı bağlantı. Kilitli bölümün bağlantısını sunucu zaten vermez.
// - Arka planda ve kilit ekranında çalmaya devam eder.
// - Hız, ses kısma (uyku zamanlayıcısı), ileri/geri sarma uygulamanın durumundan gelir.
// - Ses dosyası yoksa (henüz üretilmediyse) uygulama tahmini süreyle çalışmaya devam eder.
// =====================================================================
import { type AudioPlayer, type AudioStatus, createAudioPlayer, setAudioModeAsync } from 'expo-audio';
import { useEffect } from 'react';
import { getBook } from '@/data/books';
import { narratorFor, useApp } from '@/store';
import { backendEnabled, supabase } from './supabase';

let player: AudioPlayer | null = null;
let lastCommandAt = 0;
const urlCache = new Map<string, { url: string; expires: number }>();

export const audioKey = (bookId: string, lang: string, narrator: string, idx: number) => `${bookId}:${lang}:${narrator}:${idx}`;

/** Bölüm için çalınacak adres (yoksa null → tahmini mod) */
export async function resolveSource(bookId: string, lang: string, idx: number, narrator: string, remoteOnly = false): Promise<string | null> {
  const local = useApp.getState().downloadFiles[audioKey(bookId, lang, narrator, idx)];
  if (local && !remoteOnly) return local;
  if (__DEV__ && process.env.EXPO_PUBLIC_TEST_AUDIO_URL) return process.env.EXPO_PUBLIC_TEST_AUDIO_URL; // sadece geliştirme testi
  if (!supabase) return null;

  const cacheKey = audioKey(bookId, lang, narrator, idx);
  const hit = urlCache.get(cacheKey);
  if (hit && hit.expires > Date.now()) return hit.url;

  // seçilen anlatıcı yoksa o bölüm için var olan ilk sesi kullan
  const { data: rows } = await supabase
    .from('chapter_audio')
    .select('path, narrator')
    .eq('book_id', bookId)
    .eq('lang', lang)
    .eq('idx', idx);
  const row = rows?.find((r) => r.narrator === narrator) ?? rows?.[0];
  if (!row) return null;
  const { data: signed } = await supabase.storage.from('audio').createSignedUrl(row.path, 3600);
  if (!signed?.signedUrl) return null;
  urlCache.set(cacheKey, { url: signed.signedUrl, expires: Date.now() + 50 * 60 * 1000 });
  return signed.signedUrl;
}

function onStatus(st: AudioStatus) {
  const s = useApp.getState();
  const p = s.player;
  if (!p.audioMode || !player) return;
  if (st.isLoaded && p.seekRequest != null) {
    const target = p.seekRequest;
    s.setAudioStatus({ seekRequest: null });
    player.seekTo(target).catch(() => {});
    return;
  }
  s.setAudioStatus({ position: st.currentTime, duration: st.duration > 0 ? st.duration : p.duration });
  if (st.didJustFinish) {
    s.chapterFinished();
    return;
  }
  // kilit ekranından / kulaklıktan durdurulduysa uygulamadaki düğmeyi de güncelle
  if (st.isLoaded && !st.isBuffering && Date.now() - lastCommandAt > 1500 && st.playing !== p.playing) {
    useApp.setState({ player: { ...useApp.getState().player, playing: st.playing } });
  }
}

function ensurePlayer() {
  if (player) return player;
  player = createAudioPlayer(null, { updateInterval: 250 });
  player.addListener('playbackStatusUpdate', onStatus);
  return player;
}

/** Kök bileşende bir kez çağrılır */
export function useAudioEngine() {
  const bookId = useApp((s) => s.player.bookId);
  const lang = useApp((s) => s.player.lang);
  const chapter = useApp((s) => s.player.chapter);
  const playing = useApp((s) => s.player.playing);
  const audioMode = useApp((s) => s.player.audioMode);
  const seekRequest = useApp((s) => s.player.seekRequest);
  const volume = useApp((s) => s.player.volume);
  const speed = useApp((s) => s.speed);
  const narratorId = useApp((s) => narratorFor(s.player.lang, s.narratorByLang[s.player.lang])?.id ?? '');
  // bu bölüm indirildiyse yerel dosyaya geç
  const localUri = useApp((s) => (s.player.bookId ? s.downloadFiles[audioKey(s.player.bookId, s.player.lang, narratorId, s.player.chapter)] : undefined));

  // arka planda ve sessiz modda da çalsın, başka uygulamanın sesiyle karışmasın
  useEffect(() => {
    setAudioModeAsync({ playsInSilentMode: true, shouldPlayInBackground: true, interruptionMode: 'doNotMix' }).catch(() => {});
  }, []);

  // bölüm / dil / anlatıcı değişince doğru dosyayı yükle
  useEffect(() => {
    if (!bookId) {
      player?.pause();
      return;
    }
    let cancelled = false;
    resolveSource(bookId, lang, chapter, narratorId)
      .catch(() => null)
      .then((url) => {
        if (cancelled) return;
        const s = useApp.getState();
        if (!url) {
          player?.pause();
          // sunucuya bağlıysak bu bölümün sesi gerçekten yok: oynatıcı bunu söyler ve metni gösterir
          s.setAudioStatus(backendEnabled ? { audioMode: false, noAudio: true, playing: false } : { audioMode: false });
          return;
        }
        const pl = ensurePlayer();
        pl.replace({ uri: url });
        pl.setPlaybackRate(s.speed);
        const book = getBook(bookId);
        const ed = book?.editions[lang as keyof typeof book.editions];
        try {
          pl.setActiveForLockScreen(
            true,
            { title: ed?.chapters[chapter]?.title ?? '', artist: book?.author, albumTitle: ed?.title },
            { showSeekForward: true, showSeekBackward: true },
          );
        } catch {
          // bazı platformlarda kilit ekranı desteklenmiyor
        }
        s.setAudioStatus({ audioMode: true, noAudio: false, duration: 0, seekRequest: s.player.position > 0 ? s.player.position : null });
        if (s.player.playing) {
          lastCommandAt = Date.now();
          pl.play();
        }
      });
    return () => {
      cancelled = true;
    };
  }, [bookId, lang, chapter, narratorId, localUri]);

  // oynat / duraklat
  useEffect(() => {
    if (!audioMode || !player) return;
    lastCommandAt = Date.now();
    if (playing) player.play();
    else player.pause();
  }, [playing, audioMode]);

  useEffect(() => {
    player?.setPlaybackRate(speed);
  }, [speed]);

  useEffect(() => {
    if (player) player.volume = Math.max(0, Math.min(1, volume));
  }, [volume]);

  // ileri / geri sarma
  useEffect(() => {
    if (!audioMode || !player || seekRequest == null || !player.isLoaded) return;
    useApp.getState().setAudioStatus({ seekRequest: null });
    player.seekTo(seekRequest).catch(() => {});
  }, [seekRequest, audioMode]);
}

/** Bu kitabın bu dilde 1. bölümü için hangi anlatıcıların sesi var (sunucu yoksa null = hepsini göster) */
export async function narratorsWithAudio(bookId: string, lang: string): Promise<string[] | null> {
  if (!supabase) return null;
  const { data, error } = await supabase.from('chapter_audio').select('narrator').eq('book_id', bookId).eq('lang', lang).eq('idx', 0);
  if (error) return null;
  return [...new Set((data ?? []).map((r) => r.narrator as string))];
}

// Anlatıcı önizlemesi: 1. bölümün ilk ~12 saniyesini çalar (ana oynatıcıyı durdurur)
let preview: AudioPlayer | null = null;
let previewTimer: ReturnType<typeof setTimeout> | null = null;
export function stopPreview() {
  if (previewTimer) clearTimeout(previewTimer);
  previewTimer = null;
  preview?.remove();
  preview = null;
}
export async function playPreview(bookId: string, lang: string, narrator: string, onEnd: () => void, seconds = 12): Promise<boolean> {
  stopPreview();
  const url = await resolveSource(bookId, lang, 0, narrator, true).catch(() => null);
  if (!url) return false;
  useApp.getState().pause();
  preview = createAudioPlayer({ uri: url });
  preview.play();
  previewTimer = setTimeout(() => {
    stopPreview();
    onEnd();
  }, seconds * 1000);
  return true;
}
