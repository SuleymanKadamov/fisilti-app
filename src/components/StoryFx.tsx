// Hikâye efektleri: her kitap kendi "videosu" gibi görünsün diye farklı hareketler.
// Parçacıklar (kar, yağmur, kıvılcım, ateş böceği, yıldız, toz, yaprak), sinema bantları, ışık sızıntısı,
// parlama, daktilo yazısı, kelime kelime beliren yazı, vurgu çizgisi ve sahne geçişleri.
// Hepsi yerel sürücüde (useNativeDriver) çalışır; telefonu yormaz. "Hareketi azalt" açıksa sade kalır.
import { LinearGradient } from 'expo-linear-gradient';
import React, { useEffect, useMemo, useState } from 'react';
import { Animated, Easing, Text, type TextStyle, View, type ViewStyle } from 'react-native';
import type { Book } from '@/data/books';
import { useReduceMotion } from '@/lib/motion';

export function hash(s: string) {
  let h = 0;
  for (let i = 0; i < s.length; i++) h = (h * 31 + s.charCodeAt(i)) | 0;
  return Math.abs(h);
}

// küçük, kararlı rastgele sayı üreticisi (aynı tohum → aynı sahne)
function rng(seed: number) {
  let x = seed || 1;
  return () => {
    x = (x * 16807) % 2147483647;
    return (x % 10000) / 10000;
  };
}

export type ParticleKind = 'snow' | 'rain' | 'embers' | 'fireflies' | 'stars' | 'dust' | 'petals';

/** Kitabın türüne uygun parçacık */
export function particleFor(book: Book): ParticleKind {
  const c = book.categories;
  if (c.includes('polisiye')) return 'rain';
  if (c.includes('fantastik') || c.includes('tarih')) return 'embers';
  if (c.includes('siir') || c.includes('oyku')) return 'fireflies';
  if (c.includes('bilimkurgu') || c.includes('felsefe')) return 'stars';
  if (c.includes('tiyatro')) return 'dust';
  return hash(book.id) % 2 ? 'snow' : 'petals';
}

