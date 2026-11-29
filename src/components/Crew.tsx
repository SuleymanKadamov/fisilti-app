// Bilge'nin ekibi: yaşayan kitaplar. Hepsi bu dosyada kodla çizildi (ışık, gölge ve kalınlıkla 3B görünüm).
//  • Neşe  — turuncu kitap, öneri sorumlusu: göz kırpar, güler, zıplar
//  • Merak — açık kitap, arama dedektifi: düşünür (soru işaretleri), bulunca sevinir
//  • Damla — mavi kitap, teselli sorumlusu: komik şekilde ağlar (gözyaşı fışkırır), sevinçten de ağlar
// Hareketler yerel sürücüde; "Hareketi azalt" ya da still açıksa sabit durur.
import React, { useEffect, useId, useState } from 'react';
import { Animated, Easing, Text, View } from 'react-native';
import Svg, { Circle, Defs, Ellipse, G, LinearGradient, Path, RadialGradient, Rect, Stop } from 'react-native-svg';
import { useReduceMotion, useScreenActive } from '@/lib/motion';

export type BuddyName = 'nese' | 'merak' | 'damla';
export type BuddyMood = 'idle' | 'happy' | 'wink' | 'think' | 'cry' | 'cheer' | 'sleepy' | 'shy' | 'found' | 'joyCry';

const INK = '#2A1E1A';

const PALETTE: Record<BuddyName, { cover: [string, string, string]; edge: string; spine: string; page: string; cheek: string }> = {
  nese: { cover: ['#FFC266', '#F59A2E', '#C96F14'], edge: '#8A4A0C', spine: '#B5600E', page: '#FFF6E2', cheek: '#FF8A7A' },
  damla: { cover: ['#CDEBFA', '#8CCBEA', '#4E97C2'], edge: '#2F6E93', spine: '#3F86B0', page: '#F4FBFF', cheek: '#FF9DB0' },
  merak: { cover: ['#C9E9E6', '#8CC7C1', '#4E9690'], edge: '#2E6964', spine: '#3E817B', page: '#FBF6EC', cheek: '#FF9C8C' },
};

