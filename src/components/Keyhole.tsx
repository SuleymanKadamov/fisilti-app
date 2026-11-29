// Boş durumlar: kapalı kapının anahtar deliği, çevresine yayılan ses halkalarıyla (açılış animasyonunun durağan hâli)
import React from 'react';
import { View } from 'react-native';
import Svg, { Circle, Path } from 'react-native-svg';
import { T } from '@/components/ui';
import { alpha, colors } from '@/theme';

const RINGS = [
  { size: 148, a: 0.1 },
  { size: 108, a: 0.18 },
  { size: 70, a: 0.3 },
];

export function KeyholeMark({ size = 30, color = colors.accent }: { size?: number; color?: string }) {
  return (
    <Svg width={size} height={size} viewBox="0 0 24 24">
      <Circle cx={12} cy={8.5} r={5.5} fill={color} />
      <Path d="M9.8 11.5 7.8 22h8.4l-2-10.5z" fill={color} />
    </Svg>
  );
}

export function EmptyKeyhole({ title, text }: { title?: string; text?: string }) {
  return (
    <View style={{ alignItems: 'center', marginTop: 28, gap: 8 }}>
      <View accessibilityElementsHidden importantForAccessibility="no-hide-descendants" style={{ width: 148, height: 148, alignItems: 'center', justifyContent: 'center', marginBottom: 8 }}>
        {RINGS.map((r) => (
          <View key={r.size} style={{ position: 'absolute', width: r.size, height: r.size, borderRadius: r.size / 2, borderWidth: 1, borderColor: alpha(colors.accent, r.a) }} />
        ))}
        <KeyholeMark />
      </View>
      {title && (
        <T v="heading" style={{ textAlign: 'center' }}>
          {title}
        </T>
      )}
      {text && (
        <T v="muted" style={{ textAlign: 'center', maxWidth: 300 }}>
          {text}
        </T>
      )}
    </View>
  );
}
