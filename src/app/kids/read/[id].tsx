// Çocuk modu — "Birlikte oku": anlatıcı okudukça kelimeler sırayla yanar
import { router, useLocalSearchParams } from 'expo-router';
import React, { useEffect, useMemo, useRef, useState } from 'react';
import { Image, Pressable, ScrollView, type ScrollViewInstance, Text, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { KidsScene } from '@/components/Mascots';
import { Icon } from '@/components/ui';
import { bookLangs, getBook, type Lang, pickLang } from '@/data/books';
import { COVER_ART } from '@/data/coverArt';
import { useT } from '@/i18n';
import { fetchChapterText } from '@/lib/catalog';
import { press } from '@/lib/haptics';
import { reduceMotion } from '@/lib/motion';
import { chapterDuration, useApp } from '@/store';
import { fonts, kids, shade } from '@/theme';

function RoundButton({ icon, label, onPress, size = 64, bg = kids.white, shadow = kids.creamShadow, color = kids.navy }: { icon: React.ComponentProps<typeof Icon>['name']; label: string; onPress: () => void; size?: number; bg?: string; shadow?: string; color?: string }) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={label}
      onPress={() => {
        press();
        onPress();
      }}
      style={({ pressed }) => ({
        width: size,
        height: size,
        borderRadius: size / 2,
        backgroundColor: bg,
        alignItems: 'center',
        justifyContent: 'center',
        shadowColor: shadow,
        shadowOpacity: 1,
        shadowRadius: 0,
        shadowOffset: { width: 0, height: pressed ? 2 : 6 },
        elevation: 4,
        transform: [{ translateY: pressed ? 4 : 0 }],
      })}
    >
      <Icon name={icon} size={size * 0.42} color={color} />
    </Pressable>
  );
}

