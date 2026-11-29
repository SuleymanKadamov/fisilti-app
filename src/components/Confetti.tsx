// Konfeti: kutlamalarda ekranın üstünden yağar, ~2,5 sn sonra kendini temizler. Yerel sürücüde çalışır.
import React, { useEffect, useMemo, useState } from 'react';
import { Animated, Easing, useWindowDimensions, View } from 'react-native';
import { useReduceMotion } from '@/lib/motion';

const COLORS = ['#FFB347', '#FF6B6B', '#FFD166', '#7BDFF2', '#B388EB', '#8BE28B', '#F4A3C0'];

function Piece({ i, w, h, onDone }: { i: number; w: number; h: number; onDone?: () => void }) {
  const v = useState(() => new Animated.Value(0))[0];
  const p = useMemo(() => {
    const r = (n: number) => ((Math.sin(i * 12.9898 + n * 78.233) * 43758.5453) % 1 + 1) % 1;
    return { x: r(1) * w, drift: (r(2) - 0.5) * 140, delay: r(3) * 450, dur: 1700 + r(4) * 900, size: 6 + r(5) * 6, spin: 360 + r(6) * 720, color: COLORS[i % COLORS.length], round: r(7) > 0.6 };
  }, [i, w]);
  useEffect(() => {
    const a = Animated.timing(v, { toValue: 1, duration: p.dur, delay: p.delay, easing: Easing.in(Easing.quad), useNativeDriver: true });
    a.start(({ finished }) => finished && onDone?.());
    return () => a.stop();
  }, [v, p, onDone]);
  return (
    <Animated.View
      style={{
        position: 'absolute',
        left: p.x,
        top: -20,
        width: p.size,
        height: p.round ? p.size : p.size * 0.45,
        borderRadius: p.round ? p.size : 1.5,
        backgroundColor: p.color,
        opacity: v.interpolate({ inputRange: [0, 0.85, 1], outputRange: [1, 1, 0] }),
        transform: [
          { translateY: v.interpolate({ inputRange: [0, 1], outputRange: [0, h * 0.75] }) },
          { translateX: v.interpolate({ inputRange: [0, 0.5, 1], outputRange: [0, p.drift, p.drift * 0.6] }) },
          { rotate: v.interpolate({ inputRange: [0, 1], outputRange: ['0deg', `${p.spin}deg`] }) },
        ],
      }}
    />
  );
}

export function Confetti({ count = 40, onDone }: { count?: number; onDone?: () => void }) {
  const { width, height } = useWindowDimensions();
  const reduce = useReduceMotion();
  if (reduce) return null;
  return (
    <View pointerEvents="none" style={{ position: 'absolute', top: 0, left: 0, width, height, zIndex: 50 }}>
      {Array.from({ length: count }, (_, i) => (
        <Piece key={i} i={i} w={width} h={height} onDone={i === 0 ? onDone : undefined} />
      ))}
    </View>
  );
}