function Particle({ kind, w, h, r, i }: { kind: ParticleKind; w: number; h: number; r: () => number; i: number }) {
  const t = useState(() => new Animated.Value(0))[0];
  const p = useMemo(() => {
    const size = kind === 'rain' ? 1.5 : kind === 'stars' ? 1.5 + r() * 2.5 : kind === 'petals' ? 7 + r() * 6 : kind === 'fireflies' ? 3 + r() * 3 : 2 + r() * 4;
    const dur = kind === 'rain' ? 700 + r() * 500 : kind === 'stars' ? 1600 + r() * 2400 : kind === 'fireflies' ? 2600 + r() * 2600 : 5000 + r() * 6000;
    return {
      x: r() * w,
      y: r() * h,
      size,
      dur,
      delay: r() * dur,
      drift: (r() - 0.5) * 80,
      len: 14 + r() * 18,
    };
  }, [kind, w, h, r]);
  useEffect(() => {
    const loopy = kind === 'stars' || kind === 'fireflies';
    const a = Animated.loop(
      loopy
        ? Animated.sequence([
            Animated.timing(t, {
              toValue: 1,
              duration: p.dur / 2,
              easing: Easing.inOut(Easing.sin),
              useNativeDriver: true,
            }),
            Animated.timing(t, {
              toValue: 0,
              duration: p.dur / 2,
              easing: Easing.inOut(Easing.sin),
              useNativeDriver: true,
            }),
          ])
        : Animated.timing(t, {
            toValue: 1,
            duration: p.dur,
            easing: Easing.linear,
            useNativeDriver: true,
          }),
    );
    const id = setTimeout(() => a.start(), p.delay);
    return () => {
      clearTimeout(id);
      a.stop();
    };
  }, [t, p, kind]);

  const base: ViewStyle = { position: 'absolute', left: p.x, top: 0 };
  switch (kind) {
    case 'rain':
      return (
        <Animated.View
          style={[
            base,
            {
              width: p.size,
              height: p.len,
              borderRadius: 1,
              backgroundColor: 'rgba(190,210,255,0.45)',
              transform: [
                {
                  translateY: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [-40, h + 40],
                  }),
                },
                {
                  translateX: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [0, -30],
                  }),
                },
                { rotate: '12deg' },
              ],
            },
          ]}
        />
      );
    case 'embers':
      return (
        <Animated.View
          style={[
            base,
            {
              width: p.size,
              height: p.size,
              borderRadius: p.size,
              backgroundColor: i % 3 ? '#FFB45A' : '#FF7A3D',
              opacity: t.interpolate({
                inputRange: [0, 0.2, 0.8, 1],
                outputRange: [0, 0.95, 0.7, 0],
              }),
              transform: [
                {
                  translateY: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [h + 20, h * 0.15],
                  }),
                },
                {
                  translateX: t.interpolate({
                    inputRange: [0, 0.5, 1],
                    outputRange: [0, p.drift, p.drift * 0.4],
                  }),
                },
              ],
            },
          ]}
        />
      );
    case 'fireflies':
      return (
        <Animated.View
          style={[
            base,
            {
              top: p.y,
              width: p.size,
              height: p.size,
              borderRadius: p.size,
              backgroundColor: '#F6F08A',
              shadowColor: '#F6F08A',
              shadowOpacity: 1,
              shadowRadius: 6,
              opacity: t.interpolate({
                inputRange: [0, 1],
                outputRange: [0.1, 1],
              }),
              transform: [
                {
                  translateX: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [0, p.drift * 0.5],
                  }),
                },
                {
                  translateY: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [0, -20],
                  }),
                },
              ],
            },
          ]}
        />
      );
    case 'stars':
      return (
        <Animated.View
          style={[
            base,
            {
              top: p.y * 0.7,
              width: p.size,
              height: p.size,
              borderRadius: p.size,
              backgroundColor: '#FFFFFF',
              opacity: t.interpolate({
                inputRange: [0, 1],
                outputRange: [0.15, 1],
              }),
              transform: [
                {
                  scale: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [0.6, 1.3],
                  }),
                },
              ],
            },
          ]}
        />
      );
    case 'petals':
      return (
        <Animated.View
          style={[
            base,
            {
              width: p.size,
              height: p.size * 0.6,
              borderTopLeftRadius: p.size,
              borderBottomRightRadius: p.size,
              backgroundColor: i % 2 ? 'rgba(255,170,190,0.8)' : 'rgba(255,215,225,0.75)',
              transform: [
                {
                  translateY: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [-30, h + 30],
                  }),
                },
                {
                  translateX: t.interpolate({
                    inputRange: [0, 0.33, 0.66, 1],
                    outputRange: [0, p.drift, -p.drift * 0.5, p.drift * 0.8],
                  }),
                },
                {
                  rotate: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: ['0deg', `${200 + i * 40}deg`],
                  }),
                },
              ],
            },
          ]}
        />
      );
    case 'dust':
      return (
        <Animated.View
          style={[
            base,
            {
              top: p.y,
              width: p.size * 0.7,
              height: p.size * 0.7,
              borderRadius: p.size,
              backgroundColor: 'rgba(255,240,210,0.55)',
              opacity: t.interpolate({
                inputRange: [0, 0.5, 1],
                outputRange: [0, 0.8, 0],
              }),
              transform: [
                {
                  translateY: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [0, -60],
                  }),
                },
                {
                  translateX: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [0, p.drift],
                  }),
                },
              ],
            },
          ]}
        />
      );
    default: // snow
      return (
        <Animated.View
          style={[
            base,
            {
              width: p.size,
              height: p.size,
              borderRadius: p.size,
              backgroundColor: 'rgba(255,255,255,0.85)',
              transform: [
                {
                  translateY: t.interpolate({
                    inputRange: [0, 1],
                    outputRange: [-20, h + 20],
                  }),
                },
                {
                  translateX: t.interpolate({
                    inputRange: [0, 0.5, 1],
                    outputRange: [0, p.drift, 0],
                  }),
                },
              ],
            },
          ]}
        />
      );
  }
}

