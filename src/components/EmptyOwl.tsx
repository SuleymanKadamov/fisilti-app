// Boş ekranlar: Bilge duruma göre bir yüzle bekler (arama sonucu yoksa düşünür, kitaplık boşsa okur…).
// "Bilge'yi göster" kapalıysa eski anahtar deliği görseli kullanılır.
import React from 'react';
import { Pressable, View } from 'react-native';
import { BookBuddy, type BuddyMood, type BuddyName } from '@/components/Crew';
import { EmptyKeyhole } from '@/components/Keyhole';
import { LiveOwl, type OwlMood } from '@/components/LiveOwl';
import { Enter } from '@/components/StoryFx';
import { T } from '@/components/ui';
import { useMascotOn } from '@/lib/motion';
import { alpha, colors } from '@/theme';

export function EmptyOwl({ mood, title, text, buddy, onPress }: { mood: OwlMood; title?: string; text?: string; buddy?: { name: BuddyName; mood: BuddyMood }; onPress?: () => void }) {
  const on = useMascotOn();
  if (!on) return <EmptyKeyhole title={title} text={text} />;
  return (
    <Pressable disabled={!onPress} onPress={onPress} style={{ alignItems: 'center', marginTop: 28, gap: 8, paddingHorizontal: 20 }}>
      <Enter kind="zoom">
        <View style={{ width: buddy ? 210 : 150, height: 150, borderRadius: 75, backgroundColor: alpha(colors.accent, 0.08), borderWidth: 1, borderColor: alpha(colors.accent, 0.18), alignItems: 'center', justifyContent: 'center', marginBottom: 8, flexDirection: 'row', gap: 4 }}>
          <LiveOwl size={buddy ? 96 : 112} mood={mood} />
          {buddy && <BookBuddy name={buddy.name} mood={buddy.mood} size={78} />}
        </View>
      </Enter>
      {title && (
        <T v="heading" style={{ textAlign: 'center' }}>
          {title}
        </T>
      )}
      {text && (
        <T v="muted" style={{ textAlign: 'center', maxWidth: 320 }}>
          {text}
        </T>
      )}
    </Pressable>
  );
}
