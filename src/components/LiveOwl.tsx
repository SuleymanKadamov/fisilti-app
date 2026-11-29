// Mimikli baykuş (Bilge): göz kırpar, etrafına bakar, konuşurken gagası oynar; sevinir, âşık olur, kahkaha atar,
// üzülür (gözyaşı), şaşırır (!), düşünür (?), havalı (gözlük), kızar, uyuklar (Zzz).
// Hikâyelerde anlatıcı olarak, ana sayfada ve çocuk kartında kullanılır. "Hareketi azalt" açıksa sabit durur.
import React, { useEffect, useId, useState } from 'react';
import { Animated, Easing, Text, View } from 'react-native';
import Svg, { Circle, Defs, Ellipse, G, LinearGradient, Path, RadialGradient, Rect, Stop } from 'react-native-svg';
import { useReduceMotion, useScreenActive } from '@/lib/motion';

export type OwlMood = 'idle' | 'talk' | 'happy' | 'surprised' | 'wink' | 'sleepy' | 'love' | 'laugh' | 'sad' | 'shock' | 'think' | 'cool' | 'angry' | 'wave' | 'celebrate' | 'reading';
export const OWL_MOODS: OwlMood[] = ['wave', 'happy', 'celebrate', 'love', 'laugh', 'wink', 'surprised', 'shock', 'think', 'reading', 'cool', 'sad', 'angry', 'sleepy'];

const NO_BLINK: OwlMood[] = ['sleepy', 'happy', 'laugh', 'love', 'cool', 'celebrate'];

function heart(cx: number, cy: number, r: number) {
  return `M${cx} ${cy + r * 0.9} C${cx - r * 1.6} ${cy - r * 0.2} ${cx - r * 0.7} ${cy - r * 1.3} ${cx} ${cy - r * 0.45} C${cx + r * 0.7} ${cy - r * 1.3} ${cx + r * 1.6} ${cy - r * 0.2} ${cx} ${cy + r * 0.9} Z`;
}

const AEllipse = Animated.createAnimatedComponent(Ellipse);
const ACircle = Animated.createAnimatedComponent(Circle);

const BODY = '#8A5A2B';