export function Particles({ kind, w, h, seed = 1, count }: { kind: ParticleKind; w: number; h: number; seed?: number; count?: number }) {
  const reduce = useReduceMotion();
  const n = count ?? (kind === 'rain' ? 34 : kind === 'stars' ? 26 : kind === 'fireflies' ? 14 : 18);
  const r = useMemo(() => rng(seed * 7919 + kind.length), [seed, kind]);
  if (reduce || !w || !h) return null;
  return (
    <View
      pointerEvents="none"
      style={{
        position: 'absolute',
        top: 0,
        left: 0,
        width: w,
        height: h,
        overflow: 'hidden',
      }}
    >
      {Array.from({ length: n }, (_, i) => (
        <Particle key={i} kind={kind} w={w} h={h} r={r} i={i} />
      ))}
    </View>
  );
}

/** Sinema bantları: üstten ve alttan siyah şeritler kayarak gelir */
export function Letterbox({ h }: { h: number }) {
  const v = useState(() => new Animated.Value(0))[0];
  useEffect(() => {
    Animated.timing(v, {
      toValue: 1,
      duration: 900,
      easing: Easing.out(Easing.cubic),
      useNativeDriver: true,
    }).start();
  }, [v]);
  const bar = h * 0.11;
  return (
    <>
      <Animated.View
        pointerEvents="none"
        style={{
          position: 'absolute',
          top: 0,
          left: 0,
          right: 0,
          height: bar,
          backgroundColor: '#000',
          transform: [
            {
              translateY: v.interpolate({
                inputRange: [0, 1],
                outputRange: [-bar, 0],
              }),
            },
          ],
        }}
      />
      <Animated.View
        pointerEvents="none"
        style={{
          position: 'absolute',
          bottom: 0,
          left: 0,
          right: 0,
          height: bar,
          backgroundColor: '#000',
          transform: [
            {
              translateY: v.interpolate({
                inputRange: [0, 1],
                outputRange: [bar, 0],
              }),
            },
          ],
        }}
      />
    </>
  );
}

/** Işık sızıntısı: ekranın üstünden sıcak bir ışık süzülür (film efekti) */
export function LightLeak({ w, h, color = '#FF9A4A' }: { w: number; h: number; color?: string }) {
  const v = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    if (reduce) return;
    const a = Animated.loop(
      Animated.sequence([
        Animated.timing(v, {
          toValue: 1,
          duration: 5200,
          easing: Easing.inOut(Easing.sin),
          useNativeDriver: true,
        }),
        Animated.timing(v, {
          toValue: 0,
          duration: 5200,
          easing: Easing.inOut(Easing.sin),
          useNativeDriver: true,
        }),
      ]),
    );
    a.start();
    return () => a.stop();
  }, [v, reduce]);
  return (
    <Animated.View
      pointerEvents="none"
      style={{
        position: 'absolute',
        top: -h * 0.2,
        left: -w * 0.3,
        width: w * 0.9,
        height: h * 0.7,
        borderRadius: w,
        backgroundColor: color,
        opacity: v.interpolate({
          inputRange: [0, 1],
          outputRange: [0.08, 0.26],
        }),
        transform: [
          {
            translateX: v.interpolate({
              inputRange: [0, 1],
              outputRange: [0, w * 0.6],
            }),
          },
          {
            scale: v.interpolate({
              inputRange: [0, 1],
              outputRange: [1, 1.25],
            }),
          },
        ],
      }}
    />
  );
}

