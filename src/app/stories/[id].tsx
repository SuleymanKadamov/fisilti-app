// Hikâye izleyici (Instagram tarzı): üstte ilerleme çubukları, sağa dokun → ileri, sola dokun → geri,
// basılı tut → durdur, aşağı kaydır → kapat, yana kaydır → başka kitap.
// Kitap başına sahneler: [admin videoları] → kanca (soru–cevap) → "İçinde neler dönüyor?" (Bilge anlatır) → Dinle/Oku.
import { LinearGradient } from 'expo-linear-gradient';
import { router, useLocalSearchParams } from 'expo-router';
import { StatusBar } from 'expo-status-bar';
import React, { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { Animated, Easing, Image, type ImageSourcePropType, PanResponder, Pressable, Text, useWindowDimensions, View } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { BookCover } from '@/components/BookCover';
import { BookBuddy, type BuddyMood, type BuddyName } from '@/components/Crew';
import { LiveOwl, type OwlMood, SpeechBubble } from '@/components/LiveOwl';
import { RatingBadge } from '@/components/Stars';
import { Enter, type Entry, hash, Highlight, LightLeak, Letterbox, Particles, particleFor, ShineSweep, Typewriter, WordPop } from '@/components/StoryFx';
import { Icon } from '@/components/ui';
import { type Book, bookTitle, getBook, pickLang, totalDuration } from '@/data/books';
import { COVER_ART } from '@/data/coverArt';
import { dayHash, dayKey, hookOfDay, shortDesc } from '@/data/storyHooks';
import { catKey, type TKey, useT } from '@/i18n';
import { useCommunity } from '@/lib/community';
import { tap } from '@/lib/haptics';
import { useReduceMotion } from '@/lib/motion';
import { getVideoModule, narrationFor, useStories, type VideoStory, videosFor } from '@/lib/stories';
import { supabase } from '@/lib/supabase';
import { moodFor, playVoiceDirect, useStoryAudio, voiceDebug } from '@/lib/storyAudio';
import { useApp } from '@/store';
import { alpha, colors, fonts, shade } from '@/theme';

type Slide = { kind: 'video'; video: VideoStory } | { kind: 'hook' } | { kind: 'inside' } | { kind: 'cta' } | { kind: 'intro'; step: 0 | 1 | 2 };

const WHITE = '#FFFFFF';
const shadowText = {
  textShadowColor: 'rgba(0,0,0,0.55)',
  textShadowRadius: 8,
  textShadowOffset: { width: 0, height: 2 },
};

function artSource(book: Book): ImageSourcePropType | null {
  return COVER_ART[book.id] ?? (book.coverUrl ? { uri: book.coverUrl } : null);
}

/** Kitabın türüne göre Bilge'nin tepkisi (anlatım bitince) */
function reactionFor(book: Book): OwlMood {
  const c = book.categories;
  if (c.includes('polisiye') || c.includes('felsefe')) return 'think';
  if (c.includes('fantastik') || c.includes('bilimkurgu')) return 'shock';
  if (c.includes('tiyatro')) return 'laugh';
  if (c.includes('tarih')) return 'cool';
  if (c.includes('siir') || c.includes('roman')) return 'love';
  return 'happy';
}

// seslendirme varsa sahne en az ses bitene kadar sürer
function slideDuration(s: Slide, book: Book | undefined, desc: string, voiceSec = 0) {
  const v = voiceSec ? voiceSec * 1000 + 1400 : 0;
  switch (s.kind) {
    case 'hook':
      return Math.max(6500, v);
    case 'inside':
      return Math.max(Math.min(15000, Math.max(7500, 4000 + desc.length * 38)), v);
    case 'cta':
      return 9000;
    case 'intro':
      return 6500;
    default:
      return 0; // video kendi süresini bildirir
  }
}

// Hikâyenin çerçeve ölçüsü (telefonda tam ekran, bilgisayarda ortada dikey video gibi)
const Frame = React.createContext({ w: 390, h: 844 });
const useFrame = () => React.useContext(Frame);

type KB = 'in' | 'out' | 'panL' | 'panR' | 'up';
const KB_MODES: KB[] = ['in', 'panR', 'out', 'panL', 'up'];

/** Kapak resmi tam ekran, yavaşça hareket eder (Ken Burns). Her sahnede farklı yön. */
function KenBurns({ book, blur = 0, seed, mode }: { book: Book; blur?: number; seed: number; mode?: KB }) {
  const reduce = useReduceMotion();
  const { w, h } = useFrame();
  const v = useState(() => new Animated.Value(0))[0];
  useEffect(() => {
    if (reduce) return;
    v.setValue(0);
    const a = Animated.timing(v, {
      toValue: 1,
      duration: 11000,
      easing: Easing.inOut(Easing.quad),
      useNativeDriver: true,
    });
    a.start();
    return () => a.stop();
  }, [v, reduce, seed]);
  const src = artSource(book);
  const m = mode ?? KB_MODES[seed % KB_MODES.length];
  if (!src) return <LinearGradient colors={[shade(book.color, 0.9), shade(book.color, 0.35), colors.black]} style={{ position: 'absolute', top: 0, left: 0, width: w, height: h }} />;
  const tf =
    m === 'out'
      ? [
          {
            scale: v.interpolate({
              inputRange: [0, 1],
              outputRange: [1.35, 1.06],
            }),
          },
        ]
      : m === 'panL'
        ? [
            { scale: 1.25 },
            {
              translateX: v.interpolate({
                inputRange: [0, 1],
                outputRange: [w * 0.08, -w * 0.08],
              }),
            },
          ]
        : m === 'panR'
          ? [
              { scale: 1.25 },
              {
                translateX: v.interpolate({
                  inputRange: [0, 1],
                  outputRange: [-w * 0.08, w * 0.08],
                }),
              },
            ]
          : m === 'up'
            ? [
                { scale: 1.22 },
                {
                  translateY: v.interpolate({
                    inputRange: [0, 1],
                    outputRange: [h * 0.05, -h * 0.05],
                  }),
                },
              ]
            : [
                {
                  scale: v.interpolate({
                    inputRange: [0, 1],
                    outputRange: [1.06, 1.32],
                  }),
                },
              ];
  return (
    <Animated.Image
      source={src}
      blurRadius={blur}
      resizeMode="cover"
      style={{
        position: 'absolute',
        top: 0,
        left: 0,
        width: w,
        height: h,
        transform: tf,
      }}
    />
  );
}

/** Aşağıdan süzülerek gelen yazı */
function Rise({ delay = 0, children }: { delay?: number; children: React.ReactNode }) {
  const v = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    const a = Animated.timing(v, {
      toValue: 1,
      duration: reduce ? 1 : 520,
      delay: reduce ? 0 : delay,
      easing: Easing.out(Easing.cubic),
      useNativeDriver: true,
    });
    a.start();
    return () => a.stop();
  }, [v, delay, reduce]);
  return (
    <Animated.View
      style={{
        opacity: v,
        transform: [
          {
            translateY: v.interpolate({
              inputRange: [0, 1],
              outputRange: [22, 0],
            }),
          },
        ],
      }}
    >
      {children}
    </Animated.View>
  );
}

