// Hikâyelerin sesi: türüne uygun arka plan müziği (assets/sounds, bu projede üretildi — telif yok),
// sahnenin seslendirmesi (varsa) ve kısa efektler. Seslendirme konuşurken müzik kısılır.
import { type AudioPlayer, createAudioPlayer } from 'expo-audio';
import { useEffect, useRef, useState } from 'react';
import type { Book } from '@/data/books';

const MUSIC = {
  warm: require('../../assets/sounds/story-warm.mp3'),
  mystery: require('../../assets/sounds/story-mystery.mp3'),
  epic: require('../../assets/sounds/story-epic.mp3'),
  dreamy: require('../../assets/sounds/story-dreamy.mp3'),
  space: require('../../assets/sounds/story-space.mp3'),
};
const WHOOSH = require('../../assets/sounds/story-whoosh.mp3');
const POP = require('../../assets/sounds/story-pop.mp3');

export type Mood = keyof typeof MUSIC;

export function moodFor(book?: Book): Mood {
  if (!book) return 'dreamy';
  const c = book.categories;
  if (c.includes('polisiye')) return 'mystery';
  if (c.includes('fantastik') || c.includes('tarih')) return 'epic';
  if (c.includes('bilimkurgu') || c.includes('felsefe')) return 'space';
  if (c.includes('siir') || c.includes('oyku')) return 'dreamy';
  return 'warm';
}

const MUSIC_VOL = 0.32;
const MUSIC_DUCK = 0.12; // seslendirme varken
const VOICE_VOL = 1;

// oynatıcı ayarları bileşen dışından değiştirilir (React derleyicisi hook değerlerinin içeride değiştirilmesine izin vermiyor)
function setVol(x: AudioPlayer | null, v: number) {
  if (x) x.volume = v;
}
function setLoop(x: AudioPlayer | null, v: boolean) {
  if (x) x.loop = v;
}

/** Tanı ekranı için: seslendirme oynatıcısının son durumu (ses butonuna uzun basınca görünür) */
export const voiceDebug = { url: '', created: false, startCalls: 0, played: false, playErr: '', loaded: false, playing: false, buffering: false, state: '', t: 0, dur: 0, updates: 0, blocked: '' };

/** Tanı: seslendirmeyi her şeyden bağımsız, doğrudan çalar (Android sorununu ayırmak için) */
let directPlayer: AudioPlayer | null = null;
export function playVoiceDirect(url: string) {
  try {
    directPlayer?.remove();
  } catch {
    /* yok say */
  }
  directPlayer = make({ uri: url });
  try {
    directPlayer?.play();
    return directPlayer ? 'ok' : 'oynatıcı açılamadı';
  } catch (e) {
    return String((e as Error)?.message ?? e);
  }
}

function make(src: Parameters<typeof createAudioPlayer>[0]) {
  try {
    return createAudioPlayer(src, { updateInterval: 300 });
  } catch {
    return null;
  }
}

/**
 * mood: müziğin türü · voiceUrl: bu sahnenin seslendirmesi · slideKey: sahne değişince seslendirme baştan
 * active: false → hepsi sussun (video sahnesi) · paused: basılı tutunca · muted: kullanıcı sesi kapattı
 */