/** Parlama: çocuğun üstünden eğik bir ışık şeridi geçer (kapakta) */
export function ShineSweep({ width, height, children, every = 2600 }: { width: number; height: number; children: React.ReactNode; every?: number }) {
  const v = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    if (reduce) return;
    const a = Animated.loop(
      Animated.sequence([
        Animated.delay(700),
        Animated.timing(v, {
          toValue: 1,
          duration: 900,
          easing: Easing.inOut(Easing.quad),
          useNativeDriver: true,
        }),
        Animated.delay(every),
        Animated.timing(v, { toValue: 0, duration: 0, useNativeDriver: true }),
      ]),
    );
    a.start();
    return () => a.stop();
  }, [v, every, reduce]);
  return (
    <View style={{ width, height }}>
      {children}
      <View
        pointerEvents="none"
        style={{
          position: 'absolute',
          top: 0,
          left: 0,
          width,
          height,
          overflow: 'hidden',
          borderRadius: 6,
        }}
      >
        <Animated.View
          style={{
            position: 'absolute',
            top: -height * 0.2,
            width: width * 0.35,
            height: height * 1.4,
            transform: [
              {
                translateX: v.interpolate({
                  inputRange: [0, 1],
                  outputRange: [-width * 0.6, width * 1.3],
                }),
              },
              { rotate: '18deg' },
            ],
          }}
        >
          <LinearGradient colors={['rgba(255,255,255,0)', 'rgba(255,255,255,0.45)', 'rgba(255,255,255,0)']} start={{ x: 0, y: 0.5 }} end={{ x: 1, y: 0.5 }} style={{ flex: 1 }} />
        </Animated.View>
      </View>
    </View>
  );
}

/** Daktilo: harf harf yazılır, sonunda yanıp sönen imleç */
export function Typewriter({ text, style, speed = 42, delay = 0, paused = false }: { text: string; style: TextStyle; speed?: number; delay?: number; paused?: boolean }) {
  const reduce = useReduceMotion();
  const [n, setN] = useState(reduce ? text.length : 0);
  const [started, setStarted] = useState(delay === 0);
  const cursor = useState(() => new Animated.Value(1))[0];
  useEffect(() => {
    if (started) return;
    const id = setTimeout(() => setStarted(true), delay);
    return () => clearTimeout(id);
  }, [delay, started]);
  useEffect(() => {
    if (!started || paused || n >= text.length) return;
    const id = setTimeout(() => setN((x) => Math.min(text.length, x + 1)), speed);
    return () => clearTimeout(id);
  }, [started, paused, n, text.length, speed]);
  useEffect(() => {
    const a = Animated.loop(
      Animated.sequence([
        Animated.timing(cursor, {
          toValue: 0,
          duration: 420,
          useNativeDriver: true,
        }),
        Animated.timing(cursor, {
          toValue: 1,
          duration: 420,
          useNativeDriver: true,
        }),
      ]),
    );
    a.start();
    return () => a.stop();
  }, [cursor]);
  return (
    <View style={{ flexDirection: 'row', flexWrap: 'wrap', alignItems: 'flex-end' }}>
      <Text style={style}>
        {text.slice(0, n)}
        <Text style={{ color: 'transparent' }}>{text.slice(n)}</Text>
      </Text>
      {n < text.length || !reduce ? (
        <Animated.View
          style={{
            position: 'absolute',
            right: -4,
            bottom: 6,
            width: 3,
            height: (style.fontSize ?? 20) * 1.05,
            backgroundColor: (style.color as string) ?? '#fff',
            opacity: cursor,
          }}
        />
      ) : null}
    </View>
  );
}

/** Kelimeler tek tek, yaylanarak belirir */
export function WordPop({ text, style, delay = 0, stagger = 110, align = 'left' }: { text: string; style: TextStyle; delay?: number; stagger?: number; align?: 'left' | 'center' }) {
  const words = useMemo(() => text.split(' '), [text]);
  return (
    <View
      style={{
        flexDirection: 'row',
        flexWrap: 'wrap',
        justifyContent: align === 'center' ? 'center' : 'flex-start',
      }}
    >
      {words.map((w, i) => (
        <PopWord key={`${i}-${w}`} delay={delay + i * stagger} style={style}>
          {w + (i < words.length - 1 ? ' ' : '')}
        </PopWord>
      ))}
    </View>
  );
}
function PopWord({ delay, style, children }: { delay: number; style: TextStyle; children: string }) {
  const v = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    if (reduce) {
      v.setValue(1);
      return;
    }
    const a = Animated.spring(v, {
      toValue: 1,
      delay,
      friction: 5,
      tension: 120,
      useNativeDriver: true,
    });
    a.start();
    return () => a.stop();
  }, [v, delay, reduce]);
  return (
    <Animated.Text
      style={[
        style,
        {
          opacity: v,
          transform: [
            {
              scale: v.interpolate({
                inputRange: [0, 1],
                outputRange: [0.4, 1],
              }),
            },
            {
              translateY: v.interpolate({
                inputRange: [0, 1],
                outputRange: [14, 0],
              }),
            },
          ],
        },
      ]}
    >
      {children}
    </Animated.Text>
  );
}