function GenrePill({ book }: { book: Book }) {
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  return (
    <View
      style={{
        alignSelf: 'flex-start',
        paddingHorizontal: 12,
        paddingVertical: 6,
        borderRadius: 99,
        backgroundColor: alpha(colors.accent, 0.92),
      }}
    >
      <Text
        style={{
          fontFamily: fonts.bodySemi,
          fontSize: 12,
          letterSpacing: 1.2,
          color: colors.accentText,
        }}
      >
        {t(catKey(book.categories[0])).toLocaleUpperCase(uiLang === 'tr' ? 'tr' : 'en')}
      </Text>
    </View>
  );
}

/** Kapak, ortada küçük bir kart olarak başlar ve büyüyüp tüm ekranı kaplar */
function CardToFull({ book }: { book: Book }) {
  const { w, h } = useFrame();
  const v = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    const a = Animated.sequence([
      Animated.delay(reduce ? 0 : 450),
      Animated.timing(v, {
        toValue: 1,
        duration: reduce ? 1 : 1300,
        easing: Easing.inOut(Easing.cubic),
        useNativeDriver: true,
      }),
    ]);
    a.start();
    return () => a.stop();
  }, [v, reduce]);
  const src = artSource(book);
  return (
    <Animated.View
      style={{
        position: 'absolute',
        top: 0,
        left: 0,
        width: w,
        height: h,
        overflow: 'hidden',
        borderRadius: v.interpolate({
          inputRange: [0, 1],
          outputRange: [16, 0],
        }) as unknown as number,
        transform: [
          {
            scale: v.interpolate({ inputRange: [0, 1], outputRange: [0.5, 1] }),
          },
          { perspective: 900 },
          {
            rotateY: v.interpolate({
              inputRange: [0, 1],
              outputRange: ['-14deg', '0deg'],
            }),
          },
        ],
      }}
    >
      {src ? <Image source={src} resizeMode="cover" style={{ width: w, height: h }} /> : <LinearGradient colors={[shade(book.color, 0.9), colors.black]} style={{ width: w, height: h }} />}
    </Animated.View>
  );
}

const HOOK_STYLES = ['classic', 'typewriter', 'cinema', 'card'] as const;

function HookSlide({ book, seed, paused }: { book: Book; seed: number; paused: boolean }) {
  const uiLang = useApp((s) => s.uiLang);
  const { w, h } = useFrame();
  const hk = hookOfDay(book, uiLang).hook;
  const style = HOOK_STYLES[dayHash(`style-${book.id}`, dayKey()) % HOOK_STYLES.length]; // görünüm de her gün değişir
  const kind = particleFor(book);
  const q = {
    fontFamily: fonts.bodySemi,
    fontSize: 20,
    lineHeight: 28,
    color: WHITE,
    ...shadowText,
  };
  const big = {
    fontFamily: fonts.display,
    fontSize: 34,
    lineHeight: 42,
    color: WHITE,
    ...shadowText,
  };

  if (style === 'cinema') {
    // sinema: siyah bantlar, ışık sızıntısı, ortada yazı
    return (
      <View style={{ flex: 1 }}>
        <KenBurns book={book} seed={seed} mode="out" />
        <View
          style={{
            position: 'absolute',
            top: 0,
            left: 0,
            width: w,
            height: h,
            backgroundColor: 'rgba(0,0,0,0.45)',
          }}
        />
        <LightLeak w={w} h={h} />
        <Particles kind={kind} w={w} h={h} seed={hash(book.id)} />
        <Letterbox h={h} />
        <View
          style={{
            flex: 1,
            justifyContent: 'center',
            alignItems: 'center',
            paddingHorizontal: 30,
            gap: 20,
          }}
        >
          <Enter kind="zoom">
            <Text
              style={{
                ...q,
                textAlign: 'center',
                fontSize: 18,
                letterSpacing: 0.5,
                opacity: 0.9,
              }}
            >
              — {hk.q}
            </Text>
          </Enter>
          <WordPop text={hk.a} style={{ ...big, textAlign: 'center' }} delay={1600} stagger={130} align="center" />
        </View>
      </View>
    );
  }
  if (style === 'typewriter') {
    // daktilo: soru harf harf yazılır, cevap kelime kelime yaylanır
    return (
      <View style={{ flex: 1 }}>
        <KenBurns book={book} seed={seed} mode="panR" />
        <LinearGradient colors={['rgba(0,0,0,0.75)', 'rgba(0,0,0,0.25)', 'rgba(0,0,0,0.85)']} style={{ position: 'absolute', top: 0, left: 0, width: w, height: h }} />
        <Particles kind={kind} w={w} h={h} seed={hash(book.id) + 3} />
        <View
          style={{
            flex: 1,
            justifyContent: 'center',
            paddingHorizontal: 28,
            gap: 22,
          }}
        >
          <Rise>
            <GenrePill book={book} />
          </Rise>
          <Typewriter text={`— ${hk.q}`} style={q} speed={38} delay={300} paused={paused} />
          <WordPop text={hk.a} style={big} delay={300 + hk.q.length * 38 + 500} />
        </View>
      </View>
    );
  }
  if (style === 'card') {
    // kart: kapak küçükten büyür, cevap vurgu şeridiyle gelir
    return (
      <View style={{ flex: 1, backgroundColor: shade(book.color, 0.2) }}>
        <CardToFull book={book} />
        <LinearGradient colors={['rgba(0,0,0,0.2)', 'rgba(0,0,0,0.35)', 'rgba(0,0,0,0.9)']} style={{ position: 'absolute', top: 0, left: 0, width: w, height: h }} />
        <Particles kind={kind} w={w} h={h} seed={hash(book.id) + 5} />
        <View
          style={{
            flex: 1,
            justifyContent: 'flex-end',
            paddingHorizontal: 26,
            paddingBottom: 150,
            gap: 16,
          }}
        >
          <Enter kind="slideLeft" delay={1500}>
            <Text style={q}>— {hk.q}</Text>
          </Enter>
          <Enter kind="slideLeft" delay={2200}>
            <Highlight color={alpha(colors.accent, 0.55)} delay={2600}>
              <Text style={big}>{hk.a}</Text>
            </Highlight>
          </Enter>
        </View>
      </View>
    );
  }
  // klasik: yakınlaşan kapak, yazılar aşağıdan süzülür
  return (
    <View style={{ flex: 1 }}>
      <KenBurns book={book} seed={seed} mode="in" />
      <LinearGradient colors={['rgba(0,0,0,0.55)', 'rgba(0,0,0,0.05)', 'rgba(0,0,0,0.25)', 'rgba(0,0,0,0.85)']} locations={[0, 0.3, 0.6, 1]} style={{ position: 'absolute', top: 0, left: 0, width: w, height: h }} />
      <Particles kind={kind} w={w} h={h} seed={hash(book.id) + 7} />
      <View
        style={{
          flex: 1,
          justifyContent: 'center',
          paddingHorizontal: 28,
          gap: 22,
        }}
      >
        <Rise>
          <GenrePill book={book} />
        </Rise>
        <Rise delay={250}>
          <Text style={q}>— {hk.q}</Text>
        </Rise>
        <Rise delay={1700}>
          <Text style={big}>{hk.a}</Text>
        </Rise>
      </View>
    </View>
  );
}

