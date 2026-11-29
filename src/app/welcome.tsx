// İlk açılış: 3D dönen kitap + uygulama dili seçimi
import { LinearGradient } from 'expo-linear-gradient';
import { router } from 'expo-router';
import React, { useEffect, useState } from 'react';
import { Animated, Easing, ScrollView, View, useWindowDimensions } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { BookCover, Floating } from '@/components/BookCover';
import { Button, Chip, T } from '@/components/ui';
import { WELCOME_BOOKS as BOOKS } from '@/data/books';
import { UI_LANGS, useT } from '@/i18n';
import { useReduceMotion } from '@/lib/motion';
import { useApp } from '@/store';
import { colors, paper } from '@/theme';

function SpinningBook({ width }: { width: number }) {
  const v = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    if (reduce) {
      v.setValue(1);
      return;
    }
    const loop = Animated.loop(
      Animated.sequence([
        Animated.timing(v, { toValue: 1, duration: 3500, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
        Animated.timing(v, { toValue: 0, duration: 3500, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
      ]),
    );
    loop.start();
    return () => loop.stop();
  }, [v, reduce]);
  const rotateY = v.interpolate({ inputRange: [0, 1], outputRange: ['-26deg', '-10deg'] });
  const rotateX = v.interpolate({ inputRange: [0, 1], outputRange: ['12deg', '6deg'] });
  return (
    <Floating distance={14}>
      <Animated.View style={{ transform: [{ perspective: 900 }, { rotateX }, { rotateY }] }}>
        <View style={{ position: 'absolute', top: 6, bottom: 6, right: -10, width: 14, backgroundColor: paper.leafA, borderTopRightRadius: 6, borderBottomRightRadius: 6 }} />
        <BookCover book={BOOKS[0]} width={width} />
      </Animated.View>
    </Floating>
  );
}

export default function Welcome() {
  useApp((s) => s.catalogRev); // kitaplar yenilenince ekran yeniden çizilsin
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const setUiLang = useApp((s) => s.setUiLang);
  const { height } = useWindowDimensions();
  const floaters = [BOOKS[1], BOOKS[2], BOOKS[3]];
  const stageH = Math.min(420, Math.max(170, height * (height < 640 ? 0.34 : 0.46))); // küçük ekranda düğme de görünsün

  return (
    <LinearGradient colors={[colors.threshold, colors.bg, colors.bgAbyss]} locations={[0, 0.55, 1]} style={{ flex: 1 }}>
      <SafeAreaView style={{ flex: 1 }}>
        <ScrollView contentContainerStyle={{ flexGrow: 1 }} showsVerticalScrollIndicator={false}>
          <View style={{ flexGrow: 1, width: '100%', maxWidth: 560, alignSelf: 'center', paddingHorizontal: 24, paddingBottom: 24 }}>
          {/* arayüz dili */}
          <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8, justifyContent: 'center', marginTop: 8 }}>
            {UI_LANGS.map((l) => (
              <Chip key={l.id} label={l.label} active={uiLang === l.id} onPress={() => setUiLang(l.id)} />
            ))}
          </View>

          <View style={{ height: stageH, alignItems: 'center', justifyContent: 'center' }}>
            <View style={{ position: 'absolute', left: 0, top: 30, opacity: 0.5, transform: [{ rotate: '-14deg' }] }}>
              <Floating delay={600} duration={3000}>
                <BookCover book={floaters[0]} width={66} />
              </Floating>
            </View>
            <View style={{ position: 'absolute', right: 4, top: 6, opacity: 0.55, transform: [{ rotate: '12deg' }] }}>
              <Floating delay={200} duration={2400}>
                <BookCover book={floaters[1]} width={58} />
              </Floating>
            </View>
            <View style={{ position: 'absolute', right: 24, bottom: 6, opacity: 0.45, transform: [{ rotate: '-8deg' }] }}>
              <Floating delay={900} duration={2800}>
                <BookCover book={floaters[2]} width={52} />
              </Floating>
            </View>
            <SpinningBook width={Math.min(190, (stageH - 24) / 1.45)} />
          </View>

          <View style={{ gap: 14, marginTop: 4 }}>
            <T v="display" style={{ fontSize: 38, lineHeight: 42 }}>
              {t('welcome.title')}
            </T>
            <T style={{ color: colors.textOnTint, lineHeight: 23 }}>{t('welcome.sub')}</T>
          </View>
          <View style={{ flexGrow: 1, minHeight: 20 }} />
          <Button title={t('welcome.start')} onPress={() => router.push('/signup')} />
          </View>
        </ScrollView>
      </SafeAreaView>
    </LinearGradient>
  );
}
