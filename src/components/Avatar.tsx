// Profil fotoğrafı (yoksa baş harf) + fotoğraf seçme
import * as ImagePicker from 'expo-image-picker';
import React from 'react';
import { Image, Pressable, Text, View } from 'react-native';
import { fonts, colors } from '@/theme';
import { Icon } from './ui';

export function Avatar({ uri, name, size = 64, color = colors.wine, radius }: { uri?: string; name: string; size?: number; color?: string; radius?: number }) {
  const r = radius ?? size * 0.34;
  if (uri) return <Image source={{ uri }} accessibilityIgnoresInvertColors style={{ width: size, height: size, borderRadius: r, backgroundColor: color }} />;
  return (
    <View style={{ width: size, height: size, borderRadius: r, backgroundColor: color, alignItems: 'center', justifyContent: 'center' }}>
      <Text style={{ fontFamily: fonts.display, fontSize: size * 0.44, color: colors.textBright }}>{name.trim()[0]?.toLocaleUpperCase('tr') ?? '?'}</Text>
    </View>
  );
}

/** Galeriden kare kırpılmış, küçültülmüş bir fotoğraf seçer (yükleme boyutu küçük kalsın diye) */
export async function pickPhoto(): Promise<string | null> {
  const res = await ImagePicker.launchImageLibraryAsync({
    mediaTypes: ['images'],
    allowsEditing: true,
    aspect: [1, 1],
    quality: 0.6,
  });
  if (res.canceled || !res.assets?.[0]) return null;
  return res.assets[0].uri;
}

export function AvatarPicker({ uri, name, onPick, label }: { uri?: string; name: string; onPick: (uri: string) => void; label: string }) {
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={label}
      onPress={async () => {
        const picked = await pickPhoto();
        if (picked) onPick(picked);
      }}
      style={{ alignItems: 'center', gap: 8 }}
    >
      <View>
        <Avatar uri={uri} name={name || '+'} size={96} radius={48} />
        <View style={{ position: 'absolute', right: 0, bottom: 0, width: 32, height: 32, borderRadius: 16, backgroundColor: colors.accent, alignItems: 'center', justifyContent: 'center', borderWidth: 3, borderColor: colors.bg }}>
          <Icon name="camera" size={15} color={colors.accentText} />
        </View>
      </View>
      <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 13, color: colors.accent }}>{label}</Text>
    </Pressable>
  );
}