// açıklamayı cümlelere böler (en fazla 4)
function sentences(desc: string) {
  const out = desc.match(/[^.!?…]+[.!?…]+["”’»]?\s*/g)?.map((x) => x.trim()) ?? [desc];
  return out.filter(Boolean).slice(0, 4);
}

/** Cümle düzeninde köşedeki Bilge: anlatırken konuşur, sonunda türe göre tepki verir */
function LinesOwl({ book, paused, duration }: { book: Book; paused: boolean; duration: number }) {
  const [done, setDone] = useState(false);
  useEffect(() => {
    if (paused || done) return;
    const id = setTimeout(() => setDone(true), duration * 0.72);
    return () => clearTimeout(id);
  }, [paused, done, duration]);
  return <LiveOwl size={70} mood={paused ? 'surprised' : done ? reactionFor(book) : 'talk'} />;
}

function InsideSlide({ book, desc, paused, seed, duration }: { book: Book; desc: string; paused: boolean; seed: number; duration: number }) {
  const t = useT();
  const { w, h } = useFrame();
  const words = useMemo(() => desc.split(/(\s+)/), [desc]);
  const [shown, setShown] = useState(0);
  const lines = (hash(book.id) >> 5) % 2 === 1; // kitapların yarısında farklı düzen: cümle cümle kartlar
  // kelime kelime yazılır; sürenin %65'inde biter (durdurulunca bekler)
  useEffect(() => {
    if (lines || paused || shown >= words.length) return;
    const step = Math.min(160, Math.max(28, (duration * 0.65) / words.length));
    const id = setTimeout(() => setShown((n) => Math.min(words.length, n + 2)), step * 2);
    return () => clearTimeout(id);
  }, [lines, paused, shown, words.length, duration]);
  const done = shown >= words.length;

  if (lines) {
    const ss = sentences(desc);
    const gap = Math.min(2200, (duration * 0.7) / ss.length);
    return (
      <View style={{ flex: 1 }}>
        <KenBurns book={book} blur={10} seed={seed + 1} />
        <LinearGradient colors={['rgba(5,5,8,0.55)', 'rgba(5,5,8,0.8)']} style={{ position: 'absolute', top: 0, left: 0, width: w, height: h }} />
        <Particles kind="dust" w={w} h={h} seed={seed} count={12} />
        <View
          style={{
            flex: 1,
            justifyContent: 'center',
            paddingHorizontal: 24,
            gap: 14,
            paddingTop: 70,
            paddingBottom: 130,
          }}
        >
          <Enter kind="slideUp">
            <Highlight color={alpha(colors.accent, 0.5)} delay={300}>
              <Text
                style={{
                  fontFamily: fonts.display,
                  fontSize: 30,
                  lineHeight: 36,
                  color: WHITE,
                }}
              >
                {t('stories.inside')}
              </Text>
            </Highlight>
          </Enter>
          {ss.map((x, i) => (
            <Enter key={i} kind={i % 2 ? 'slideLeft' : 'slideUp'} delay={700 + i * gap}>
              <View
                style={{
                  flexDirection: 'row',
                  gap: 12,
                  alignItems: 'flex-start',
                }}
              >
                <View
                  style={{
                    width: 4,
                    alignSelf: 'stretch',
                    borderRadius: 2,
                    backgroundColor: colors.accent,
                    marginTop: 4,
                  }}
                />
                <Text
                  style={{
                    flex: 1,
                    fontFamily: fonts.body,
                    fontSize: 17,
                    lineHeight: 25,
                    color: WHITE,
                    ...shadowText,
                  }}
                >
                  {x}
                </Text>
              </View>
            </Enter>
          ))}
        </View>
        {/* Bilge köşeden bakıyor */}
        <View style={{ position: 'absolute', right: 14, bottom: 110 }} pointerEvents="none">
          <Enter kind="drop" delay={400}>
            <LinesOwl book={book} paused={paused} duration={duration} />
          </Enter>
        </View>
        <GenreBuddy book={book} side="left" />
      </View>
    );
  }

  const mood: OwlMood = paused ? 'surprised' : done ? reactionFor(book) : 'talk';
  return (
    <View style={{ flex: 1 }}>
      <KenBurns book={book} blur={16} seed={seed} />
      <View
        style={{
          position: 'absolute',
          top: 0,
          left: 0,
          width: w,
          height: h,
          backgroundColor: 'rgba(8,6,10,0.62)',
        }}
      />
      <Particles kind={particleFor(book)} w={w} h={h} seed={seed + 2} count={10} />
      <View
        style={{
          flex: 1,
          justifyContent: 'center',
          paddingHorizontal: 22,
          gap: 18,
          paddingTop: 60,
          paddingBottom: 110,
        }}
      >
        <Rise>
          <Text
            style={{
              fontFamily: fonts.display,
              fontSize: 30,
              lineHeight: 36,
              color: WHITE,
            }}
          >
            {t('stories.inside')}
          </Text>
        </Rise>
        <View style={{ flexDirection: 'row', alignItems: 'flex-end', gap: 12 }}>
          <Enter kind="drop">
            <LiveOwl size={86} mood={mood} />
          </Enter>
          <SpeechBubble side="left">
            <Text
              style={{
                fontFamily: fonts.body,
                fontSize: 16,
                lineHeight: 24,
                color: WHITE,
              }}
            >
              {words.slice(0, shown).join('')}
              {/* kalan metin yer tutsun diye görünmez yazılır: balon büyüyüp zıplamaz */}
              <Text style={{ color: 'transparent' }}>{words.slice(shown).join('')}</Text>
            </Text>
          </SpeechBubble>
        </View>
      </View>
      <GenreBuddy book={book} side="right" />
    </View>
  );
}

/** Ekipten biri kitabın türüne göre tepki verir: polisiyede Merak düşünür, dramda Damla ağlar, öyküde Neşe güler */
function buddyFor(book: Book): { name: BuddyName; mood: BuddyMood } {
  const c = book.categories;
  if (c.includes('polisiye') || c.includes('felsefe') || c.includes('bilimkurgu')) return { name: 'merak', mood: 'think' };
  if (c.includes('roman') || c.includes('siir') || c.includes('klasik')) return { name: 'damla', mood: 'joyCry' };
  return { name: 'nese', mood: 'happy' };
}
function GenreBuddy({ book, side }: { book: Book; side: 'left' | 'right' }) {
  const b = buddyFor(book);
  return (
    <View pointerEvents="none" style={{ position: 'absolute', [side]: 16, bottom: 108 }}>
      <Enter kind="drop" delay={1200}>
        <BookBuddy name={b.name} mood={b.mood} size={62} />
      </Enter>
    </View>
  );
}

function Pill({ children }: { children: React.ReactNode }) {
  return (
    <View
      style={{
        paddingHorizontal: 12,
        paddingVertical: 6,
        borderRadius: 99,
        backgroundColor: 'rgba(255,255,255,0.13)',
        borderWidth: 1,
        borderColor: 'rgba(255,255,255,0.16)',
      }}
    >
      {children}
    </View>
  );
}

const CTA_ENTRIES: Entry[] = ['drop', 'flip', 'zoom'];
const SLIDE_ENTRIES: Entry[] = ['fade', 'zoom', 'slideLeft', 'slideUp'];

function CtaSlide({ book, seed }: { book: Book; seed: number }) {
  const t = useT();
  const { w, h } = useFrame();
  const uiLang = useApp((s) => s.uiLang);
  const rating = useCommunity((s) => s.ratings[book.id]);
  const lang = pickLang(book, uiLang);
  const chapters = book.editions[lang]?.chapters.length ?? 0;
  const mins = Math.max(1, Math.round(totalDuration(book, lang) / 60));
  const floatV = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    if (reduce) return;
    const a = Animated.loop(
      Animated.sequence([
        Animated.timing(floatV, {
          toValue: 1,
          duration: 1800,
          easing: Easing.inOut(Easing.sin),
          useNativeDriver: true,
        }),
        Animated.timing(floatV, {
          toValue: 0,
          duration: 1800,
          easing: Easing.inOut(Easing.sin),
          useNativeDriver: true,
        }),
      ]),
    );
    a.start();
    return () => a.stop();
  }, [floatV, reduce]);
  const pillText = {
    fontFamily: fonts.bodyMedium,
    fontSize: 12.5,
    color: WHITE,
  };
  const coverW = Math.min(168, h * 0.2);
  return (
    <View style={{ flex: 1 }}>
      <KenBurns book={book} blur={22} seed={seed} />
      <LinearGradient colors={['rgba(0,0,0,0.5)', alpha(shade(book.color, 0.3), 0.75), 'rgba(0,0,0,0.92)']} style={{ position: 'absolute', top: 0, left: 0, width: w, height: h }} />
      <Particles kind="stars" w={w} h={h * 0.6} seed={seed + 9} count={16} />
      {/* Bilge köşede sevinçle bekliyor */}
      <View pointerEvents="none" style={{ position: 'absolute', right: 18, top: h * 0.14 }}>
        <Enter kind="drop" delay={700}>
          <LiveOwl size={64} mood={hash(book.id) % 2 ? 'happy' : 'love'} />
        </Enter>
      </View>
      <View
        style={{
          flex: 1,
          alignItems: 'center',
          justifyContent: 'center',
          paddingHorizontal: 24,
          gap: 14,
          paddingTop: 70,
          paddingBottom: 170,
        }}
      >
        <Enter kind={CTA_ENTRIES[hash(book.id) % CTA_ENTRIES.length]}>
          <Animated.View
            style={{
              transform: [
                {
                  translateY: floatV.interpolate({
                    inputRange: [0, 1],
                    outputRange: [0, -10],
                  }),
                },
                {
                  rotate: floatV.interpolate({
                    inputRange: [0, 1],
                    outputRange: ['-2deg', '2deg'],
                  }),
                },
              ],
            }}
          >
            <ShineSweep width={coverW} height={coverW * 1.45}>
              <BookCover book={book} width={coverW} title={bookTitle(book, lang)} />
            </ShineSweep>
          </Animated.View>
        </Enter>
        <Rise delay={350}>
          <Text
            style={{
              fontFamily: fonts.display,
              fontSize: 28,
              lineHeight: 34,
              color: WHITE,
              textAlign: 'center',
              marginTop: 8,
            }}
          >
            {bookTitle(book, lang)}
          </Text>
          <Text
            style={{
              fontFamily: fonts.body,
              fontSize: 15,
              color: 'rgba(255,255,255,0.75)',
              textAlign: 'center',
              marginTop: 4,
            }}
          >
            {book.author}
          </Text>
        </Rise>
        <Rise delay={550}>
          <View
            style={{
              flexDirection: 'row',
              flexWrap: 'wrap',
              justifyContent: 'center',
              gap: 8,
            }}
          >
            {book.categories.slice(0, 2).map((c) => (
              <Pill key={c}>
                <Text style={pillText}>{t(catKey(c))}</Text>
              </Pill>
            ))}
            {chapters > 0 && (
              <Pill>
                <Text style={pillText}>{t('stories.chapters' as TKey, { n: chapters })}</Text>
              </Pill>
            )}
            <Pill>
              <Text style={pillText}>~{t('common.min', { n: mins })}</Text>
            </Pill>
            {rating && (
              <Pill>
                <RatingBadge avg={rating.avg} n={rating.n} size={12} />
              </Pill>
            )}
          </View>
        </Rise>
      </View>
    </View>
  );
}

