// Ekiple tanışma (sadece bir kez): kütüphane kapısı açılır, Bilge el sallar, ekip tek tek sahneye girer.
import React, { useState } from 'react';
import { Modal, Pressable, Text, View } from 'react-native';
import { BookBuddy, type BuddyName } from '@/components/Crew';
import { LiveOwl } from '@/components/LiveOwl';
import { Enter, Particles } from '@/components/StoryFx';
import { type TKey, useT } from '@/i18n';
import { tap } from '@/lib/haptics';
import { useMascotOn } from '@/lib/motion';
import { useStories } from '@/lib/stories';
import { colors, fonts } from '@/theme';

const MEMBERS: { name: BuddyName; key: TKey; mood: 'wink' | 'think' | 'shy' }[] = [
  { name: 'nese', key: 'crew.nese' as TKey, mood: 'wink' },
  { name: 'merak', key: 'crew.merak' as TKey, mood: 'think' },
  { name: 'damla', key: 'crew.damla' as TKey, mood: 'shy' },
];

export function CrewIntro() {
  const t = useT();
  const on = useMascotOn();
  const met = useStories((s) => s.crewMet);
  const setMet = useStories((s) => s.setCrewMet);
  const [w, setW] = useState(360);
  if (!on || met) return null;
  return (
    <Modal transparent animationType="fade" onRequestClose={setMet}>
      <View onLayout={(e) => setW(e.nativeEvent.layout.width)} style={{ flex: 1, backgroundColor: 'rgba(10,6,8,0.88)', alignItems: 'center', justifyContent: 'center', padding: 20 }}>
        <Particles kind="stars" w={w} h={700} seed={5} count={22} />
        <View style={{ width: '100%', maxWidth: 440, borderRadius: 28, backgroundColor: colors.surface, borderWidth: 1, borderColor: colors.accentLine, padding: 22, alignItems: 'center', gap: 14 }}>
          <Enter kind="drop">
            <LiveOwl size={120} mood="wave" />
          </Enter>
          <Enter kind="slideUp" delay={300}>
            <Text style={{ fontFamily: fonts.display, fontSize: 24, lineHeight: 30, color: colors.text, textAlign: 'center' }}>{t('crew.welcome' as TKey)}</Text>
            <Text style={{ fontFamily: fonts.body, fontSize: 14.5, lineHeight: 21, color: colors.textMuted, textAlign: 'center', marginTop: 6 }}>{t('crew.intro' as TKey)}</Text>
          </Enter>
          <View style={{ flexDirection: 'row', justifyContent: 'space-around', width: '100%', marginTop: 4 }}>
            {MEMBERS.map((m, i) => (
              <Enter key={m.name} kind="drop" delay={900 + i * 450} style={{ alignItems: 'center', width: '32%' }}>
                <BookBuddy name={m.name} mood={m.mood} size={70} />
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 12, color: colors.text, textAlign: 'center', marginTop: 4 }}>{t(m.key).split(' · ')[0]}</Text>
                <Text style={{ fontFamily: fonts.body, fontSize: 11, color: colors.textMuted, textAlign: 'center' }}>{t(m.key).split(' · ')[1]}</Text>
              </Enter>
            ))}
          </View>
          <Enter kind="fade" delay={2400} style={{ width: '100%' }}>
            <Pressable
              accessibilityRole="button"
              onPress={() => {
                tap();
                setMet();
              }}
              style={({ pressed }) => ({ height: 52, borderRadius: 26, backgroundColor: colors.accent, alignItems: 'center', justifyContent: 'center', opacity: pressed ? 0.85 : 1, transform: [{ scale: pressed ? 0.97 : 1 }] })}
            >
              <Text style={{ fontFamily: fonts.bodySemi, fontSize: 16, color: colors.accentText }}>{t('crew.cta' as TKey)}</Text>
            </Pressable>
          </Enter>
        </View>
      </View>
    </Modal>
  );
}
