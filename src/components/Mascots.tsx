// Çocuk modunun maskotları (uygulamaya özgü çizimler)
import React from 'react';
import Svg, { Circle, Ellipse, Path } from 'react-native-svg';
import { View } from 'react-native';

/** Baykuş Bilge */
export function Owl({ size = 80 }: { size?: number }) {
  return (
    <Svg width={size} height={size} viewBox="0 0 100 100">
      <Ellipse cx={50} cy={58} rx={34} ry={32} fill="#8A5A2B" />
      <Path d="M22 34 L30 14 L42 30 Z" fill="#8A5A2B" />
      <Path d="M78 34 L70 14 L58 30 Z" fill="#8A5A2B" />
      <Ellipse cx={50} cy={66} rx={20} ry={18} fill="#F2D3A6" />
      <Circle cx={36} cy={48} r={13} fill="#FFFFFF" />
      <Circle cx={64} cy={48} r={13} fill="#FFFFFF" />
      <Circle cx={38} cy={49} r={6} fill="#1E1B16" />
      <Circle cx={62} cy={49} r={6} fill="#1E1B16" />
      <Circle cx={40} cy={46} r={2} fill="#FFFFFF" />
      <Circle cx={64} cy={46} r={2} fill="#FFFFFF" />
      <Path d="M45 60 L55 60 L50 68 Z" fill="#F08A2E" />
    </Svg>
  );
}

/** Uykucu ayı */
export function Bear({ size = 120 }: { size?: number }) {
  return (
    <Svg width={size} height={size} viewBox="0 0 100 100">
      <Circle cx={24} cy={22} r={12} fill="#7A4A22" />
      <Circle cx={76} cy={22} r={12} fill="#7A4A22" />
      <Circle cx={24} cy={22} r={6} fill="#E9B98A" />
      <Circle cx={76} cy={22} r={6} fill="#E9B98A" />
      <Circle cx={50} cy={52} r={38} fill="#9A5F2E" />
      <Ellipse cx={50} cy={66} rx={18} ry={14} fill="#E9B98A" />
      <Path d="M34 46 q5 -5 10 0" stroke="#1E1B16" strokeWidth={3} fill="none" strokeLinecap="round" />
      <Path d="M56 46 q5 -5 10 0" stroke="#1E1B16" strokeWidth={3} fill="none" strokeLinecap="round" />
      <Ellipse cx={50} cy={60} rx={6} ry={4} fill="#1E1B16" />
    </Svg>
  );
}

/** Masal kartı / masal sayfası resmi: kitabın renginde gökyüzü, tepe ve maskot.
 *  Her masala kimliğine göre sabit bir sahne düşer: gündüz (güneş + baykuş) ya da gece (ay + yıldızlar + uykucu ayı). */
export function KidsScene({ seed, color, height, mascot = 0.55 }: { seed: string; color: string; height: number; mascot?: number }) {
  let h = 0;
  for (const c of seed) h = (h * 31 + c.charCodeAt(0)) >>> 0;
  const night = h % 2 === 1;
  const sky = night ? '#2B2F6B' : color;
  const hill = night ? '#2F6B4A' : '#3FA34D';
  const size = height * mascot;
  return (
    <View style={{ height, backgroundColor: sky, overflow: 'hidden' }}>
      {night ? (
        <>
          <View style={{ position: 'absolute', right: height * 0.14, top: height * 0.1, width: height * 0.24, height: height * 0.24, borderRadius: height, backgroundColor: '#FFE9A8' }} />
          <View style={{ position: 'absolute', right: height * 0.08, top: height * 0.06, width: height * 0.22, height: height * 0.22, borderRadius: height, backgroundColor: sky }} />
          {[0.12, 0.3, 0.5, 0.2, 0.42].map((x, i) => (
            <View key={i} style={{ position: 'absolute', left: `${x * 100}%`, top: height * (0.1 + (i % 3) * 0.1), width: 5, height: 5, borderRadius: 3, backgroundColor: '#FFFFFFCC' }} />
          ))}
        </>
      ) : (
        <View style={{ position: 'absolute', right: height * 0.12, top: height * 0.1, width: height * 0.26, height: height * 0.26, borderRadius: height, backgroundColor: '#FFE27A' }} />
      )}
      <View style={{ position: 'absolute', left: '-20%', right: '-20%', bottom: -height * 0.32, height: height * 0.72, borderRadius: height * 2, backgroundColor: hill }} />
      <View style={{ position: 'absolute', left: 0, right: 0, bottom: height * 0.12, alignItems: 'center' }}>{night ? <Bear size={size} /> : <Owl size={size} />}</View>
    </View>
  );
}