/** Son sahnenin düğmeleri (dokunma katmanının üstünde çizilir) */
function CtaButtons({ book, bottom }: { book: Book; bottom: number }) {
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const play = useApp((s) => s.play);
  const lang = pickLang(book, uiLang);
  return (
    <View
      style={{
        position: 'absolute',
        left: 20,
        right: 20,
        bottom,
        gap: 10,
        zIndex: 4,
      }}
    >
      <Pressable
        accessibilityRole="button"
        onPress={() => {
          tap();
          play(book.id, { lang });
          router.replace('/player');
        }}
        style={({ pressed }) => ({
          height: 54,
          borderRadius: 27,
          backgroundColor: colors.accent,
          alignItems: 'center',
          justifyContent: 'center',
          flexDirection: 'row',
          gap: 8,
          opacity: pressed ? 0.85 : 1,
        })}
      >
        <Icon name="play" size={20} color={colors.accentText} />
        <Text
          style={{
            fontFamily: fonts.bodySemi,
            fontSize: 16,
            color: colors.accentText,
          }}
        >
          {t('stories.listen' as TKey)}
        </Text>
      </Pressable>
      <View style={{ flexDirection: 'row', gap: 10 }}>
        <Pressable
          accessibilityRole="button"
          onPress={() => {
            tap();
            router.replace(`/reader/${book.id}?lang=${lang}`);
          }}
          style={({ pressed }) => ({
            flex: 1,
            height: 48,
            borderRadius: 24,
            backgroundColor: 'rgba(255,255,255,0.14)',
            alignItems: 'center',
            justifyContent: 'center',
            flexDirection: 'row',
            gap: 8,
            opacity: pressed ? 0.8 : 1,
          })}
        >
          <Icon name="book-outline" size={18} color={WHITE} />
          <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: WHITE }}>{t('stories.read' as TKey)}</Text>
        </Pressable>
        <Pressable
          accessibilityRole="button"
          onPress={() => {
            tap();
            router.replace(`/book/${book.id}?lang=${lang}`);
          }}
          style={({ pressed }) => ({
            flex: 1,
            height: 48,
            borderRadius: 24,
            backgroundColor: 'rgba(255,255,255,0.14)',
            alignItems: 'center',
            justifyContent: 'center',
            flexDirection: 'row',
            gap: 8,
            opacity: pressed ? 0.8 : 1,
          })}
        >
          <Icon name="information-circle-outline" size={18} color={WHITE} />
          <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: WHITE }}>{t('stories.open' as TKey)}</Text>
        </Pressable>
      </View>
    </View>
  );
}

