// "Bitti" damgası: kitabı okuyup/dinleyip bitirince kapağa vurulan mürekkep mührü
import React, { useEffect, useState } from 'react';
import { Animated, Easing, Text, View } from 'react-native';
import { Icon } from '@/components/ui';
import { useT } from '@/i18n';
import { useReduceMotion } from '@/lib/motion';
import { fonts, colors } from '@/theme';

const INK = colors.accent;

export function FinishStamp({ size, animate = false }: { size: number; animate?: boolean }) {
  const t = useT();
  const reduce = useReduceMotion();
  const still = !animate || reduce; // "Hareketi azalt" açıksa damga doğrudan yerinde görünür
  const v = useState(() => new Animated.Value(still ? 1 : 0))[0];
  useEffect(() => {
    if (still) {
      v.setValue(1);
      return;
    }
    // mühür yukarıdan büyük gelip kağıda "pat" diye oturur
    Animated.timing(v, { toValue: 1, duration: 420, delay: 250, easing: Easing.out(Easing.back(2.2)), useNativeDriver: true }).start();
  }, [still, v]);
  const scale = v.interpolate({ inputRange: [0, 1], outputRange: [2.4, 1] });

  // küçük kapaklarda sadece tik
  if (size < 64) {
    return (
      <View style={{ width: size * 0.42, height: size * 0.42, borderRadius: size, backgroundColor: INK, alignItems: 'center', justifyContent: 'center', borderWidth: 2, borderColor: colors.accentText }}>
        <Icon name="checkmark" size={size * 0.28} color={colors.accentText} />
      </View>
    );
  }
  const d = size;
  return (
    <Animated.View
      accessibilityLabel={t('done.stamp')}
      style={{ width: d, height: d, opacity: v, transform: [{ scale }, { rotate: '-14deg' }], alignItems: 'center', justifyContent: 'center' }}
    >
      <View style={{ position: 'absolute', width: d, height: d, borderRadius: d / 2, borderWidth: Math.max(2, d * 0.045), borderColor: INK, backgroundColor: colors.stampFill }} />
      <View style={{ position: 'absolute', width: d * 0.8, height: d * 0.8, borderRadius: d, borderWidth: Math.max(1, d * 0.018), borderColor: INK, borderStyle: 'dashed' }} />
      <Icon name="checkmark" size={d * 0.26} color={INK} />
      <Text allowFontScaling={false} style={{ fontFamily: fonts.bodySemi, fontSize: d * 0.16, letterSpacing: d * 0.015, color: INK, marginTop: -d * 0.02 }}>{t('done.stamp')}</Text>
    </Animated.View>
  );
}