export function useStoryAudio({ mood, voiceUrl, slideKey, groupKey, active, paused, muted, popKey }: { mood: Mood; voiceUrl: string | null; slideKey: string; groupKey: string; active: boolean; paused: boolean; muted: boolean; popKey: string | null }) {
  const [p] = useState(() => ({ music: make(null), whoosh: make(WHOOSH), pop: make(POP) }));
  const talking = useRef(false);
  const moodRef = useRef<Mood | null>(null);
  const voice = useRef<{ player: AudioPlayer; started: boolean; done: boolean; tried: boolean; start: () => void } | null>(null);
  const hold = useRef({ active, paused, muted });
  useEffect(() => {
    hold.current = { active, paused, muted };
  });

  // kapanınca hepsini kaldır
  useEffect(
    () => () => {
      for (const x of Object.values(p)) {
        try {
          x?.pause();
          x?.remove();
        } catch {
          /* zaten kapanmış */
        }
      }
    },
    [p],
  );

  const play = (x: AudioPlayer | null) => {
    try {
      x?.play();
    } catch {
      /* web: kullanıcı dokunmadan çalmaz */
    }
  };
  const stop = (x: AudioPlayer | null) => {
    try {
      x?.pause();
    } catch {
      /* yok say */
    }
  };

  // müzik: tür değişince parça değişir, döngüde çalar
  useEffect(() => {
    const m = p.music;
    if (!m) return;
    if (moodRef.current !== mood) {
      moodRef.current = mood;
      try {
        m.replace(MUSIC[mood]);
        setLoop(m, true);
        setVol(m, talking.current ? MUSIC_DUCK : MUSIC_VOL);
      } catch {
        return;
      }
    }
    if (active && !paused && !muted) play(m);
    else stop(m);
  }, [p, mood, active, paused, muted]);

  // seslendirme: her sahne için yeni bir oynatıcı. Kaynak değiştirmek yerine yenisini açmak
  // Android'de daha güvenli; ses yüklenince (ya da en geç 0,6 sn sonra) çalmaya başlar.
  useEffect(() => {
    Object.assign(voiceDebug, { url: voiceUrl ?? '', created: false, startCalls: 0, played: false, playErr: '', loaded: false, playing: false, buffering: false, state: '', t: 0, dur: 0, updates: 0, blocked: '' });
    if (!voiceUrl) return;
    const player = make({ uri: voiceUrl });
    if (!player) return;
    voiceDebug.created = true;
    setLoop(player, false);
    setVol(player, VOICE_VOL);
    const v = { player, started: false, done: false, tried: false, start: () => {} };
    voice.current = v;
    const start = () => {
      const h = hold.current;
      v.tried = true;
      voiceDebug.startCalls += 1;
      if (v.started || v.done || !h.active || h.paused || h.muted) {
        voiceDebug.blocked = v.started ? '' : `active=${h.active} paused=${h.paused} muted=${h.muted} done=${v.done}`;
        return;
      }
      v.started = true;
      voiceDebug.blocked = '';
      try {
        player.play();
        voiceDebug.played = true;
      } catch (e) {
        voiceDebug.playErr = String((e as Error)?.message ?? e);
      }
    };
    const sub = player.addListener('playbackStatusUpdate', (st) => {
      if (voice.current === v) Object.assign(voiceDebug, { loaded: st.isLoaded, playing: st.playing, buffering: st.isBuffering, state: `${st.playbackState ?? ''}/${st.timeControlStatus ?? ''}/${st.reasonForWaitingToPlay ?? ''}`, t: st.currentTime, dur: st.duration, updates: voiceDebug.updates + 1 });
      if (st.didJustFinish) v.done = true;
      if (st.isLoaded && !v.started) start();
      const now = st.playing && !st.didJustFinish;
      if (now !== talking.current) {
        talking.current = now;
        setVol(p.music, now ? MUSIC_DUCK : MUSIC_VOL);
      }
    });
    v.start = start;
    // sahne açılış hareketi bitsin diye biraz sonra
    const id = setTimeout(start, 600);
    return () => {
      clearTimeout(id);
      sub.remove();
      try {
        player.pause();
        player.remove();
      } catch {
        /* yok say */
      }
      if (voice.current === v) voice.current = null;
      talking.current = false;
      setVol(p.music, MUSIC_VOL);
    };
  }, [p, voiceUrl, slideKey]);

  // durdur / sesi kapat → seslendirme de durur, devam edince kaldığı yerden
  useEffect(() => {
    const v = voice.current;
    if (!v) return;
    if (!active || paused || muted) stop(v.player);
    else if (v.started && !v.done) play(v.player);
    else if (v.tried) v.start(); // durdurulmuşken başlayamadıysa şimdi başlasın
  }, [active, paused, muted]);

  // efektler: kitap değişince "vuuş", son sahnede "pıt"
  const first = useRef(true);
  useEffect(() => {
    if (first.current) {
      first.current = false;
      return;
    }
    if (muted || !p.whoosh) return;
    setVol(p.whoosh, 0.35);
    p.whoosh.seekTo(0).catch(() => {});
    play(p.whoosh);
  }, [p, groupKey, muted]);
  useEffect(() => {
    if (!popKey || muted || !p.pop) return;
    setVol(p.pop, 0.5);
    const id = setTimeout(() => {
      p.pop?.seekTo(0).catch(() => {});
      play(p.pop);
    }, 350);
    return () => clearTimeout(id);
  }, [p, popKey, muted]);
}