function IntroSlide({ step }: { step: 0 | 1 | 2 }) {
  const t = useT();
  const moods: OwlMood[] = ['happy', 'cool', 'love'];
  const keys = [
    ['stories.intro1Title', 'stories.intro1Body'],
    ['stories.intro2Title', 'stories.intro2Body'],
    ['stories.intro3Title', 'stories.intro3Body'],
  ] as const;
  const { w, h } = useFrame();
  const bgs: [string, string, string][] = [
    [colors.wineHigh, colors.bg, colors.bgDeep],
    ['#1F3B4D', colors.bg, colors.bgDeep],
    ['#3E2F5B', colors.bg, colors.bgDeep],
  ];
  return (
    <View style={{ flex: 1 }}>
      <LinearGradient colors={bgs[step]} locations={[0, 0.55, 1]} style={{ position: 'absolute', top: 0, left: 0, width: w, height: h }} />
      <Particles kind={step === 1 ? 'fireflies' : 'stars'} w={w} h={h} seed={step + 11} />
      {step === 0 && <LightLeak w={w} h={h} color="#FFC27A" />}
      <View
        style={{
          flex: 1,
          justifyContent: 'center',
          paddingHorizontal: 28,
          gap: 18,
        }}
      >
        <Enter kind={(['drop', 'zoom', 'flip'] as Entry[])[step]} style={{ alignItems: 'center' }}>
          <LiveOwl key={step} size={150} mood={moods[step]} />
        </Enter>
        <WordPop
          key={`t${step}`}
          text={t(keys[step][0] as TKey)}
          style={{
            fontFamily: fonts.display,
            fontSize: 32,
            lineHeight: 38,
            color: WHITE,
          }}
          delay={300}
        />
        <Rise key={`b${step}`} delay={200}>
          <Text
            style={{
              fontFamily: fonts.body,
              fontSize: 17,
              lineHeight: 26,
              color: 'rgba(255,255,255,0.82)',
            }}
          >
            {t(keys[step][1] as TKey)}
          </Text>
        </Rise>
      </View>
    </View>
  );
}

/** Admin panelinden yüklenen video (sadece video oynatıcısı olan yeni sürümde açılır) */
function VideoSlide({ video, paused, onProgress, onEnd }: { video: VideoStory; paused: boolean; onProgress: (f: number) => void; onEnd: () => void }) {
  const mod = getVideoModule();
  if (!mod) return null;
  return <VideoSlideInner mod={mod} video={video} paused={paused} onProgress={onProgress} onEnd={onEnd} />;
}
function VideoSlideInner({ mod, video, paused, onProgress, onEnd }: { mod: NonNullable<ReturnType<typeof getVideoModule>>; video: VideoStory; paused: boolean; onProgress: (f: number) => void; onEnd: () => void }) {
  const player = mod.useVideoPlayer(video.url, (p) => {
    p.loop = false;
    p.timeUpdateEventInterval = 0.1;
    p.play();
  });
  const cb = useRef({ onProgress, onEnd });
  useEffect(() => {
    cb.current = { onProgress, onEnd };
  });
  useEffect(() => {
    const a = player.addListener('timeUpdate', ({ currentTime }) => {
      const d = player.duration;
      if (d > 0) cb.current.onProgress(Math.min(1, currentTime / d));
      if (currentTime > 60) cb.current.onEnd(); // hikâye en fazla 1 dakika
    });
    const b = player.addListener('playToEnd', () => cb.current.onEnd());
    const c = player.addListener('statusChange', ({ status }) => {
      if (status === 'error') cb.current.onEnd(); // açılmayan video atlanır
    });
    return () => {
      a.remove();
      b.remove();
      c.remove();
    };
  }, [player]);
  useEffect(() => {
    if (paused) player.pause();
    else player.play();
  }, [paused, player]);
  const V = mod.VideoView;
  return (
    <View style={{ flex: 1, backgroundColor: colors.black }}>
      <V player={player} contentFit="cover" nativeControls={false} style={{ position: 'absolute', top: 0, left: 0, right: 0, bottom: 0 }} />
      <LinearGradient colors={['rgba(0,0,0,0.45)', 'rgba(0,0,0,0)', 'rgba(0,0,0,0)', 'rgba(0,0,0,0.7)']} locations={[0, 0.22, 0.7, 1]} style={{ position: 'absolute', top: 0, left: 0, right: 0, bottom: 0 }} pointerEvents="none" />
      {!!video.caption && (
        <View style={{ position: 'absolute', top: 130, left: 24, right: 24 }} pointerEvents="none">
          {video.caption.split('\n').map((line, i) => (
            <Text
              key={i}
              style={{
                fontFamily: fonts.bodySemi,
                fontSize: 19,
                lineHeight: 27,
                color: WHITE,
                textAlign: 'center',
                marginBottom: 10,
                ...shadowText,
              }}
            >
              {line}
            </Text>
          ))}
        </View>
      )}
    </View>
  );
}

