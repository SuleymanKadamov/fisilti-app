// Dinlerken metni takip et: sesin okuduğu cümle vurgulanır ve sayfa kendiliğinden kayar.
// Ses dosyasında kelime zamanları yok; her cümlenin süresi okunan harf sayısı ve noktalama duraklamalarından
// tahmin edilip bölümün gerçek süresine ölçeklenir.
// Bir cümleye dokununca ses oraya atlar.
import React, { useEffect, useMemo, useRef, useState } from 'react';
import { ActivityIndicator, ScrollView, type ScrollViewInstance, Text, View } from 'react-native';
import { T } from '@/components/ui';
import type { Lang } from '@/data/books';
import { useT } from '@/i18n';
import { fetchChapterText } from '@/lib/catalog';
import { readOfflineText } from '@/lib/downloads';
import { reduceMotion } from '@/lib/motion';
import { colors, fonts } from '@/theme';

// Seslendirmenin yaklaşık konuşma hızı ve duraklamaları (saniye). Sonunda her şey gerçek bölüm süresine
// ölçeklenir; bu değerler sadece "nerede ne kadar duruluyor" oranını verir. Eskiden süre sadece karakter
// sayısıyla bölünüyordu: kısa cümlelerin çok olduğu yerlerde vurgu sesin önüne geçiyordu.
const PARA_PAUSE = 0.7; // scripts/generate-audio.mjs içindeki <break time="700ms"/>
const CHARS_PER_SEC = 14;
const END_PAUSE = 0.55; // nokta, soru, ünlem sonrası
const ELLIPSIS_PAUSE = 0.75; // "…" ve "..."
const COMMA_PAUSE = 0.2; // virgül, noktalı virgül, iki nokta, tire
const LEAD = 0.25; // vurgu, cümle gerçekten başlamadan bir an önce değil, biraz sonra geçsin

type Sentence = { text: string; start: number };
type Para = { sentences: Sentence[]; start: number };

/** Bir cümlenin okunma süresi (ölçeklenmemiş): okunan harfler + içindeki ve sonundaki duraklamalar */
function weight(s: string) {
  const spoken = s.replace(/[^\p{L}\p{N}\s]/gu, '').replace(/\s+/g, ' ').trim().length;
  const commas = (s.match(/[,;:—–]/g) ?? []).length;
  const tail = s.trimEnd();
  const end = /(\.\.\.|…)["'”»)]*$/.test(tail) ? ELLIPSIS_PAUSE : /[.!?؟]["'”»)]*$/.test(tail) ? END_PAUSE : 0;
  return spoken / CHARS_PER_SEC + commas * COMMA_PAUSE + end;
}

/** Paragraf ve cümlelere ayırıp her birine tahmini başlangıç saniyesi verir */
export function buildTimeline(body: string, duration: number): Para[] {
  const raw = body
    .split(/\n\s*\n/)
    .map((p) => p.trim())
    .filter(Boolean)
    .map((p) => (p.match(/[^.!?…؟]+(?:[.!?…؟]+["'”»)]*\s*)|[^.!?…؟]+$/g) ?? [p]).map((text) => ({ text, w: weight(text) })));
  const total = raw.reduce((a, ss) => a + ss.reduce((b, x) => b + x.w, 0), 0) + PARA_PAUSE * Math.max(0, raw.length - 1) || 1;
  const k = duration / total;
  let t = 0;
  return raw.map((ss) => {
    const start = t;
    const sentences = ss.map((x) => {
      const st = { text: x.text, start: t };
      t += x.w * k;
      return st;
    });
    t += PARA_PAUSE * k;
    return { sentences, start };
  });
}

/** Verilen saniyede okunan [paragraf, cümle] */
function locate(paras: Para[], pos: number): [number, number] {
  let pi = 0;
  while (pi + 1 < paras.length && paras[pi + 1].start <= pos) pi++;
  const ss = paras[pi]?.sentences ?? [];
  let si = 0;
  while (si + 1 < ss.length && ss[si + 1].start <= pos) si++;
  return [pi, si];
}

type Props = { bookId: string; lang: Lang; chapter: number; position: number; duration: number; onSeek: (sec: number) => void };

export function ReadAlong({ bookId, lang, chapter, position, duration, onSeek }: Props) {
  const t = useT();
  const key = `${bookId}:${lang}:${chapter}`;
  const [loaded, setLoaded] = useState<{ key: string; text: string | null }>();
  const text = loaded?.key === key ? loaded.text : undefined;

  useEffect(() => {
    let alive = true;
    readOfflineText(bookId, lang, chapter)
      .then((local) => local ?? fetchChapterText(bookId, lang, chapter))
      .catch(() => null)
      .then((body) => alive && setLoaded({ key, text: body ?? null }));
    return () => {
      alive = false;
    };
  }, [bookId, lang, chapter, key]);

  const paras = useMemo(() => (text && duration > 0 ? buildTimeline(text, duration) : []), [text, duration]);
  const [cp, cs] = locate(paras, position - LEAD);

  // otomatik kaydırma: okunan paragraf ekranın üst üçte birinde dursun; kullanıcı kaydırınca 5 sn bekle
  const scroll = useRef<ScrollViewInstance>(null);
  const ys = useRef<number[]>([]);
  const [boxH, setBoxH] = useState(0);
  const autoAt = useRef(0);
  const userAt = useRef(0);
  useEffect(() => {
    const y = ys.current[cp];
    if (y == null || !scroll.current) return;
    if (Date.now() - userAt.current < 5000) return;
    autoAt.current = Date.now();
    scroll.current.scrollTo({ y: Math.max(0, y - boxH * 0.28), animated: !reduceMotion() });
  }, [cp, boxH, paras]);

  if (text === undefined) {
    return (
      <View style={{ flex: 1, alignItems: 'center', justifyContent: 'center' }}>
        <ActivityIndicator color={colors.accent} />
      </View>
    );
  }
  if (!text) {
    return (
      <View style={{ flex: 1, alignItems: 'center', justifyContent: 'center', padding: 24 }}>
        <T v="muted" style={{ textAlign: 'center' }}>
          {t('player.textMissing')}
        </T>
      </View>
    );
  }

  return (
    <ScrollView
      ref={scroll}
      onLayout={(e) => setBoxH(e.nativeEvent.layout.height)}
      scrollEventThrottle={100}
      onScroll={() => {
        if (Date.now() - autoAt.current > 800) userAt.current = Date.now();
      }}
      showsVerticalScrollIndicator={false}
      contentContainerStyle={{ paddingVertical: 16, paddingBottom: boxH * 0.6 }}
      style={{ flex: 1, alignSelf: 'stretch' }}
    >
      {paras.map((p, pi) => (
        <View key={pi} onLayout={(e) => (ys.current[pi] = e.nativeEvent.layout.y)} style={{ marginBottom: 16 }}>
          <Text style={{ fontFamily: fonts.reading, fontSize: 19, lineHeight: 31 }}>
            {p.sentences.map((s, si) => {
              const now = pi === cp && si === cs;
              const past = pi < cp || (pi === cp && si < cs);
              return (
                <Text
                  key={si}
                  accessibilityRole="button"
                  onPress={() => {
                    userAt.current = 0;
                    onSeek(s.start);
                  }}
                  style={{
                    color: now ? colors.textBright : past ? colors.veilText : colors.textOnTintStrong,
                    backgroundColor: now ? colors.accent + '45' : undefined,
                    borderRadius: 4,
                  }}
                >
                  {s.text}
                </Text>
              );
            })}
          </Text>
        </View>
      ))}
    </ScrollView>
  );
}