export default function KidsRead() {
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const { id } = useLocalSearchParams<{ id: string }>();
  const book = getBook(id);
  const player = useApp((s) => s.player);
  const { play, togglePlay, seekTo, seek } = useApp.getState();
  const [lang, setLang] = useState<Lang>(() => (book ? pickLang(book, player.bookId === id ? player.lang : uiLang) : 'tr'));
  // masal metni katalogda gelmez: açılınca sunucudan getirilir
  const [texts, setTexts] = useState<Record<string, string>>({});
  const listed = book?.editions[lang]?.chapters[0]?.text ?? '';
  useEffect(() => {
    if (!book || listed || texts[lang] !== undefined) return;
    fetchChapterText(book.id, lang, 0).then((b) => setTexts((x) => ({ ...x, [lang]: b ?? '' })));
  }, [book, lang, listed, texts]);

  // paragraflar ve her kelimenin genel sırası (kelimeler tek tek değil, paragraf paragraf çizilir: uzun masallarda da hızlı)
  const body = listed || texts[lang] || '';
  const paras = useMemo(() => {
    const list = body
      .split(/\n\s*\n/)
      .map((p) => p.split(/\s+/).filter(Boolean))
      .filter((w) => w.length);
    const out: { first: number; words: string[] }[] = [];
    for (const words of list) out.push({ first: out.length ? out[out.length - 1].first + out[out.length - 1].words.length : 0, words });
    return out;
  }, [body]);
  const total = paras.length ? paras[paras.length - 1].first + paras[paras.length - 1].words.length : 0;

  const active = !!book && player.bookId === id && player.lang === lang;
  const ch = book?.editions[lang]?.chapters[0];
  const frac = active && ch ? player.position / (chapterDuration(player) || ch.durationSec) : 0;
  const idx = active ? Math.min(total - 1, Math.floor(frac * total)) : -1;
  const done = active && frac >= 1;
  const playing = active && player.playing;
  const noAudio = active && player.noAudio;
  const curPara = idx < 0 ? -1 : paras.findIndex((p) => idx < p.first + p.words.length);

  // okunan paragraf görünür kalsın (çocuk elle kaydırırsa 5 sn bekler)
  const scroll = useRef<ScrollViewInstance>(null);
  const ys = useRef<number[]>([]);
  const textTop = useRef(0);
  const autoAt = useRef(0);
  const userAt = useRef(0);
  useEffect(() => {
    const y = ys.current[curPara];
    if (curPara < 0 || y == null || !scroll.current || Date.now() - userAt.current < 5000) return;
    autoAt.current = Date.now();
    scroll.current.scrollTo({ y: Math.max(0, textTop.current + y - 60), animated: !reduceMotion() });
  }, [curPara]);

  if (!book || !ch) return null;
  const ed = book.editions[lang]!;

  const onPlay = () => {
    if (!active) return play(book.id, { lang, chapter: 0 });
    if (done) {
      seekTo(0);
      if (!player.playing) togglePlay();
      return;
    }
    togglePlay();
  };

  return (
    <SafeAreaView style={{ flex: 1, backgroundColor: kids.cream }}>
      <View style={{ flex: 1, width: '100%', maxWidth: 720, alignSelf: 'center' }}>
        <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', marginTop: 8, paddingHorizontal: 20 }}>
          <RoundButton icon="chevron-back" label={t('common.back')} size={52} onPress={() => (router.canGoBack() ? router.back() : router.replace('/kids'))} />
          <Text numberOfLines={1} style={{ flex: 1, textAlign: 'center', fontFamily: fonts.kids, fontSize: 18, color: kids.navy, marginHorizontal: 8 }}>
            {ed.title}
          </Text>
          <View style={{ width: 52 }} />
        </View>

        <ScrollView
          ref={scroll}
          style={{ flex: 1 }}
          contentContainerStyle={{ paddingHorizontal: 20, paddingBottom: 24 }}
          scrollEventThrottle={100}
          onScroll={() => {
            if (Date.now() - autoAt.current > 800) userAt.current = Date.now();
          }}
        >
          {/* resim alanı */}
          <View style={{ marginTop: 16, height: 180, borderRadius: 32, overflow: 'hidden', backgroundColor: book.color, shadowColor: shade(book.color, 0.25), shadowOpacity: 1, shadowRadius: 0, shadowOffset: { width: 0, height: 10 }, elevation: 6 }}>
            {COVER_ART[book.id] || book.coverUrl ? (
              <Image source={COVER_ART[book.id] ?? { uri: book.coverUrl }} style={{ flex: 1 }} resizeMode="cover" />
            ) : (
              <KidsScene seed={book.id} color={book.color.toLowerCase() === kids.sky.toLowerCase() ? kids.skyDeep : book.color} height={180} />
            )}
            {playing && (
              <View style={{ position: 'absolute', left: 22, top: 18 }}>
                <Icon name="musical-notes" size={26} color={kids.white} />
              </View>
            )}
          </View>

          {noAudio && (
            <View style={{ marginTop: 16, flexDirection: 'row', alignItems: 'center', gap: 10, backgroundColor: kids.white, borderRadius: 20, padding: 14 }}>
              <Icon name="time-outline" size={22} color={kids.orange} />
              <Text style={{ flex: 1, fontFamily: fonts.kidsMedium, fontSize: 15, color: kids.navy }}>{t('player.noAudio')}</Text>
            </View>
          )}

          {/* kelimeler: okunan kelime sarı yanar */}
          <View style={{ marginTop: 20, gap: 14 }} onLayout={(e) => (textTop.current = e.nativeEvent.layout.y)}>
            {paras.map((p, pi) => (
              <Text key={pi} onLayout={(e) => (ys.current[pi] = e.nativeEvent.layout.y)} style={{ fontFamily: fonts.kids, fontSize: 24, lineHeight: 36, color: kids.navy }}>
                {p.words.map((w, wi) => {
                  const i = p.first + wi;
                  return (
                    <Text key={wi} style={{ backgroundColor: i === idx && !done ? kids.yellow : 'transparent', color: i < idx || done ? kids.readInk : kids.navy }}>
                      {w}
                      {wi < p.words.length - 1 ? ' ' : ''}
                    </Text>
                  );
                })}
              </Text>
            ))}
          </View>

          {done && (
            <View style={{ marginTop: 18, flexDirection: 'row', alignItems: 'center', gap: 10, alignSelf: 'center', backgroundColor: kids.white, borderRadius: 20, paddingHorizontal: 16, height: 44 }}>
              <Icon name="star" size={22} color={kids.star} />
              <Text style={{ fontFamily: fonts.kids, fontSize: 17, color: kids.navy }}>{t('kids.star')}</Text>
            </View>
          )}

          {bookLangs(book).length > 1 && (
            <View style={{ flexDirection: 'row', justifyContent: 'center', gap: 8, marginTop: 24, flexWrap: 'wrap' }}>
              {bookLangs(book).map((l) => {
                const on = l.id === lang;
                return (
                  <Pressable
                    key={l.id}
                    accessibilityRole="button"
                    accessibilityState={{ selected: on }}
                    onPress={() => {
                      setLang(l.id);
                      if (active) play(book.id, { lang: l.id, chapter: 0 });
                    }}
                    style={{ minHeight: 44, paddingHorizontal: 16, borderRadius: 22, backgroundColor: on ? kids.navy : kids.white, justifyContent: 'center' }}
                  >
                    <Text style={{ fontFamily: fonts.kids, fontSize: 15, color: on ? kids.white : kids.navy }}>{l.label}</Text>
                  </Pressable>
                );
              })}
            </View>
          )}
        </ScrollView>

        {/* oynatma düğmeleri hep ekranın altında görünür */}
        <View style={{ flexDirection: 'row', justifyContent: 'center', alignItems: 'center', gap: 24, paddingTop: 12, paddingBottom: 20, backgroundColor: kids.cream, borderTopWidth: 1, borderColor: kids.creamShadow }}>
          <RoundButton icon="refresh" label={t('kids.restart')} onPress={() => (active ? seekTo(0) : undefined)} />
          <RoundButton icon={playing ? 'pause' : 'play'} label={playing ? t('player.pause') : t('player.play')} size={88} bg={noAudio ? kids.disabled : kids.green} shadow={noAudio ? kids.disabledShadow : kids.greenShadow} color={kids.navy} onPress={onPlay} />
          <RoundButton icon="play-forward" label={t('kids.forward')} onPress={() => (active ? seek(10) : undefined)} />
        </View>
      </View>
    </SafeAreaView>
  );
}