export default function StoryViewer() {
  const { id, list } = useLocalSearchParams<{ id: string; list?: string }>();
  const t = useT();
  const insets = useSafeAreaInsets();
  const { width, height } = useWindowDimensions();
  const uiLang = useApp((s) => s.uiLang);
  const audioPlaying = useApp((s) => s.player.playing);
  const pauseAudio = useApp((s) => s.pause);
  const videos = useStories((s) => s.videos);
  const markSeen = useStories((s) => s.markSeen);
  const narration = useStories((s) => s.narration);
  const muted = useStories((s) => s.muted);
  const [dbg, setDbg] = useState(false); // ses butonuna uzun basınca: seslendirme tanı kutusu
  const setMuted = useStories((s) => s.setMuted);

  // sıra, açılış anında sabitlenir (izlendikçe halkaların yeri değişse de burada değişmez)
  const groups = useMemo(() => {
    const ids = (list ? list.split(',') : [id]).filter((x) => x === 'intro' || !!getBook(x));
    return ids.length ? ids : [id];
  }, [id, list]);
  const [gi, setGi] = useState(() => Math.max(0, groups.indexOf(id)));
  const [si, setSi] = useState(0);
  const [paused, setPaused] = useState(false);
  const progress = useState(() => new Animated.Value(0))[0];
  const heldRef = useRef(false);

  const gid = groups[gi];
  const book = gid === 'intro' ? undefined : getBook(gid);
  const desc = book ? shortDesc(book.description[uiLang] || book.description.tr || '') : '';
  const slides: Slide[] = useMemo(() => {
    if (gid === 'intro') return [0, 1, 2].map((step) => ({ kind: 'intro', step }) as Slide);
    if (!book) return [];
    const vids = videosFor(videos, book.id, uiLang).map((video) => ({ kind: 'video', video }) as Slide);
    return [...vids, { kind: 'hook' }, ...(desc.length >= 40 ? [{ kind: 'inside' } as Slide] : []), { kind: 'cta' }];
  }, [gid, book, videos, uiLang, desc]);
  const slide = slides[Math.min(si, slides.length - 1)];

  const close = useCallback(() => (router.canGoBack() ? router.back() : router.replace('/')), []);
  const next = useCallback(() => {
    if (si < slides.length - 1) setSi(si + 1);
    else if (gi < groups.length - 1) {
      setGi(gi + 1);
      setSi(0);
    } else close();
  }, [si, slides.length, gi, groups.length, close]);
  const prev = useCallback(() => {
    if (si > 0) setSi(si - 1);
    else if (gi > 0) {
      setGi(gi - 1);
      setSi(0);
    } else progress.setValue(0);
  }, [si, gi, progress]);
  const nextGroup = useCallback(() => {
    if (gi < groups.length - 1) {
      setGi(gi + 1);
      setSi(0);
    } else close();
  }, [gi, groups.length, close]);
  const prevGroup = useCallback(() => {
    if (gi > 0) {
      setGi(gi - 1);
      setSi(0);
    }
  }, [gi]);

  // açılan kitap "izlendi" sayılır
  useEffect(() => {
    if (gid) markSeen(gid);
  }, [gid, markSeen]);

  // video sesi kitabın sesiyle çakışmasın: video sahnesinde kitap durur
  useEffect(() => {
    // hikâyenin sesi açıksa ya da video oynuyorsa kitabın sesi durur (iki ses karışmasın)
    if ((slide?.kind === 'video' || !muted) && audioPlaying) pauseAudio();
  }, [slide?.kind, audioPlaying, pauseAudio, muted]);

  // sahne değişince çubuk sıfırlanır
  useEffect(() => {
    progress.setValue(0);
  }, [gi, si, progress]);

  // zamanlayıcı (video dışındaki sahneler): durdurulunca kaldığı yerden devam eder
  const voice = book && slide && (slide.kind === 'hook' || slide.kind === 'inside') ? narrationFor(narration, slide.kind === 'hook' ? hookOfDay(book, uiLang).voice : book.id, uiLang, slide.kind) : null;
  const duration = slide ? slideDuration(slide, book, desc, voice?.sec) : 0;
  useStoryAudio({
    mood: moodFor(book),
    voiceUrl: voice?.url ?? null,
    slideKey: `${gid}-${si}`,
    groupKey: gid ?? '',
    active: !!slide && slide.kind !== 'video',
    paused,
    muted,
    popKey: slide?.kind === 'cta' ? `${gid}` : null,
  });
  const nextRef = useRef(next);
  useEffect(() => {
    nextRef.current = next;
  });
  useEffect(() => {
    if (!slide || slide.kind === 'video' || paused) {
      progress.stopAnimation();
      return;
    }
    let cancelled = false;
    progress.stopAnimation((v) => {
      if (cancelled) return;
      Animated.timing(progress, {
        toValue: 1,
        duration: duration * (1 - v),
        easing: Easing.linear,
        useNativeDriver: false,
      }).start(({ finished }) => {
        if (finished && !cancelled) nextRef.current();
      });
    });
    return () => {
      cancelled = true;
      progress.stopAnimation();
    };
  }, [gi, si, paused, slide, duration, progress]);

  // aşağı kaydır → kapat, yana kaydır → başka kitap
  const drag = useState(() => new Animated.Value(0))[0];
  const pan = useMemo(
    () =>
      PanResponder.create({
        onMoveShouldSetPanResponder: (_, g) => Math.abs(g.dy) > 14 || Math.abs(g.dx) > 18,
        onPanResponderGrant: () => setPaused(true),
        onPanResponderMove: (_, g) => {
          if (g.dy > 0 && Math.abs(g.dy) > Math.abs(g.dx)) drag.setValue(g.dy);
        },
        onPanResponderRelease: (_, g) => {
          setPaused(false);
          if (g.dy > 110 && Math.abs(g.dy) > Math.abs(g.dx)) {
            close();
            return;
          }
          Animated.spring(drag, { toValue: 0, useNativeDriver: true }).start();
          if (g.dx < -60 && Math.abs(g.dx) > Math.abs(g.dy)) nextGroup();
          else if (g.dx > 60 && Math.abs(g.dx) > Math.abs(g.dy)) prevGroup();
        },
        onPanResponderTerminate: () => {
          setPaused(false);
          Animated.spring(drag, { toValue: 0, useNativeDriver: true }).start();
        },
      }),
    [drag, close, nextGroup, prevGroup],
  );

  if (!slide) {
    return <View style={{ flex: 1, backgroundColor: colors.black }} />;
  }
  const title = book ? bookTitle(book, pickLang(book, uiLang)) : t('stories.introLabel' as TKey);
  // geniş ekranda (bilgisayar, tablet yatay) hikâye ortada dikey bir video gibi durur
  const wide = width > 640;
  const fh = wide ? height - 24 : height;
  const fw = wide ? Math.round(Math.min(width - 32, fh * (9 / 16))) : width;
  const top = wide ? 0 : insets.top;
  const bottom = wide ? 0 : insets.bottom;
  const backdrop = book ? artSource(book) : null;
  const showBar = !!book && slide.kind !== 'cta';
  const seed = gi * 10 + si;

  return (
    <View
      style={{
        flex: 1,
        backgroundColor: colors.black,
        alignItems: 'center',
        justifyContent: 'center',
      }}
    >
      <StatusBar hidden />
      {wide && (
        <>
          {backdrop && (
            <Image
              source={backdrop}
              blurRadius={40}
              resizeMode="cover"
              style={{
                position: 'absolute',
                top: 0,
                left: 0,
                width,
                height,
                opacity: 0.55,
              }}
            />
          )}
          <View
            style={{
              position: 'absolute',
              top: 0,
              left: 0,
              width,
              height,
              backgroundColor: 'rgba(0,0,0,0.55)',
            }}
          />
          {/* bilgisayarda yan oklar: önceki / sonraki kitap */}
          {gi > 0 && (
            <Pressable
              accessibilityRole="button"
              accessibilityLabel="‹"
              onPress={prevGroup}
              style={{
                position: 'absolute',
                left: width / 2 - fw / 2 - 64,
                width: 48,
                height: 48,
                borderRadius: 24,
                backgroundColor: 'rgba(255,255,255,0.14)',
                alignItems: 'center',
                justifyContent: 'center',
              }}
            >
              <Icon name="chevron-back" size={26} color={WHITE} />
            </Pressable>
          )}
          {gi < groups.length - 1 && (
            <Pressable
              accessibilityRole="button"
              accessibilityLabel="›"
              onPress={nextGroup}
              style={{
                position: 'absolute',
                right: width / 2 - fw / 2 - 64,
                width: 48,
                height: 48,
                borderRadius: 24,
                backgroundColor: 'rgba(255,255,255,0.14)',
                alignItems: 'center',
                justifyContent: 'center',
              }}
            >
              <Icon name="chevron-forward" size={26} color={WHITE} />
            </Pressable>
          )}
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={t('common.close')}
            onPress={close}
            style={{
              position: 'absolute',
              top: 20,
              right: 24,
              width: 44,
              height: 44,
              borderRadius: 22,
              backgroundColor: 'rgba(255,255,255,0.14)',
              alignItems: 'center',
              justifyContent: 'center',
            }}
          >
            <Icon name="close" size={26} color={WHITE} />
          </Pressable>
        </>
      )}
      <Frame.Provider value={{ w: fw, h: fh }}>
        <Animated.View
          {...pan.panHandlers}
          style={{
            width: fw,
            height: fh,
            backgroundColor: colors.black,
            transform: [
              { translateY: drag },
              {
                scale: drag.interpolate({
                  inputRange: [0, height],
                  outputRange: [1, 0.8],
                  extrapolate: 'clamp',
                }),
              },
            ],
            borderRadius: wide ? 22 : 18,
            overflow: 'hidden',
          }}
        >
          {/* sahne: her sahne farklı bir geçişle açılır */}
          <Enter
            key={`${gid}-${si}`}
            kind={SLIDE_ENTRIES[seed % SLIDE_ENTRIES.length]}
            style={{
              position: 'absolute',
              top: 0,
              left: 0,
              width: fw,
              height: fh,
            }}
          >
            {slide.kind === 'video' && <VideoSlide video={slide.video} paused={paused} onProgress={(f) => progress.setValue(f)} onEnd={() => nextRef.current()} />}
            {slide.kind === 'hook' && book && <HookSlide book={book} seed={seed} paused={paused} />}
            {slide.kind === 'inside' && book && <InsideSlide book={book} desc={desc} paused={paused} seed={seed} duration={duration} />}
            {slide.kind === 'cta' && book && <CtaSlide book={book} seed={seed} />}
            {slide.kind === 'intro' && <IntroSlide step={slide.step} />}
          </Enter>

          {/* dokunma katmanı: sol üçte bir geri, gerisi ileri; basılı tut durdur */}
          <Pressable
            accessibilityLabel={t('stories.hint' as TKey)}
            style={{
              position: 'absolute',
              top: 0,
              left: 0,
              width: fw,
              height: fh,
              zIndex: 1,
            }}
            delayLongPress={220}
            onLongPress={() => {
              heldRef.current = true;
              setPaused(true);
            }}
            onPressOut={() => {
              if (heldRef.current) {
                heldRef.current = false;
                setPaused(false);
              }
            }}
            onPress={(e) => {
              if (e.nativeEvent.locationX < fw / 3) prev();
              else next();
            }}
          />

          {slide.kind === 'cta' && book && <CtaButtons book={book} bottom={bottom + 40} />}
          {slide.kind === 'intro' && slide.step === 2 && (
            <View
              style={{
                position: 'absolute',
                left: 24,
                right: 24,
                bottom: bottom + 50,
                zIndex: 4,
              }}
            >
              <Pressable
                accessibilityRole="button"
                onPress={close}
                style={({ pressed }) => ({
                  height: 54,
                  borderRadius: 27,
                  backgroundColor: colors.accent,
                  alignItems: 'center',
                  justifyContent: 'center',
                  opacity: pressed ? 0.85 : 1,
                })}
              >
                <Text
                  style={{
                    fontFamily: fonts.bodySemi,
                    fontSize: 16,
                    color: colors.accentText,
                  }}
                >
                  {t('stories.introCta' as TKey)}
                </Text>
              </Pressable>
            </View>
          )}

          {/* üst: ilerleme çubukları + başlık */}
          <LinearGradient
            colors={['rgba(0,0,0,0.5)', 'rgba(0,0,0,0)']}
            style={{
              position: 'absolute',
              top: 0,
              left: 0,
              right: 0,
              height: top + 90,
            }}
            pointerEvents="none"
          />
          <View
            style={{
              position: 'absolute',
              top: top + 8,
              left: 10,
              right: 10,
              zIndex: 3,
            }}
            pointerEvents="box-none"
          >
            <View style={{ flexDirection: 'row', gap: 4 }} pointerEvents="none">
              {slides.map((_, i) => (
                <View
                  key={i}
                  style={{
                    flex: 1,
                    height: 3,
                    borderRadius: 2,
                    backgroundColor: 'rgba(255,255,255,0.3)',
                    overflow: 'hidden',
                  }}
                >
                  {i < si ? (
                    <View style={{ flex: 1, backgroundColor: WHITE }} />
                  ) : i === si ? (
                    <Animated.View
                      style={{
                        height: 3,
                        backgroundColor: WHITE,
                        width: progress.interpolate({
                          inputRange: [0, 1],
                          outputRange: ['0%', '100%'],
                        }),
                      }}
                    />
                  ) : null}
                </View>
              ))}
            </View>
            <View
              style={{
                flexDirection: 'row',
                alignItems: 'center',
                gap: 10,
                marginTop: 12,
              }}
            >
              <View
                style={{
                  width: 38,
                  height: 38,
                  borderRadius: 19,
                  overflow: 'hidden',
                  borderWidth: 2,
                  borderColor: colors.accent,
                  backgroundColor: book ? book.color : colors.wineHigh,
                  alignItems: 'center',
                  justifyContent: 'center',
                }}
              >
                {book && artSource(book) ? <Image source={artSource(book)!} style={{ width: 38, height: 38 }} resizeMode="cover" resizeMethod="resize" /> : <LiveOwl size={34} bob={false} />}
              </View>
              <View style={{ flex: 1 }} pointerEvents="none">
                <Text
                  numberOfLines={1}
                  style={{
                    fontFamily: fonts.bodySemi,
                    fontSize: 15,
                    color: WHITE,
                    ...shadowText,
                  }}
                >
                  {title}
                </Text>
                <Text
                  style={{
                    fontFamily: fonts.body,
                    fontSize: 12,
                    color: 'rgba(255,255,255,0.75)',
                    ...shadowText,
                  }}
                >
                  Fısıltı · {si + 1}/{slides.length}
                  {paused ? '  ❚❚' : ''}
                </Text>
              </View>
              {/* ses aç / kapat */}
              <Pressable
                accessibilityRole="button"
                accessibilityLabel={muted ? 'Ses aç' : 'Sesi kapat'}
                hitSlop={10}
                onPress={() => {
                  tap();
                  setMuted(!muted);
                }}
                onLongPress={() => setDbg((d) => !d)}
                delayLongPress={1500}
                style={{ width: 40, height: 40, borderRadius: 20, backgroundColor: 'rgba(0,0,0,0.35)', alignItems: 'center', justifyContent: 'center' }}
              >
                <Icon name={muted ? 'volume-mute' : 'volume-high'} size={20} color={WHITE} />
              </Pressable>
              <Pressable
                accessibilityRole="button"
                accessibilityLabel={t('common.close')}
                hitSlop={12}
                onPress={close}
                style={{
                  width: 40,
                  height: 40,
                  borderRadius: 20,
                  backgroundColor: 'rgba(0,0,0,0.35)',
                  alignItems: 'center',
                  justifyContent: 'center',
                }}
              >
                <Icon name="close" size={24} color={WHITE} />
              </Pressable>
            </View>
          </View>

          {/* alt: kitabın adı her sahnede görünür */}
          {showBar && book && (
            <Pressable
              accessibilityRole="button"
              onPress={() => {
                tap();
                router.replace(`/book/${book.id}`);
              }}
              style={{
                position: 'absolute',
                left: 14,
                right: 14,
                bottom: bottom + 18,
                zIndex: 3,
                flexDirection: 'row',
                alignItems: 'center',
                gap: 12,
                padding: 10,
                borderRadius: 18,
                backgroundColor: 'rgba(15,12,14,0.72)',
                borderWidth: 1,
                borderColor: 'rgba(255,255,255,0.12)',
              }}
            >
              <BookCover book={book} width={40} title={title} />
              <View style={{ flex: 1 }}>
                <Text
                  numberOfLines={1}
                  style={{
                    fontFamily: fonts.bodySemi,
                    fontSize: 15,
                    color: WHITE,
                  }}
                >
                  {title}
                </Text>
                <Text
                  numberOfLines={1}
                  style={{
                    fontFamily: fonts.body,
                    fontSize: 12.5,
                    color: 'rgba(255,255,255,0.7)',
                  }}
                >
                  {book.author}
                </Text>
              </View>
              <View
                style={{
                  flexDirection: 'row',
                  alignItems: 'center',
                  gap: 4,
                  paddingHorizontal: 12,
                  paddingVertical: 8,
                  borderRadius: 99,
                  backgroundColor: colors.accent,
                }}
              >
                <Text
                  style={{
                    fontFamily: fonts.bodySemi,
                    fontSize: 13,
                    color: colors.accentText,
                  }}
                >
                  {t('stories.open' as TKey)}
                </Text>
                <Icon name="chevron-forward" size={14} color={colors.accentText} />
              </View>
            </Pressable>
          )}
        </Animated.View>
      </Frame.Provider>
      {dbg && <VoiceDebugBox info={`dil=${uiLang} kitap=${book?.id ?? '-'} sahne=${slide?.kind ?? '-'} kayıt=${Object.keys(narration).length} ses=${voice ? 'var' : 'yok'} sessiz=${muted}`} url={voice?.url ?? null} onClose={() => setDbg(false)} />}
    </View>
  );
}