export function LiveOwl({ size = 80, mood = 'idle', bob = true, still = false, cap = true }: { size?: number; mood?: OwlMood; bob?: boolean; still?: boolean; cap?: boolean }) {
  const uid = useId().replace(/[^a-zA-Z0-9]/g, '');
  // still: tamamen sabit (ana sayfadaki küçük halkada; ekranı yormasın)
  const onScreen = useScreenActive(); // başka sekmedeyken dur
  const reduce = useReduceMotion() || still || !onScreen;
  const lid = useState(() => new Animated.Value(0))[0]; // 0 açık → 1 kapalı
  const look = useState(() => new Animated.Value(0))[0]; // -1 sol … 1 sağ
  const lookY = useState(() => new Animated.Value(0))[0];
  const mouth = useState(() => new Animated.Value(0))[0]; // gaga açıklığı
  const float = useState(() => new Animated.Value(0))[0]; // yukarı-aşağı süzülme
  const wing = useState(() => new Animated.Value(0))[0]; // kanat çırpma (sevinç)
  const fx = useState(() => new Animated.Value(0))[0]; // uçuşan işaretler (kalp, Z, ?, !, gözyaşı)
  const shake = useState(() => new Animated.Value(0))[0]; // kahkaha / öfke titremesi
  const jump = useState(() => new Animated.Value(0))[0]; // kutlamada zıplama

  // göz kırpma: 2,5–5 saniyede bir, ara sıra çift kırpma
  useEffect(() => {
    if (reduce || NO_BLINK.includes(mood)) return;
    let alive = true;
    let timer: ReturnType<typeof setTimeout>;
    const blink = () => {
      if (!alive) return;
      const twice = Math.random() < 0.25;
      const one = Animated.sequence([
        Animated.timing(lid, { toValue: 1, duration: 70, useNativeDriver: false }),
        Animated.timing(lid, { toValue: 0, duration: 110, useNativeDriver: false }),
      ]);
      Animated.sequence(twice ? [one, Animated.delay(90), one] : [one]).start(() => {
        timer = setTimeout(blink, 2500 + Math.random() * 2500);
      });
    };
    timer = setTimeout(blink, 900 + Math.random() * 1500);
    return () => {
      alive = false;
      clearTimeout(timer);
    };
  }, [reduce, mood, lid]);

  // etrafına bakma: ara sıra sağa/sola/aşağı göz atar
  useEffect(() => {
    // okurken gözler satırlarda soldan sağa gezer, ara sıra başını kaldırıp bakar
    if (mood === 'reading') {
      if (reduce) {
        lookY.setValue(0.8);
        return;
      }
      const line = Animated.sequence([
        Animated.timing(look, { toValue: -0.7, duration: 200, useNativeDriver: false }),
        Animated.timing(look, { toValue: 0.7, duration: 1500, easing: Easing.linear, useNativeDriver: false }),
      ]);
      const a = Animated.loop(
        Animated.sequence([
          Animated.timing(lookY, { toValue: 0.8, duration: 250, useNativeDriver: false }),
          line,
          line,
          line,
          Animated.parallel([Animated.timing(lookY, { toValue: -0.1, duration: 300, useNativeDriver: false }), Animated.timing(look, { toValue: 0, duration: 300, useNativeDriver: false })]),
          Animated.delay(1100),
        ]),
      );
      a.start();
      return () => a.stop();
    }
    // düşünürken yukarı-sağa, üzgünken aşağı bakar
    if (mood === 'think' || mood === 'sad') {
      Animated.parallel([
        Animated.timing(look, { toValue: mood === 'think' ? 0.8 : -0.2, duration: 300, useNativeDriver: false }),
        Animated.timing(lookY, { toValue: mood === 'think' ? -0.8 : 0.9, duration: 300, useNativeDriver: false }),
      ]).start();
      return;
    }
    if (reduce || mood === 'sleepy') return;
    let alive = true;
    let timer: ReturnType<typeof setTimeout>;
    const glance = () => {
      if (!alive) return;
      const x = mood === 'talk' ? (Math.random() - 0.5) * 0.8 : [-1, 1, 0, 0.6, -0.6][Math.floor(Math.random() * 5)];
      const y = Math.random() < 0.3 ? 0.6 : 0;
      Animated.parallel([
        Animated.timing(look, { toValue: x, duration: 260, easing: Easing.out(Easing.quad), useNativeDriver: false }),
        Animated.timing(lookY, { toValue: y, duration: 260, easing: Easing.out(Easing.quad), useNativeDriver: false }),
      ]).start(() => {
        timer = setTimeout(glance, 1400 + Math.random() * 2200);
      });
    };
    timer = setTimeout(glance, 1200);
    return () => {
      alive = false;
      clearTimeout(timer);
    };
  }, [reduce, mood, look, lookY]);

  // konuşma: gaga düzensiz aralıklarla açılıp kapanır (heceler gibi)
  useEffect(() => {
    if (reduce || mood !== 'talk') {
      mouth.setValue(mood === 'surprised' || mood === 'shock' || mood === 'laugh' ? 1 : 0);
      return;
    }
    let alive = true;
    let timer: ReturnType<typeof setTimeout>;
    const syllable = () => {
      if (!alive) return;
      const pause = Math.random() < 0.15;
      Animated.sequence([
        Animated.timing(mouth, { toValue: pause ? 0 : 0.5 + Math.random() * 0.5, duration: 90, useNativeDriver: false }),
        Animated.timing(mouth, { toValue: 0.05, duration: 110, useNativeDriver: false }),
      ]).start(() => {
        timer = setTimeout(syllable, pause ? 420 : 40 + Math.random() * 120);
      });
    };
    syllable();
    return () => {
      alive = false;
      clearTimeout(timer);
      mouth.setValue(0);
    };
  }, [reduce, mood, mouth]);

  // süzülme ve sevinçte kanat çırpma (yerel sürücüde, ekranı yormaz)
  useEffect(() => {
    if (reduce || !bob) return;
    const fl = Animated.loop(
      Animated.sequence([
        Animated.timing(float, { toValue: 1, duration: 1400, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
        Animated.timing(float, { toValue: 0, duration: 1400, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
      ]),
    );
    fl.start();
    return () => fl.stop();
  }, [reduce, bob, float]);
  useEffect(() => {
    if (reduce || !['happy', 'laugh', 'love', 'celebrate', 'wave'].includes(mood)) {
      wing.setValue(0);
      return;
    }
    if (mood === 'wave') {
      // el sallama: sağ kanat üç kez sallanır, biraz dinlenir
      const wv = Animated.loop(
        Animated.sequence([
          ...[0, 1, 2].flatMap(() => [Animated.timing(wing, { toValue: 1, duration: 170, useNativeDriver: true }), Animated.timing(wing, { toValue: 0.45, duration: 170, useNativeDriver: true })]),
          Animated.timing(wing, { toValue: 0, duration: 200, useNativeDriver: true }),
          Animated.delay(1400),
        ]),
      );
      wv.start();
      return () => wv.stop();
    }
    const w = Animated.loop(
      Animated.sequence([
        Animated.timing(wing, { toValue: 1, duration: 180, useNativeDriver: true }),
        Animated.timing(wing, { toValue: 0, duration: 180, useNativeDriver: true }),
        Animated.delay(500),
      ]),
    );
    w.start();
    return () => w.stop();
  }, [reduce, mood, wing]);

  useEffect(() => {
    if (reduce) return;
    fx.setValue(0);
    const a = Animated.loop(Animated.timing(fx, { toValue: 1, duration: mood === 'sad' ? 1500 : 1700, easing: Easing.out(Easing.quad), useNativeDriver: true }));
    a.start();
    return () => a.stop();
  }, [reduce, mood, fx]);
  useEffect(() => {
    if (reduce || (mood !== 'laugh' && mood !== 'angry')) {
      shake.setValue(0);
      return;
    }
    const sp = mood === 'laugh' ? 90 : 60;
    const a = Animated.loop(
      Animated.sequence([
        Animated.timing(shake, { toValue: 1, duration: sp, useNativeDriver: true }),
        Animated.timing(shake, { toValue: -1, duration: sp * 2, useNativeDriver: true }),
        Animated.timing(shake, { toValue: 0, duration: sp, useNativeDriver: true }),
        Animated.delay(mood === 'laugh' ? 120 : 700),
      ]),
    );
    a.start();
    return () => a.stop();
  }, [reduce, mood, shake]);

  useEffect(() => {
    if (reduce || mood !== 'celebrate') {
      jump.setValue(0);
      return;
    }
    const a = Animated.loop(
      Animated.sequence([
        Animated.timing(jump, { toValue: 1, duration: 260, easing: Easing.out(Easing.quad), useNativeDriver: true }),
        Animated.timing(jump, { toValue: 0, duration: 300, easing: Easing.bounce, useNativeDriver: true }),
        Animated.delay(250),
      ]),
    );
    a.start();
    return () => a.stop();
  }, [reduce, mood, jump]);

  const px = look.interpolate({ inputRange: [-1, 1], outputRange: [-4, 4] });
  const py = lookY.interpolate({ inputRange: [-1, 1], outputRange: [-3, 3] });
  const leftX = Animated.add(38, px);
  const rightX = Animated.add(62, px);
  const eyeY = Animated.add(49, py);
  const shineL = Animated.add(40, px);
  const shineR = Animated.add(64, px);
  const shineY = Animated.add(46, py);
  const lidRy = lid.interpolate({ inputRange: [0, 1], outputRange: [0, 13.5] });
  const lidCy = lid.interpolate({ inputRange: [0, 1], outputRange: [35, 48] });
  const mouthRy = mouth.interpolate({ inputRange: [0, 1], outputRange: [0, 4.5] });
  const pupil = mood === 'surprised' ? 4 : mood === 'shock' ? 3 : 6;
  const eyeR = mood === 'shock' ? 14.5 : 13;
  const rosy = mood === 'happy' || mood === 'talk' || mood === 'love' || mood === 'laugh' ? 0.75 : mood === 'angry' ? 0.95 : 0.35;
  const winkRight = mood === 'wink';

  return (
    <Animated.View
      style={{
        width: size,
        height: size,
        transform: [
          { translateY: Animated.add(float.interpolate({ inputRange: [0, 1], outputRange: [0, -size * 0.05] }), jump.interpolate({ inputRange: [0, 1], outputRange: [0, -size * 0.16] })) },
          { translateX: shake.interpolate({ inputRange: [-1, 1], outputRange: [mood === 'angry' ? -size * 0.03 : 0, mood === 'angry' ? size * 0.03 : 0] }) },
          { rotate: mood === 'laugh' ? shake.interpolate({ inputRange: [-1, 1], outputRange: ['-6deg', '6deg'] }) : mood === 'cool' ? '-6deg' : float.interpolate({ inputRange: [0, 1], outputRange: ['-2deg', '2deg'] }) },
        ],
      }}
    >
      {/* kanatlar (sevinçte çırpar) */}
      <Animated.View
        pointerEvents="none"
        style={{ position: 'absolute', left: size * 0.06, top: size * 0.5, width: size * 0.2, height: size * 0.32, borderRadius: size * 0.1, backgroundColor: '#6E4520', transform: [{ rotate: mood === 'wave' ? '15deg' : wing.interpolate({ inputRange: [0, 1], outputRange: ['15deg', '55deg'] }) }] }}
      />
      <Animated.View
        pointerEvents="none"
        style={{ position: 'absolute', right: size * 0.06, top: size * 0.5, width: size * 0.2, height: size * 0.32, borderRadius: size * 0.1, backgroundColor: '#6E4520', transform: mood === 'wave' ? [{ translateY: -size * 0.12 }, { rotate: wing.interpolate({ inputRange: [0, 1], outputRange: ['-20deg', '-150deg'] }) }] : [{ rotate: wing.interpolate({ inputRange: [0, 1], outputRange: ['-15deg', '-55deg'] }) }] }}
      />
      <Svg width={size} height={size} viewBox="0 0 100 100">
        <Defs>
          {/* ışık sol üstten: gövdeye hacim veren gölgelendirme (3B görünüm) */}
          <RadialGradient id={`b${uid}`} cx="0.38" cy="0.3" r="0.75">
            <Stop offset="0" stopColor="#B98652" />
            <Stop offset="0.6" stopColor={BODY} />
            <Stop offset="1" stopColor="#5C3818" />
          </RadialGradient>
          <RadialGradient id={`y${uid}`} cx="0.45" cy="0.3" r="0.7">
            <Stop offset="0" stopColor="#FFF4DF" />
            <Stop offset="1" stopColor="#E2BC86" />
          </RadialGradient>
          <RadialGradient id={`e${uid}`} cx="0.4" cy="0.35" r="0.7">
            <Stop offset="0" stopColor="#FFFFFF" />
            <Stop offset="1" stopColor="#E3E3E8" />
          </RadialGradient>
          <LinearGradient id={`n${uid}`} x1="0" y1="0" x2="0" y2="1">
            <Stop offset="0" stopColor="#FFB04A" />
            <Stop offset="1" stopColor="#E0761C" />
          </LinearGradient>
        </Defs>
        <Ellipse cx={50} cy={92} rx={22} ry={3.5} fill="#000000" opacity={0.18} />
        <Ellipse cx={50} cy={58} rx={34} ry={32} fill={`url(#b${uid})`} />
        <Path d="M22 34 L30 14 L42 30 Z" fill={BODY} />
        <Path d="M78 34 L70 14 L58 30 Z" fill={BODY} />
        <Ellipse cx={50} cy={66} rx={20} ry={18} fill={`url(#y${uid})`} />
        <Path d="M38 62 Q44 66 50 62 Q56 66 62 62 M41 70 Q46 73 50 70 Q54 73 59 70" stroke="#C9A06B" strokeWidth={1.2} fill="none" opacity={0.7} />
        {/* yanak pembeliği */}
        <Ellipse cx={27} cy={60} rx={5} ry={3} fill={mood === 'angry' ? '#E0503C' : '#E79A8A'} opacity={rosy} />
        <Ellipse cx={73} cy={60} rx={5} ry={3} fill={mood === 'angry' ? '#E0503C' : '#E79A8A'} opacity={rosy} />
        <Circle cx={36} cy={48} r={eyeR + 1.6} fill="#5C3818" opacity={0.5} />
        <Circle cx={64} cy={48} r={eyeR + 1.6} fill="#5C3818" opacity={0.5} />
        <Circle cx={36} cy={48} r={eyeR} fill={`url(#e${uid})`} />
        <Circle cx={64} cy={48} r={eyeR} fill={`url(#e${uid})`} />
        {mood === 'love' ? (
          // kalp gözler
          <G>
            <Path d={heart(36, 49, 7)} fill="#E8334A" />
            <Path d={heart(64, 49, 7)} fill="#E8334A" />
          </G>
        ) : mood === 'cool' ? (
          // güneş gözlüğü
          <G>
            <Path d="M22 41 H48 V51 Q48 58 41 58 H29 Q22 58 22 51 Z" fill="#141414" />
            <Path d="M52 41 H78 V51 Q78 58 71 58 H59 Q52 58 52 51 Z" fill="#141414" />
            <Path d="M48 44 H52" stroke="#141414" strokeWidth={3} />
            <Path d="M26 44 L32 44" stroke="#FFFFFF" strokeWidth={1.6} opacity={0.6} strokeLinecap="round" />
            <Path d="M56 44 L62 44" stroke="#FFFFFF" strokeWidth={1.6} opacity={0.6} strokeLinecap="round" />
          </G>
        ) : mood === 'happy' || mood === 'laugh' || mood === 'celebrate' ? (
          // gülen gözler ^ ^
          <G>
            <Path d="M29 51 Q36 41 43 51" stroke="#1E1B16" strokeWidth={3.2} fill="none" strokeLinecap="round" />
            <Path d="M57 51 Q64 41 71 51" stroke="#1E1B16" strokeWidth={3.2} fill="none" strokeLinecap="round" />
          </G>
        ) : mood === 'sleepy' ? (
          <G>
            <Path d="M29 49 Q36 54 43 49" stroke="#1E1B16" strokeWidth={3} fill="none" strokeLinecap="round" />
            <Path d="M57 49 Q64 54 71 49" stroke="#1E1B16" strokeWidth={3} fill="none" strokeLinecap="round" />
          </G>
        ) : (
          <G>
            <ACircle cx={leftX} cy={eyeY} r={pupil} fill="#1E1B16" />
            <ACircle cx={shineL} cy={shineY} r={2} fill="#FFFFFF" />
            {winkRight ? (
              <Path d="M57 49 Q64 54 71 49" stroke="#1E1B16" strokeWidth={3} fill="none" strokeLinecap="round" />
            ) : (
              <G>
                <ACircle cx={rightX} cy={eyeY} r={pupil} fill="#1E1B16" />
                <ACircle cx={shineR} cy={shineY} r={2} fill="#FFFFFF" />
              </G>
            )}
            {/* göz kapakları (kırpma) */}
            <AEllipse cx={36} cy={lidCy} rx={13.5} ry={lidRy} fill={BODY} />
            {!winkRight && <AEllipse cx={64} cy={lidCy} rx={13.5} ry={lidRy} fill={BODY} />}
          </G>
        )}
        {/* kaşlar: şaşkınken yukarı */}
        {(mood === 'surprised' || mood === 'shock') && (
          <G>
            <Path d="M27 31 Q36 25 45 31" stroke="#5A3A1A" strokeWidth={2.5} fill="none" strokeLinecap="round" />
            <Path d="M55 31 Q64 25 73 31" stroke="#5A3A1A" strokeWidth={2.5} fill="none" strokeLinecap="round" />
          </G>
        )}
        {mood === 'sad' && (
          <G>
            <Path d="M27 36 L44 30" stroke="#5A3A1A" strokeWidth={2.6} strokeLinecap="round" />
            <Path d="M56 30 L73 36" stroke="#5A3A1A" strokeWidth={2.6} strokeLinecap="round" />
          </G>
        )}
        {mood === 'angry' && (
          <G>
            <Path d="M26 30 L45 37" stroke="#3A2210" strokeWidth={3.2} strokeLinecap="round" />
            <Path d="M55 37 L74 30" stroke="#3A2210" strokeWidth={3.2} strokeLinecap="round" />
          </G>
        )}
        {mood === 'think' && (
          <G>
            <Path d="M28 34 L44 34" stroke="#5A3A1A" strokeWidth={2.5} strokeLinecap="round" />
            <Path d="M56 30 Q64 24 73 29" stroke="#5A3A1A" strokeWidth={2.5} fill="none" strokeLinecap="round" />
          </G>
        )}
        {/* ağız şekilleri: üzgünken aşağı kıvrık, kahkahada kocaman, kızgınken düz */}
        {mood === 'sad' && <Path d="M44 74 Q50 69 56 74" stroke="#5A1E14" strokeWidth={2.4} fill="none" strokeLinecap="round" />}
        {mood === 'angry' && <Path d="M45 72 L55 72" stroke="#5A1E14" strokeWidth={2.4} strokeLinecap="round" />}
        {(mood === 'laugh' || mood === 'love' || mood === 'cool' || mood === 'wave' || mood === 'celebrate') && <Path d={mood === 'laugh' || mood === 'celebrate' ? 'M41 66 Q50 82 59 66 Z' : 'M44 70 Q50 76 56 70'} stroke="#5A1E14" strokeWidth={2.2} fill={mood === 'laugh' || mood === 'celebrate' ? '#7A2418' : 'none'} strokeLinecap="round" />}
        {/* ağız (gaganın altında açılır) */}
        {mood !== 'laugh' && mood !== 'celebrate' && <AEllipse cx={50} cy={66} rx={mood === 'shock' ? 4.6 : 3.6} ry={mouthRy} fill="#5A1E14" />}
        <Path d="M45 60 L55 60 L50 67 Z" fill={`url(#n${uid})`} />
        <Path d="M47 61 L51 61" stroke="#FFFFFF" strokeOpacity={0.6} strokeWidth={1} strokeLinecap="round" />
        {mood === 'reading' && (
          // elinde açık bir kitap
          <G>
            <Path d="M24 74 Q37 69 50 75 L50 95 Q37 89 24 94 Z" fill="#F7EEDF" stroke="#C9B48F" strokeWidth={1} />
            <Path d="M76 74 Q63 69 50 75 L50 95 Q63 89 76 94 Z" fill="#FFF7EA" stroke="#C9B48F" strokeWidth={1} />
            <Path d="M29 79 Q37 76 45 79 M29 83 Q37 80 45 83 M55 79 Q63 76 71 79 M55 83 Q63 80 71 83" stroke="#B9A47F" strokeWidth={1} fill="none" />
            <Ellipse cx={22} cy={84} rx={5} ry={7} fill="#6E4520" />
            <Ellipse cx={78} cy={84} rx={5} ry={7} fill="#6E4520" />
          </G>
        )}
      </Svg>
      {cap && mood !== 'cool' && (
        // müdür kepi (Bilge ekibin lideri) — kutlamada havaya fırlatılır
        <Animated.View
          pointerEvents="none"
          style={{
            position: 'absolute',
            top: 0,
            left: 0,
            width: size,
            height: size,
            transform:
              mood === 'celebrate' && !reduce
                ? [{ translateY: jump.interpolate({ inputRange: [0, 1], outputRange: [0, -size * 0.38] }) }, { rotate: jump.interpolate({ inputRange: [0, 1], outputRange: ['0deg', '-25deg'] }) }]
                : [],
          }}
        >
          <Svg width={size} height={size} viewBox="0 0 100 100">
            <Defs>
              <LinearGradient id={`k${uid}`} x1="0" y1="0" x2="0" y2="1">
                <Stop offset="0" stopColor="#3B4A6B" />
                <Stop offset="1" stopColor="#1C2438" />
              </LinearGradient>
            </Defs>
            <Rect x={36} y={18} width={28} height={9} rx={2} fill={`url(#k${uid})`} />
            <Path d="M50 4 L84 15 L50 26 L16 15 Z" fill={`url(#k${uid})`} />
            <Path d="M50 4 L84 15 L50 12 L16 15 Z" fill="#FFFFFF" opacity={0.12} />
            <Circle cx={50} cy={15} r={2} fill="#FFC93C" />
            <Path d="M50 15 Q66 17 72 24 L72 33" stroke="#FFC93C" strokeWidth={1.6} fill="none" />
            <Path d="M69.5 31 L74.5 31 L73.5 39 L70.5 39 Z" fill="#FFC93C" />
          </Svg>
        </Animated.View>
      )}
      <OwlExtras mood={mood} size={size} fx={fx} still={reduce} />
    </Animated.View>
  );
}

/** Baykuşun etrafında uçuşan işaretler: kalpler, Zzz, soru, ünlem, gözyaşı, öfke işareti */
function OwlExtras({ mood, size, fx, still }: { mood: OwlMood; size: number; fx: Animated.Value; still: boolean }) {
  if (still) return null;
  const up = (dist: number) => fx.interpolate({ inputRange: [0, 1], outputRange: [0, -size * dist] });
  const fade = fx.interpolate({ inputRange: [0, 0.15, 0.7, 1], outputRange: [0, 1, 1, 0] });
  const pop = fx.interpolate({ inputRange: [0, 0.25, 1], outputRange: [0.4, 1.15, 1] });
  const txt = (ch: string, color: string, fs: number) => <Text style={{ fontSize: fs, fontWeight: '900', color, textShadowColor: 'rgba(0,0,0,0.35)', textShadowRadius: 3 }}>{ch}</Text>;
  const box = { position: 'absolute' as const };
  switch (mood) {
    case 'celebrate':
      return (
        <>
          {[0, 1, 2, 3].map((i) => {
            const ang = (i / 4) * Math.PI * 2 + 0.6;
            return (
              <Animated.View
                key={i}
                pointerEvents="none"
                style={[box, { left: size * 0.42, top: size * 0.3, opacity: fade, transform: [{ translateX: fx.interpolate({ inputRange: [0, 1], outputRange: [0, Math.cos(ang) * size * 0.6] }) }, { translateY: fx.interpolate({ inputRange: [0, 1], outputRange: [0, Math.sin(ang) * size * 0.5] }) }, { scale: pop }] }]}
              >
                {txt('★', i % 2 ? '#FFD166' : '#FFB347', size * 0.16)}
              </Animated.View>
            );
          })}
        </>
      );
    case 'love':
      return (
        <>
          {[0, 1].map((i) => (
            <Animated.View key={i} pointerEvents="none" style={[box, { left: size * (i ? 0.72 : 0.12), top: size * 0.05, opacity: fade, transform: [{ translateY: up(0.35 + i * 0.1) }, { scale: pop }] }]}>
              <Svg width={size * 0.2} height={size * 0.2} viewBox="0 0 20 20">
                <Path d={heart(10, 10, 6)} fill="#FF4D6A" />
              </Svg>
            </Animated.View>
          ))}
        </>
      );
    case 'sleepy':
      return (
        <>
          {[0, 1, 2].map((i) => (
            <Animated.View key={i} pointerEvents="none" style={[box, { left: size * (0.7 + i * 0.08), top: size * (0.12 - i * 0.07), opacity: fade, transform: [{ translateY: up(0.15) }] }]}>
              {txt('Z', '#CFE3FF', size * (0.13 + i * 0.04))}
            </Animated.View>
          ))}
        </>
      );
    case 'think':
      return (
        <Animated.View pointerEvents="none" style={[box, { left: size * 0.76, top: -size * 0.04, opacity: fade, transform: [{ translateY: up(0.12) }, { rotate: '12deg' }] }]}>
          {txt('?', '#FFD166', size * 0.26)}
        </Animated.View>
      );
    case 'shock':
    case 'surprised':
      return (
        <Animated.View pointerEvents="none" style={[box, { left: size * 0.78, top: -size * 0.02, opacity: fade, transform: [{ scale: pop }] }]}>
          {txt('!', '#FF6B4A', size * 0.28)}
        </Animated.View>
      );
    case 'angry':
      return (
        <Animated.View pointerEvents="none" style={[box, { left: size * 0.74, top: size * 0.02, transform: [{ scale: pop }] }]}>
          <Svg width={size * 0.2} height={size * 0.2} viewBox="0 0 20 20">
            <Path d="M10 2 V7 M10 13 V18 M2 10 H7 M13 10 H18" stroke="#E0332C" strokeWidth={3} strokeLinecap="round" />
          </Svg>
        </Animated.View>
      );
    case 'sad':
    case 'laugh':
      // gözyaşı: üzgünken aşağı düşer, kahkahada iki yana sıçrar
      return (
        <>
          {(mood === 'sad' ? [0] : [0, 1]).map((i) => (
            <Animated.View
              key={i}
              pointerEvents="none"
              style={[
                box,
                {
                  left: size * (i ? 0.78 : mood === 'sad' ? 0.3 : 0.16),
                  top: size * 0.52,
                  width: size * 0.06,
                  height: size * 0.09,
                  borderRadius: size * 0.05,
                  borderTopLeftRadius: 1,
                  backgroundColor: '#7EC8FF',
                  opacity: fade,
                  transform: [{ translateY: fx.interpolate({ inputRange: [0, 1], outputRange: [0, size * (mood === 'sad' ? 0.3 : 0.12)] }) }, { translateX: fx.interpolate({ inputRange: [0, 1], outputRange: [0, mood === 'laugh' ? (i ? size * 0.12 : -size * 0.12) : 0] }) }, { rotate: '45deg' }],
                },
              ]}
            />
          ))}
        </>
      );
    default:
      return null;
  }
}

/** Konuşma balonu: baykuşun yanında, kuyruğu ona dönük */
export function SpeechBubble({ children, side = 'left', bg = 'rgba(255,255,255,0.14)' }: { children: React.ReactNode; side?: 'left' | 'right'; bg?: string }) {
  return (
    <View style={{ flexShrink: 1 }}>
      <View style={{ backgroundColor: bg, borderRadius: 18, paddingHorizontal: 14, paddingVertical: 12, borderWidth: 1, borderColor: 'rgba(255,255,255,0.18)' }}>{children}</View>
      <View
        style={{
          position: 'absolute',
          bottom: 14,
          [side]: -7,
          width: 14,
          height: 14,
          backgroundColor: bg,
          transform: [{ rotate: '45deg' }],
          borderLeftWidth: side === 'left' ? 1 : 0,
          borderBottomWidth: side === 'left' ? 1 : 0,
          borderRightWidth: side === 'right' ? 1 : 0,
          borderTopWidth: side === 'right' ? 1 : 0,
          borderColor: 'rgba(255,255,255,0.18)',
        }}
      />
    </View>
  );
}
