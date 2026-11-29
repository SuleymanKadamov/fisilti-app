// Çocuk modu ana sayfa
import { router } from 'expo-router';
import React, { useEffect, useState } from 'react';
import { Animated, Easing, Image, Pressable, ScrollView, Text, useWindowDimensions, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { KidsScene, Owl } from '@/components/Mascots';
import { PinPad } from '@/components/PinPad';
import { Icon } from '@/components/ui';
import { bookTitle, kidsBooks, pickLang } from '@/data/books';
import { COVER_ART } from '@/data/coverArt';
import { useT } from '@/i18n';
import { press } from '@/lib/haptics';
import { useReduceMotion } from '@/lib/motion';
import { KIDS_DAILY_LIMIT_MIN, today, useActiveProfile, useApp } from '@/store';
import { fonts, kids, shade } from '@/theme';

type Age = '3-5' | '6-8' | '9-12';
const AGES: Age[] = ['3-5', '6-8', '9-12'];

function Bouncy({ children }: { children: React.ReactNode }) {
  const v = useState(() => new Animated.Value(0))[0];
  const reduce = useReduceMotion();
  useEffect(() => {
    if (reduce) {
      v.setValue(0.5);
      return;
    }
    const loop = Animated.loop(
      Animated.sequence([
        Animated.timing(v, { toValue: 1, duration: 1500, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
        Animated.timing(v, { toValue: 0, duration: 1500, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
      ]),
    );
    loop.start();
    return () => loop.stop();
  }, [v, reduce]);
  return (
    <Animated.View
      style={{
        transform: [
          { translateY: v.interpolate({ inputRange: [0, 1], outputRange: [0, -10] }) },
          { rotate: v.interpolate({ inputRange: [0, 1], outputRange: ['-4deg', '4deg'] }) },
        ],
      }}
    >
      {children}
    </Animated.View>
  );
}

function Cloud({ style }: { style: object }) {
  return <View style={[{ position: 'absolute', height: 46, borderRadius: 23, backgroundColor: kids.cloud }, style]} />;
}

export default function KidsHome() {
  useApp((s) => s.catalogRev); // kitaplar yenilenince ekran yeniden çizilsin
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const profile = useActiveProfile();
  const pid = profile?.id ?? '_';
  const stars = useApp((s) => s.stars[pid] ?? 0);
  const usedSec = useApp((s) => s.activity[pid]?.[today()] ?? 0);
  const { play, setSleep, setActiveProfile } = useApp.getState();
  const [age, setAge] = useState<Age | 'all'>('all');
  const [exitOpen, setExitOpen] = useState(false);

  const leftMin = Math.max(0, KIDS_DAILY_LIMIT_MIN - Math.floor(usedSec / 60));
  const books = age === 'all' ? kidsBooks : kidsBooks.filter((b) => b.kids?.ageGroup === age);
  // geniş ekranda (tablet/bilgisayar) masallar alt alta dizilir, telefonda yana kaydırılır
  const wide = useWindowDimensions().width >= 700;
  // gökyüzü rengindeki kapak zemine karışmasın
  const cardColor = (c: string) => (c.toLowerCase() === kids.sky.toLowerCase() ? kids.skyDeep : c);
  const nextStar = 3 - (stars % 3);

  // uyku masalı: en küçük yaş grubundaki (yoksa herhangi) masallardan biri, her gün başka biri
  const bedtimePool = kidsBooks.filter((b) => b.kids?.ageGroup === '3-5').length ? kidsBooks.filter((b) => b.kids?.ageGroup === '3-5') : kidsBooks;
  const [dayNo] = useState(() => Math.floor(Date.now() / 86400000));
  const bedtimeBook = bedtimePool.length ? bedtimePool[dayNo % bedtimePool.length] : undefined;

  const openBook = (id: string) => {
    press();
    router.push(`/kids/read/${id}`);
  };

  return (
    <View style={{ flex: 1, backgroundColor: kids.sky }}>
      <Cloud style={{ left: -40, top: 120, width: 150 }} />
      <Cloud style={{ right: -30, top: 70, width: 120 }} />
      <Cloud style={{ right: 60, top: 420, width: 90, opacity: 0.6 }} />
      <SafeAreaView style={{ flex: 1 }}>
        <ScrollView contentContainerStyle={{ paddingBottom: 30 }}>
          <View style={{ width: '100%', maxWidth: 720, alignSelf: 'center', paddingHorizontal: 20 }}>
            <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', marginTop: 10 }}>
              <View style={{ flexDirection: 'row', alignItems: 'center', gap: 10, flex: 1 }}>
                <View style={{ width: 54, height: 54, borderRadius: 27, backgroundColor: kids.yellow, borderWidth: 3, borderColor: kids.white, alignItems: 'center', justifyContent: 'center' }}>
                  <Owl size={36} />
                </View>
                <Text numberOfLines={1} style={{ fontFamily: fonts.kidsHeavy, fontSize: 24, color: kids.navy, flexShrink: 1 }}>
                  {t('kids.hello', { name: profile?.name ?? '' })}
                </Text>
              </View>
              <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8 }}>
                <View style={{ flexDirection: 'row', alignItems: 'center', gap: 6, minHeight: 44, paddingHorizontal: 14, borderRadius: 20, backgroundColor: kids.white }}>
                  <Icon name="star" size={20} color={kids.star} />
                  <Text style={{ fontFamily: fonts.kids, fontSize: 18, color: kids.starInk }}>{stars}</Text>
                </View>
                <Pressable accessibilityRole="button" accessibilityLabel={t('kids.exit')} onPress={() => setExitOpen(true)} style={{ width: 44, height: 44, borderRadius: 22, backgroundColor: kids.veil, alignItems: 'center', justifyContent: 'center' }}>
                  <Icon name="lock-closed" size={18} color={kids.navy} />
                </Pressable>
              </View>
            </View>

            {/* baykuşun mesajı */}
            <View style={{ marginTop: 22, borderRadius: 28, backgroundColor: kids.white, padding: 18, flexDirection: 'row', gap: 14, alignItems: 'center', shadowColor: kids.skyShadow, shadowOpacity: 1, shadowRadius: 0, shadowOffset: { width: 0, height: 8 }, elevation: 4 }}>
              <Bouncy>
                <Owl size={88} />
              </Bouncy>
              <View style={{ flex: 1, gap: 6 }}>
                <Text style={{ fontFamily: fonts.kidsMedium, fontSize: 15, color: kids.muted }}>{t('kids.owl')}</Text>
                <Text style={{ fontFamily: fonts.kids, fontSize: 19, lineHeight: 23, color: kids.navy }}>
                  {leftMin === 0 ? t('kids.done') : t('kids.moreForBadge', { n: nextStar })}
                </Text>
                <View style={{ flexDirection: 'row', gap: 6 }}>
                  {[0, 1, 2].map((i) => (
                    <View key={i} style={{ width: 26, height: 10, borderRadius: 5, backgroundColor: i < stars % 3 ? kids.green : kids.track }} />
                  ))}
                </View>
              </View>
            </View>

            <ScrollView horizontal showsHorizontalScrollIndicator={false} style={{ marginTop: 20, marginHorizontal: -20 }} contentContainerStyle={{ gap: 8, paddingHorizontal: 20 }}>
              {[{ id: 'all' as const, label: t('common.any') }, ...AGES.map((a) => ({ id: a, label: t('kids.age', { a: a.replace('-', '–') }) }))].map((a) => {
                const on = age === a.id;
                return (
                  <Pressable key={a.id} accessibilityRole="button" accessibilityState={{ selected: on }} onPress={() => setAge(a.id)} style={{ minHeight: 46, paddingHorizontal: 18, borderRadius: 23, backgroundColor: on ? kids.navy : kids.white, justifyContent: 'center' }}>
                    <Text style={{ fontFamily: fonts.kids, fontSize: 16, color: on ? kids.white : kids.navy }}>{a.label}</Text>
                  </Pressable>
                );
              })}
            </ScrollView>

            <Text style={{ fontFamily: fonts.kidsHeavy, fontSize: 24, color: kids.navy, marginTop: 22, marginBottom: 12 }}>{t('kids.stories')}</Text>
            <ScrollView
              horizontal={!wide}
              scrollEnabled={!wide}
              showsHorizontalScrollIndicator={false}
              style={{ marginHorizontal: -20 }}
              contentContainerStyle={{ gap: 16, paddingHorizontal: 20, paddingBottom: 18, ...(wide ? { flexDirection: 'row', flexWrap: 'wrap', rowGap: 22 } : null) }}
            >
              {books.map((b, i) => (
                <Pressable key={b.id} accessibilityRole="button" accessibilityLabel={bookTitle(b, uiLang)} accessibilityState={{ disabled: leftMin === 0 }} onPress={() => openBook(b.id)} disabled={leftMin === 0} style={{ width: 160, gap: 8, opacity: leftMin === 0 ? 0.5 : 1 }}>
                  <View
                    style={{
                      height: 200,
                      borderRadius: 28,
                      backgroundColor: cardColor(b.color),
                      overflow: 'hidden',
                      justifyContent: 'flex-end',
                      transform: [{ perspective: 700 }, { rotateY: `${[10, -4, -12][i % 3]}deg` }, { rotateX: '4deg' }],
                      shadowColor: shade(cardColor(b.color), 0.25),
                      shadowOpacity: 1,
                      shadowRadius: 0,
                      shadowOffset: { width: 0, height: 10 },
                      elevation: 6,
                    }}
                  >
                    {COVER_ART[b.id] || b.coverUrl ? (
                      <Image source={COVER_ART[b.id] ?? { uri: b.coverUrl }} style={{ position: 'absolute', left: 0, right: 0, top: 0, bottom: 0 }} resizeMode="cover" />
                    ) : (
                      <>
                        <View style={{ position: 'absolute', left: 0, right: 0, top: 0 }}>
                          <KidsScene seed={b.id} color={cardColor(b.color)} height={118} />
                        </View>
                        <Text numberOfLines={3} style={{ fontFamily: fonts.kidsHeavy, fontSize: 19, lineHeight: 21, color: b.ink, padding: 14 }}>
                          {bookTitle(b, uiLang)}
                        </Text>
                      </>
                    )}
                  </View>
                  <Text style={{ fontFamily: fonts.kidsMedium, fontSize: 14, color: kids.muted }}>
                    {t('common.min', { n: Math.max(1, Math.round((b.editions[pickLang(b, uiLang)]?.chapters[0]?.durationSec ?? 60) / 60)) })} · {t('kids.age', { a: (b.kids?.ageGroup ?? '').replace('-', '–') })}
                  </Text>
                </Pressable>
              ))}
            </ScrollView>

            <Pressable
              accessibilityRole="button"
              accessibilityState={{ disabled: leftMin === 0 || !bedtimeBook }}
              disabled={leftMin === 0 || !bedtimeBook}
              onPress={() => {
                if (!bedtimeBook) return;
                press();
                play(bedtimeBook.id, { lang: pickLang(bedtimeBook, uiLang), chapter: 0 });
                setSleep('chapter');
                router.push(`/kids/read/${bedtimeBook.id}`);
              }}
              style={{ marginTop: 18, minHeight: 74, borderRadius: 37, backgroundColor: kids.navy, flexDirection: 'row', alignItems: 'center', justifyContent: 'center', gap: 12, shadowColor: kids.navyShadow, shadowOpacity: 1, shadowRadius: 0, shadowOffset: { width: 0, height: 8 }, elevation: 6, opacity: leftMin === 0 || !bedtimeBook ? 0.5 : 1 }}
            >
              <Icon name="moon" size={26} color={kids.moon} />
              <Text style={{ fontFamily: fonts.kidsHeavy, fontSize: 21, color: kids.white }}>{t('kids.bedtime')}</Text>
            </Pressable>
            <Text style={{ textAlign: 'center', marginTop: 14, fontFamily: fonts.kidsMedium, fontSize: 15, color: kids.muted }}>{t('kids.left', { n: leftMin })}</Text>
          </View>
        </ScrollView>
      </SafeAreaView>

      <PinPad
        visible={exitOpen}
        title={t('pin.exit')}
        onClose={() => setExitOpen(false)}
        onSuccess={() => {
          setExitOpen(false);
          setActiveProfile(null);
          router.replace('/profiles');
        }}
      />
    </View>
  );
}