/** Vurgu şeridi: yazının arkasından soldan sağa uzanan renkli bant */
export function Highlight({ children, color, delay = 0 }: { children: React.ReactNode; color: string; delay?: number }) {
  const v = useState(() => new Animated.Value(0))[0];
  const [w, setW] = useState(0);
  useEffect(() => {
    if (!w) return;
    const a = Animated.timing(v, {
      toValue: 1,
      duration: 650,
      delay,
      easing: Easing.out(Easing.cubic),
      useNativeDriver: true,
    });
    a.start();
    return () => a.stop();
  }, [v, w, delay]);
  return (
    <View onLayout={(e) => setW(e.nativeEvent.layout.width)} style={{ alignSelf: 'flex-start' }}>
      <View
        pointerEvents="none"
        style={{
          position: 'absolute',
          left: -6,
          right: -6,
          top: '42%',
          bottom: '4%',
          overflow: 'hidden',
          borderRadius: 4,
        }}
      >
        <Animated.View
          style={{
            flex: 1,
            backgroundColor: color,
            transform: [
              {
                translateX: v.interpolate({
                  inputRange: [0, 1],
                  outputRange: [-(w + 12), 0],
                }),
              },
            ],
          }}
        />
      </View>
      {children}
    </View>
  );
}

export type Entry = 'fade' | 'zoom' | 'slideUp' | 'slideLeft' | 'flip' | 'drop';
const ENTRIES: Entry[] = ['fade', 'zoom', 'slideUp', 'slideLeft', 'flip', 'drop'];
export const entryFor = (seed: number) => ENTRIES[seed % ENTRIES.length];

/** Sahne geçişi: her sahne farklı bir hareketle açılır */
export function Enter({ kind, children, style, delay = 0 }: { kind: Entry; children: React.ReactNode; style?: ViewStyle; delay?: number }) {
  const v = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    const a =
      kind === 'drop' || kind === 'flip'
        ? Animated.spring(v, {
            toValue: 1,
            delay,
            friction: 6,
            tension: 60,
            useNativeDriver: true,
          })
        : Animated.timing(v, {
            toValue: 1,
            duration: reduce ? 1 : 520,
            delay,
            easing: Easing.out(Easing.cubic),
            useNativeDriver: true,
          });
    a.start();
    return () => a.stop();
  }, [v, kind, delay, reduce]);
  const tf: ViewStyle['transform'] =
    kind === 'zoom'
      ? [
          {
            scale: v.interpolate({
              inputRange: [0, 1],
              outputRange: [1.18, 1],
            }),
          },
        ]
      : kind === 'slideUp'
        ? [
            {
              translateY: v.interpolate({
                inputRange: [0, 1],
                outputRange: [80, 0],
              }),
            },
          ]
        : kind === 'slideLeft'
          ? [
              {
                translateX: v.interpolate({
                  inputRange: [0, 1],
                  outputRange: [90, 0],
                }),
              },
            ]
          : kind === 'flip'
            ? [
                { perspective: 900 },
                {
                  rotateY: v.interpolate({
                    inputRange: [0, 1],
                    outputRange: ['70deg', '0deg'],
                  }),
                },
              ]
            : kind === 'drop'
              ? [
                  {
                    translateY: v.interpolate({
                      inputRange: [0, 1],
                      outputRange: [-260, 0],
                    }),
                  },
                  {
                    rotate: v.interpolate({
                      inputRange: [0, 1],
                      outputRange: ['-8deg', '0deg'],
                    }),
                  },
                ]
              : [];
  return (
    <Animated.View
      style={[
        style,
        {
          opacity: v.interpolate({
            inputRange: [0, 0.4, 1],
            outputRange: [0, 1, 1],
          }),
          transform: tf,
        },
      ]}
    >
      {children}
    </Animated.View>
  );
}
