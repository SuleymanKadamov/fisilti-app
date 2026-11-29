// Yıldızlar: sadece gösterim (Stars) ve dokunarak puan verme (StarPicker)
import React from 'react';
import { Pressable, Text, View } from 'react-native';
import { useT } from '@/i18n';
import { pageTurn } from '@/lib/haptics';
import { colors, fonts } from '@/theme';
import { Icon } from './ui';

export function Stars({ value, size = 14, color = colors.accent }: { value: number; size?: number; color?: string }) {
  return (
    <View style={{ flexDirection: 'row', gap: 1 }} accessible accessibilityLabel={`${value.toFixed(1)} / 5`}>
      {[1, 2, 3, 4, 5].map((i) => (
        <Icon key={i} name={value >= i - 0.25 ? 'star' : value >= i - 0.75 ? 'star-half' : 'star-outline'} size={size} color={color} />
      ))}
    </View>
  );
}

/** "★ 4.6 (23)" — raflarda ve kitap sayfasında */
export function RatingBadge({ avg, n, size = 12 }: { avg: number; n: number; size?: number }) {
  return (
    <View style={{ flexDirection: 'row', alignItems: 'center', gap: 3 }}>
      <Icon name="star" size={size} color={colors.accent} />
      <Text style={{ fontFamily: fonts.bodySemi, fontSize: size, color: colors.text }}>{avg.toFixed(1)}</Text>
      <Text style={{ fontFamily: fonts.body, fontSize: size - 1, color: colors.textMuted }}>({n})</Text>
    </View>
  );
}

export function StarPicker({ value, onChange, size = 34 }: { value: number; onChange: (v: number) => void; size?: number }) {
  const t = useT();
  return (
    <View style={{ flexDirection: 'row', gap: 4 }} accessibilityRole="adjustable" accessibilityLabel={t('review.rate')} accessibilityValue={{ min: 0, max: 5, now: value }}>
      {[1, 2, 3, 4, 5].map((i) => (
        <Pressable
          key={i}
          accessibilityRole="button"
          accessibilityLabel={t('review.starsN', { n: i })}
          accessibilityState={{ selected: value === i }}
          onPress={() => {
            pageTurn();
            onChange(i);
          }}
          style={{ minWidth: 44, minHeight: 44, alignItems: 'center', justifyContent: 'center' }}
        >
          <Icon name={value >= i ? 'star' : 'star-outline'} size={size} color={value >= i ? colors.accent : colors.textMuted} />
        </Pressable>
      ))}
    </View>
  );
}