export function BookBuddy({ name, mood = 'idle', size = 90, still = false }: { name: BuddyName; mood?: BuddyMood; size?: number; still?: boolean }) {
  const onScreen = useScreenActive(); // başka sekmedeyken dur
  const reduce = useReduceMotion() || still || !onScreen;
  const uid = useId().replace(/[^a-zA-Z0-9]/g, '');
  const pal = PALETTE[name];
  const bob = useState(() => new Animated.Value(0))[0];
  const jump = useState(() => new Animated.Value(0))[0];
  const arms = useState(() => new Animated.Value(0))[0];
  const fx = useState(() => new Animated.Value(0))[0];
  const [blink, setBlink] = useState(false);

  // nefes alır gibi hafif sallanma
  useEffect(() => {
    if (reduce) return;
    const a = Animated.loop(
      Animated.sequence([
        Animated.timing(bob, { toValue: 1, duration: 1300, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
        Animated.timing(bob, { toValue: 0, duration: 1300, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
      ]),
    );
    a.start();
    return () => a.stop();
  }, [bob, reduce]);

  // zıplama (sevinç, bulma, kutlama)
  useEffect(() => {
    if (reduce || !['cheer', 'found', 'happy'].includes(mood)) {
      jump.setValue(0);
      return;
    }
    const a = Animated.loop(
      Animated.sequence([
        Animated.timing(jump, { toValue: 1, duration: 240, easing: Easing.out(Easing.quad), useNativeDriver: true }),
        Animated.timing(jump, { toValue: 0, duration: 320, easing: Easing.bounce, useNativeDriver: true }),
        Animated.delay(mood === 'happy' ? 1400 : 200),
      ]),
    );
    a.start();
    return () => a.stop();
  }, [jump, mood, reduce]);

  // kollar: kutlamada alkış, ağlarken yüzü kapatır gibi titrer
  useEffect(() => {
    if (reduce || !['cheer', 'cry', 'joyCry', 'found'].includes(mood)) {
      arms.setValue(0);
      return;
    }
    const sp = mood === 'cry' ? 110 : 150;
    const a = Animated.loop(Animated.sequence([Animated.timing(arms, { toValue: 1, duration: sp, useNativeDriver: true }), Animated.timing(arms, { toValue: 0, duration: sp, useNativeDriver: true })]));
    a.start();
    return () => a.stop();
  }, [arms, mood, reduce]);

  // uçuşanlar: gözyaşı, soru işareti, Zzz, yıldız
  useEffect(() => {
    if (reduce) return;
    fx.setValue(0);
    const a = Animated.loop(Animated.timing(fx, { toValue: 1, duration: mood === 'cry' || mood === 'joyCry' ? 700 : 1700, easing: Easing.linear, useNativeDriver: true }));
    a.start();
    return () => a.stop();
  }, [fx, mood, reduce]);

  // göz kırpma
  useEffect(() => {
    if (reduce || ['wink', 'cry', 'joyCry', 'sleepy', 'cheer'].includes(mood)) return;
    let t: ReturnType<typeof setTimeout>;
    let alive = true;
    const loop = () => {
      t = setTimeout(
        () => {
          if (!alive) return;
          setBlink(true);
          setTimeout(() => alive && setBlink(false), 130);
          loop();
        },
        2200 + Math.random() * 2600,
      );
    };
    loop();
    return () => {
      alive = false;
      clearTimeout(t);
    };
  }, [mood, reduce]);

  const open = name === 'merak';
  const tilt = name === 'nese' ? '-8deg' : name === 'damla' ? '4deg' : '0deg';
  const lift = Animated.add(bob.interpolate({ inputRange: [0, 1], outputRange: [0, -size * 0.03] }), jump.interpolate({ inputRange: [0, 1], outputRange: [0, -size * 0.18] }));
  const armRot = arms.interpolate({ inputRange: [0, 1], outputRange: ['0deg', mood === 'cry' ? '8deg' : '-28deg'] });

  return (
    <View style={{ width: size, height: size * 1.2 }}>
      {/* yer gölgesi: zıplayınca küçülür */}
      <Animated.View
        style={{
          position: 'absolute',
          left: size * 0.2,
          right: size * 0.2,
          bottom: size * 0.02,
          height: size * 0.08,
          borderRadius: size,
          backgroundColor: 'rgba(0,0,0,0.28)',
          transform: [{ scaleX: jump.interpolate({ inputRange: [0, 1], outputRange: [1, 0.7] }) }],
        }}
      />
      <Animated.View style={{ position: 'absolute', top: 0, left: 0, width: size, height: size * 1.2, transform: [{ translateY: lift }, { rotate: tilt }] }}>
        {/* kollar (Svg dışında, döndürülebilsin diye) */}
        <Animated.View style={{ position: 'absolute', left: size * (open ? 0.1 : 0.12), top: size * 0.52, width: size * 0.2, height: size * 0.2, transform: [{ rotate: armRot }] }}>
          <Svg width="100%" height="100%" viewBox="0 0 20 20">
            <Path d={mood === 'think' && !open ? 'M18 4 Q8 8 6 16' : 'M18 4 Q6 6 3 14'} stroke={INK} strokeWidth={2.4} fill="none" strokeLinecap="round" />
            <Circle cx={mood === 'think' && !open ? 6 : 3} cy={mood === 'think' && !open ? 16 : 14} r={3} fill="#FFFFFF" stroke={INK} strokeWidth={1.4} />
          </Svg>
        </Animated.View>
        <Animated.View style={{ position: 'absolute', right: size * (open ? 0.1 : 0.12), top: size * 0.52, width: size * 0.2, height: size * 0.2, transform: [{ scaleX: -1 }, { rotate: armRot }] }}>
          <Svg width="100%" height="100%" viewBox="0 0 20 20">
            <Path d="M18 4 Q6 6 3 14" stroke={INK} strokeWidth={2.4} fill="none" strokeLinecap="round" />
            <Circle cx={3} cy={14} r={3} fill="#FFFFFF" stroke={INK} strokeWidth={1.4} />
          </Svg>
        </Animated.View>

        <Svg width={size} height={size * 1.2} viewBox="0 0 100 120">
          <Defs>
            <LinearGradient id={`c${uid}`} x1="0" y1="0" x2="1" y2="1">
              <Stop offset="0" stopColor={pal.cover[0]} />
              <Stop offset="0.55" stopColor={pal.cover[1]} />
              <Stop offset="1" stopColor={pal.cover[2]} />
            </LinearGradient>
            <LinearGradient id={`s${uid}`} x1="0" y1="0" x2="1" y2="0">
              <Stop offset="0" stopColor={pal.edge} />
              <Stop offset="1" stopColor={pal.spine} />
            </LinearGradient>
            <LinearGradient id={`p${uid}`} x1="0" y1="0" x2="1" y2="0">
              <Stop offset="0" stopColor={pal.page} />
              <Stop offset="1" stopColor="#D9CDB4" />
            </LinearGradient>
            <RadialGradient id={`g${uid}`} cx="0.3" cy="0.25" r="0.6">
              <Stop offset="0" stopColor="#FFFFFF" stopOpacity="0.55" />
              <Stop offset="1" stopColor="#FFFFFF" stopOpacity="0" />
            </RadialGradient>
          </Defs>

          {/* bacaklar */}
          <Path d="M40 94 L38 108" stroke={INK} strokeWidth={3.2} strokeLinecap="round" />
          <Path d="M60 94 L62 108" stroke={INK} strokeWidth={3.2} strokeLinecap="round" />
          <Ellipse cx={35} cy={110} rx={7} ry={3.6} fill={INK} />
          <Ellipse cx={65} cy={110} rx={7} ry={3.6} fill={INK} />

          {open ? (
            // açık kitap: iki sayfa V şeklinde, ortada cilt
            <G>
              <Path d="M50 30 Q32 22 12 28 L14 90 Q32 84 50 92 Z" fill={pal.edge} />
              <Path d="M50 30 Q68 22 88 28 L86 90 Q68 84 50 92 Z" fill={pal.edge} />
              <Path d="M50 26 Q32 18 14 24 L16 86 Q32 80 50 88 Z" fill={pal.cover[0]} />
              <Path d="M50 26 Q68 18 86 24 L84 86 Q68 80 50 88 Z" fill={pal.cover[1]} />
              <Path d="M50 26 Q32 18 14 24 L16 86 Q32 80 50 88 Z" fill={`url(#g${uid})`} />
              <Path d="M50 26 L50 88" stroke={pal.edge} strokeWidth={1.6} />
              <Path d="M20 34 Q32 30 44 34 M20 40 Q32 36 44 40 M56 34 Q68 30 80 34 M56 40 Q68 36 80 40" stroke={pal.edge} strokeOpacity={0.25} strokeWidth={1.2} fill="none" />
            </G>
          ) : (
            // kapalı kitap: arka kapak + sayfa kenarı + cilt + ön kapak (kalınlık hissi)
            <G>
              <Rect x={28} y={14} width={54} height={80} rx={6} fill={pal.edge} />
              <Rect x={74} y={17} width={8} height={74} rx={2} fill={`url(#p${uid})`} />
              <Path d="M76 24 V86 M78.5 24 V86" stroke="#CDBF9F" strokeWidth={0.8} />
              <Rect x={18} y={12} width={58} height={80} rx={6} fill={`url(#c${uid})`} />
              <Rect x={18} y={12} width={10} height={80} rx={5} fill={`url(#s${uid})`} opacity={0.85} />
              <Rect x={18} y={12} width={58} height={80} rx={6} fill={`url(#g${uid})`} />
              <Path d="M30 16 H70" stroke="#FFFFFF" strokeOpacity={0.5} strokeWidth={1.4} strokeLinecap="round" />
              {name === 'damla' && <Path d="M62 8 L62 22 L65 19 L68 22 L68 8 Z" fill="#FFC93C" />}
            </G>
          )}

          {/* yüz */}
          <BuddyFace mood={mood} blink={blink} open={open} cheek={pal.cheek} />
        </Svg>
        <Extras mood={mood} size={size} fx={fx} still={reduce} />
      </Animated.View>
    </View>
  );
}

function BuddyFace({ mood, blink, open, cheek }: { mood: BuddyMood; blink: boolean; open: boolean; cheek: string }) {
  const lx = open ? 32 : 38;
  const rx = open ? 68 : 58;
  const ey = 46;
  const closed = (x: number, up = true) => <Path d={up ? `M${x - 6} ${ey + 1} Q${x} ${ey - 6} ${x + 6} ${ey + 1}` : `M${x - 6} ${ey - 1} Q${x} ${ey + 5} ${x + 6} ${ey - 1}`} stroke={INK} strokeWidth={2.6} fill="none" strokeLinecap="round" />;
  const eye = (x: number, look = 0, lookY = 0) => (
    <G>
      <Ellipse cx={x} cy={ey} rx={7} ry={8} fill="#FFFFFF" stroke={INK} strokeWidth={1.4} />
      <Circle cx={x + look} cy={ey + 1 + lookY} r={4} fill={INK} />
      <Circle cx={x + look + 1.5} cy={ey - 1 + lookY} r={1.4} fill="#FFFFFF" />
    </G>
  );
  let eyes: React.ReactNode;
  if (mood === 'cry' || mood === 'joyCry') eyes = <>{closed(lx, mood === 'joyCry')}{closed(rx, mood === 'joyCry')}</>;
  else if (mood === 'sleepy' || blink) eyes = <>{closed(lx, false)}{closed(rx, false)}</>;
  else if (mood === 'wink' || mood === 'happy') eyes = <>{eye(lx)}{closed(rx)}</>;
  else if (mood === 'cheer' || mood === 'found') eyes = <>{closed(lx)}{closed(rx)}</>;
  else if (mood === 'think') eyes = <>{eye(lx, 2, -3)}{eye(rx, 2, -3)}</>;
  else if (mood === 'shy') eyes = <>{eye(lx, -1, 2)}{eye(rx, -1, 2)}</>;
  else eyes = <>{eye(lx)}{eye(rx)}</>;

  const mx = 50 + (open ? 0 : -2);
  let mouth: React.ReactNode;
  if (mood === 'cry') mouth = <Path d={`M${mx - 8} 70 Q${mx} 60 ${mx + 8} 70 Q${mx} 66 ${mx - 8} 70 Z`} fill="#7A2418" stroke={INK} strokeWidth={1.6} />;
  else if (mood === 'think') mouth = <Path d={`M${mx - 4} 66 Q${mx + 2} 63 ${mx + 6} 66`} stroke={INK} strokeWidth={2} fill="none" strokeLinecap="round" />;
  else if (mood === 'sleepy' || mood === 'shy') mouth = <Ellipse cx={mx} cy={66} rx={2.6} ry={2} fill="#7A2418" />;
  else mouth = <Path d={`M${mx - 10} 62 Q${mx} 78 ${mx + 10} 62 Z`} fill="#7A2418" stroke={INK} strokeWidth={1.6} />;

  return (
    <G>
      {eyes}
      {/* kaşlar */}
      {mood === 'think' && <Path d={`M${rx - 6} ${ey - 13} Q${rx} ${ey - 17} ${rx + 6} ${ey - 13}`} stroke={INK} strokeWidth={2} fill="none" strokeLinecap="round" />}
      {mood === 'cry' && (
        <G>
          <Path d={`M${lx - 7} ${ey - 9} L${lx + 5} ${ey - 13}`} stroke={INK} strokeWidth={2} strokeLinecap="round" />
          <Path d={`M${rx - 5} ${ey - 13} L${rx + 7} ${ey - 9}`} stroke={INK} strokeWidth={2} strokeLinecap="round" />
        </G>
      )}
      <Ellipse cx={lx - 4} cy={58} rx={4.5} ry={2.6} fill={cheek} opacity={mood === 'shy' ? 0.95 : 0.6} />
      <Ellipse cx={rx + 4} cy={58} rx={4.5} ry={2.6} fill={cheek} opacity={mood === 'shy' ? 0.95 : 0.6} />
      {mouth}
    </G>
  );
}

function Extras({ mood, size, fx, still }: { mood: BuddyMood; size: number; fx: Animated.Value; still: boolean }) {
  if (still) return null;
  const fade = fx.interpolate({ inputRange: [0, 0.15, 0.75, 1], outputRange: [0, 1, 1, 0] });
  const txt = (ch: string, color: string, fs: number) => <Text style={{ fontSize: fs, fontWeight: '900', color, textShadowColor: 'rgba(0,0,0,0.35)', textShadowRadius: 3 }}>{ch}</Text>;
  if (mood === 'cry' || mood === 'joyCry') {
    // iki yana fışkıran gözyaşları
    return (
      <>
        {[-1, 1].map((side) => (
          <Animated.View
            key={side}
            pointerEvents="none"
            style={{
              position: 'absolute',
              left: size * (side < 0 ? 0.3 : 0.6),
              top: size * 0.42,
              width: size * 0.07,
              height: size * 0.1,
              borderRadius: size,
              borderTopLeftRadius: 2,
              backgroundColor: '#6EC1FF',
              opacity: fade,
              transform: [
                { translateX: fx.interpolate({ inputRange: [0, 1], outputRange: [0, side * size * 0.28] }) },
                { translateY: fx.interpolate({ inputRange: [0, 0.5, 1], outputRange: [0, -size * 0.06, size * 0.22] }) },
                { rotate: '45deg' },
              ],
            }}
          />
        ))}
      </>
    );
  }
  if (mood === 'think') {
    return (
      <>
        {[0, 1, 2].map((i) => (
          <Animated.View key={i} pointerEvents="none" style={{ position: 'absolute', left: size * (0.12 + i * 0.32), top: -size * 0.06 + (i % 2) * size * 0.06, opacity: fade, transform: [{ translateY: fx.interpolate({ inputRange: [0, 1], outputRange: [0, -size * 0.12] }) }, { rotate: `${(i - 1) * 14}deg` }] }}>
            {txt('?', '#F07A3E', size * (0.2 + (i === 1 ? 0.06 : 0)))}
          </Animated.View>
        ))}
      </>
    );
  }
  if (mood === 'sleepy') {
    return (
      <Animated.View pointerEvents="none" style={{ position: 'absolute', right: 0, top: 0, opacity: fade, transform: [{ translateY: fx.interpolate({ inputRange: [0, 1], outputRange: [0, -size * 0.15] }) }] }}>
        {txt('z', '#CFE3FF', size * 0.18)}
      </Animated.View>
    );
  }
  if (mood === 'cheer' || mood === 'found') {
    return (
      <>
        {[0, 1, 2].map((i) => (
          <Animated.View key={i} pointerEvents="none" style={{ position: 'absolute', left: size * (0.1 + i * 0.36), top: size * 0.02, opacity: fade, transform: [{ translateY: fx.interpolate({ inputRange: [0, 1], outputRange: [0, -size * 0.2] }) }, { scale: fx.interpolate({ inputRange: [0, 0.3, 1], outputRange: [0.4, 1.2, 1] }) }] }}>
            {txt('★', i === 1 ? '#FFD166' : '#FFB347', size * 0.16)}
          </Animated.View>
        ))}
      </>
    );
  }
  return null;
}

/** Ekip yan yana (kutlamalarda, tanışmada): Bilge ortada */
export function CrewRow({ size = 60, moods, owl }: { size?: number; moods: Partial<Record<BuddyName, BuddyMood>>; owl?: React.ReactNode }) {
  return (
    <View style={{ flexDirection: 'row', alignItems: 'flex-end', justifyContent: 'center', gap: size * 0.05 }}>
      <BookBuddy name="nese" mood={moods.nese ?? 'idle'} size={size} />
      {owl}
      <BookBuddy name="merak" mood={moods.merak ?? 'idle'} size={size} />
      <BookBuddy name="damla" mood={moods.damla ?? 'idle'} size={size} />
    </View>
  );
}
