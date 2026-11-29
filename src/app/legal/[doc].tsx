// Yasal metinler: Gizlilik Politikası, Kullanım Koşulları, Abonelik ve İptal Koşulları.
// İçerik src/data/legal.json dosyasından gelir (kaynak: scripts/legal-src.py). Aynı metin internet sayfası olarak da yayınlanır.
import { router, useLocalSearchParams } from 'expo-router';
import React from 'react';
import { Text, View } from 'react-native';
import legal from '@/data/legal.json';
import { IconButton, Screen, T } from '@/components/ui';
import { useT } from '@/i18n';
import { useApp } from '@/store';
import { colors, fonts } from '@/theme';

export type LegalDoc = 'gizlilik' | 'kosullar' | 'abonelik';
type Doc = { title: string; updated: string; sections: { h: string; p: string[] }[] };

export default function LegalScreen() {
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const { doc } = useLocalSearchParams<{ doc: string }>();
  const d = (legal.docs as Record<string, Doc>)[doc ?? ''] ?? legal.docs.gizlilik;
  const back = () => (router.canGoBack() ? router.back() : router.replace('/'));

  return (
    <Screen scroll>
      <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12, marginTop: 8 }}>
        <IconButton name="chevron-back" label={t('common.back')} onPress={back} />
      </View>
      <Text accessibilityRole="header" style={{ fontFamily: fonts.display, fontSize: 26, lineHeight: 32, color: colors.text, marginTop: 14 }}>
        {d.title}
      </Text>
      <T v="small" style={{ marginTop: 6 }}>
        {t('legal.updated', { date: d.updated })}
      </T>
      {uiLang !== 'tr' && (
        <T v="small" style={{ marginTop: 6, color: colors.accent }}>
          {t('legal.trOnly')}
        </T>
      )}
      <View style={{ marginTop: 18, gap: 20, paddingBottom: 40 }}>
        {d.sections.map((s) => (
          <View key={s.h} style={{ gap: 8 }}>
            <Text accessibilityRole="header" style={{ fontFamily: fonts.bodySemi, fontSize: 16, color: colors.text }}>
              {s.h}
            </Text>
            {s.p.map((p, i) => (
              <T key={i} v="muted" style={{ fontSize: 14, lineHeight: 21 }}>
                {p}
              </T>
            ))}
          </View>
        ))}
      </View>
    </Screen>
  );
}
