// Yasal metinlere küçük bağlantılar (kayıt, abonelik ekranlarında)
import { router } from 'expo-router';
import React from 'react';
import { Pressable, Text, View, type ViewStyle } from 'react-native';
import { type TKey, useT } from '@/i18n';
import { colors, fonts } from '@/theme';

const DOCS: [string, TKey][] = [
  ['kosullar', 'legal.terms'],
  ['gizlilik', 'legal.privacy'],
  ['abonelik', 'legal.sub'],
];

export function LegalLinks({ docs = ['kosullar', 'gizlilik'], style }: { docs?: string[]; style?: ViewStyle }) {
  const t = useT();
  return (
    <View style={[{ flexDirection: 'row', flexWrap: 'wrap', justifyContent: 'center', columnGap: 16 }, style]}>
      {DOCS.filter(([id]) => docs.includes(id)).map(([id, key]) => (
        <Pressable key={id} accessibilityRole="link" onPress={() => router.push(`/legal/${id}`)} style={{ minHeight: 44, justifyContent: 'center' }}>
          <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 12, color: colors.textSoft, textDecorationLine: 'underline' }}>{t(key)}</Text>
        </Pressable>
      ))}
    </View>
  );
}