/** Seslendirme tanı kutusu (Android'de ses çıkmama sorununu bulmak için) */
function VoiceDebugBox({ info, url, onClose }: { info: string; url: string | null; onClose: () => void }) {
  const [, setTick] = useState(0);
  const [direct, setDirect] = useState('');
  const [list, setList] = useState('');
  // ses listesini (index.json) doğrudan indir: kaç kayıt var, hata var mı; ilk sesi doğrudan çal
  const testList = async () => {
    setList('indiriliyor…');
    try {
      const sb = supabase;
      if (!sb) return setList('supabase yok');
      const u = sb.storage.from('stories').getPublicUrl('narration/index.json').data.publicUrl;
      const r = await fetch(`${u}?t=${Date.now()}`);
      const txt = await r.text();
      let n = -1;
      let first = '';
      try {
        const j = JSON.parse(txt) as Record<string, unknown>;
        n = Object.keys(j).length;
        first = Object.keys(j)[0] ?? '';
        if (n > 0) useStories.setState({ narration: j as never });
      } catch (e) {
        setList(`HTTP ${r.status} · JSON hatası: ${String((e as Error)?.message ?? e).slice(0, 60)} · ${txt.slice(0, 60)}`);
        return;
      }
      const res = first ? playVoiceDirect(`${sb.storage.from('stories').getPublicUrl(`narration/${first}.mp3`).data.publicUrl}`) : 'kayıt yok';
      setList(`HTTP ${r.status} · ${n} kayıt · ilk: ${first} · çal: ${res}`);
    } catch (e) {
      setList(`hata: ${String((e as Error)?.message ?? e).slice(0, 120)}`);
    }
  };
  useEffect(() => {
    const id = setInterval(() => setTick((x) => x + 1), 500);
    return () => clearInterval(id);
  }, []);
  const d = voiceDebug;
  const line = (k: string, v: unknown) => `${k}: ${String(v)}`;
  return (
    <View style={{ position: 'absolute', left: 10, right: 10, top: 90, padding: 12, borderRadius: 12, backgroundColor: 'rgba(0,0,0,0.85)', gap: 3, zIndex: 99 }}>
      <Text style={{ color: '#ffd166', fontSize: 13, fontWeight: '700' }}>Ses tanı</Text>
      {[
        info,
        line('adres', d.url ? d.url.split('/narration/')[1] ?? d.url : 'yok'),
        line('oynatıcı', d.created),
        line('başlat denemesi', d.startCalls),
        line('engel', d.blocked || '-'),
        line('play çağrıldı', d.played),
        line('play hatası', d.playErr || '-'),
        line('yüklendi', d.loaded),
        line('çalıyor', d.playing),
        line('tamponda', d.buffering),
        line('durum', d.state || '-'),
        line('süre', `${d.t.toFixed(1)} / ${d.dur.toFixed(1)}`),
        line('güncelleme', d.updates),
        line('doğrudan', direct || '-'),
        line('liste', list || '-'),
      ].map((x, i) => (
        <Text key={i} selectable style={{ color: '#fff', fontSize: 12 }}>
          {x}
        </Text>
      ))}
      <View style={{ flexDirection: 'row', gap: 10, marginTop: 6 }}>
        <Pressable onPress={() => setDirect(url ? playVoiceDirect(url) : 'ses adresi yok')} style={{ paddingVertical: 8, paddingHorizontal: 12, borderRadius: 8, backgroundColor: '#3a86ff' }}>
          <Text style={{ color: '#fff', fontSize: 12, fontWeight: '700' }}>Doğrudan çal</Text>
        </Pressable>
        <Pressable onPress={testList} style={{ paddingVertical: 8, paddingHorizontal: 12, borderRadius: 8, backgroundColor: '#2a9d8f' }}>
          <Text style={{ color: '#fff', fontSize: 12, fontWeight: '700' }}>Listeyi test et</Text>
        </Pressable>
        <Pressable onPress={onClose} style={{ paddingVertical: 8, paddingHorizontal: 12, borderRadius: 8, backgroundColor: '#555' }}>
          <Text style={{ color: '#fff', fontSize: 12, fontWeight: '700' }}>Kapat</Text>
        </Pressable>
      </View>
    </View>
  );
}
