// Kitap kapağı: 1) admin panelinden yüklenen gerçek kapak 2) uygulamayla gelen illüstrasyon + yazı 3) renkli kapak + yazı
import { LinearGradient } from 'expo-linear-gradient';
import React, { useEffect, useState } from 'react';
import { Animated, Easing, Image, Pressable, Text, View, type ViewStyle } from 'react-native';
import type { Book } from '@/data/books';
import { COVER_ART } from '@/data/coverArt';
import { FinishStamp } from '@/components/FinishStamp';
import { catKey, useT } from '@/i18n';
import { tap } from '@/lib/haptics';
import { reduceMotion, useReduceMotion, useScreenActive } from '@/lib/motion';
import { useApp } from '@/store';
import { alpha, colors, fonts, shade } from '@/theme';

const COVER_VEIL = [alpha(colors.black, 0.25), alpha(colors.black, 0), alpha(colors.black, 0), alpha(colors.black, 0.72)] as const;

function BookCoverImpl({
  book,
  width = 108,
  title,
  tilt = 0,
  style,
  onPress,
}: {
  book: Book;
  width?: number;
  title?: string;
  tilt?: number; // derece: 3D eğim
  style?: ViewStyle;
  onPress?: () => void;
}) {
  const height = width * 1.45;
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const done = useApp((s) => !!s.finished[s.activeProfileId ?? '_']?.[book.id]); // bu profil bitirdi mi
  const shown = title ?? book.editions[uiLang]?.title ?? book.title;
  const upper = (x: string) => x.toLocaleUpperCase(uiLang === 'tr' ? 'tr' : 'en');
  const scale = useState(() => new Animated.Value(1))[0];
  const big = width >= 150;
  const art = COVER_ART[book.id];
  const maxBadges = width < 150 ? 2 : 3;
  // önce kullanıcının dili, sonra diğerleri
  const langs = (Object.keys(book.editions) as string[]).sort((x, y) => (y === uiLang ? 1 : 0) - (x === uiLang ? 1 : 0));
  // uzun kelimeler kapağa sığsın diye yazı boyutu kelime uzunluğuna göre küçülür
  const longest = Math.max(...shown.split(/\s+/).map((w) => w.length));
  const titleSize = Math.min(width * (big ? 0.16 : 0.15), (width * 0.78) / (longest * 0.64));
  const content = (
    <Animated.View
      style={[
        {
          width,
          height,
          borderRadius: width * 0.08,
          overflow: 'hidden',
          // eğim yoksa 3B dönüşüm yok (Android'de her kapak için ayrı katman çizdirip kaydırmayı yavaşlatıyordu)
          transform: tilt ? [{ perspective: 800 }, { rotateY: `${tilt}deg` }, { scale }] : [{ scale }],
          shadowColor: colors.black,
          shadowOpacity: 0.5,
          shadowRadius: big ? 18 : 10,
          shadowOffset: { width: 0, height: big ? 12 : 6 },
          elevation: big ? 8 : 3,
        },
        style,
      ]}
    >
      {book.coverUrl ? (
        <Image source={{ uri: book.coverUrl }} style={{ flex: 1, backgroundColor: book.color }} resizeMode="cover" resizeMethod="resize" accessibilityLabel={shown} />
      ) : art ? (
        <View style={{ flex: 1 }}>
          <Image source={art} style={{ position: 'absolute', left: 0, top: 0, width, height }} resizeMode="cover" resizeMethod="resize" accessibilityLabel={shown} />
          <LinearGradient colors={COVER_VEIL} locations={[0, 0.2, 0.55, 1]} style={{ flex: 1, padding: width * 0.1, justifyContent: 'space-between' }}>
            <View style={{ position: 'absolute', left: 0, top: 0, bottom: 0, width: width * 0.05, backgroundColor: colors.spine }} />
            <Text allowFontScaling={false} numberOfLines={1} style={{ fontFamily: fonts.bodyMedium, fontSize: Math.max(8, width * 0.065), letterSpacing: 1.2, marginRight: langs.length ? width * 0.3 : 0, color: colors.white, opacity: 0.85 }}>
              {upper(t(catKey(book.categories[0])))}
            </Text>
            <View style={{ gap: width * 0.04 }}>
              <Text allowFontScaling={false} numberOfLines={4} style={{ fontFamily: fonts.display, fontSize: titleSize, lineHeight: titleSize * 1.08, color: colors.white, textShadowColor: colors.dimStrong, textShadowRadius: 8 }}>
                {shown}
              </Text>
              <Text allowFontScaling={false} numberOfLines={1} style={{ fontFamily: fonts.bodyMedium, fontSize: Math.max(7, width * 0.055), letterSpacing: 1, color: colors.white, opacity: 0.8 }}>
                {upper(book.author)}
              </Text>
            </View>
          </LinearGradient>
        </View>
      ) : (
      <LinearGradient colors={[shade(book.color, -0.15), book.color, shade(book.color, 0.3)]} start={{ x: 0, y: 0 }} end={{ x: 1, y: 1 }} style={{ flex: 1, padding: width * 0.1, justifyContent: 'space-between' }}>
        {/* kitap sırtı gölgesi */}
        <View style={{ position: 'absolute', left: 0, top: 0, bottom: 0, width: width * 0.06, backgroundColor: colors.spine }} />
        <Text allowFontScaling={false} numberOfLines={1} style={{ fontFamily: fonts.bodyMedium, fontSize: Math.max(8, width * 0.065), letterSpacing: 1.2, marginRight: langs.length ? width * 0.3 : 0, color: book.ink, opacity: 0.8 }}>
          {upper(t(catKey(book.categories[0])))}
        </Text>
        <View style={{ gap: width * 0.05 }}>
          <Text allowFontScaling={false} numberOfLines={4} style={{ fontFamily: fonts.display, fontSize: titleSize, lineHeight: titleSize * 1.08, color: book.ink }}>
            {shown}
          </Text>
          <Text allowFontScaling={false} numberOfLines={1} style={{ fontFamily: fonts.bodyMedium, fontSize: Math.max(7, width * 0.055), letterSpacing: 1, color: book.ink, opacity: 0.75 }}>
            {upper(book.author)}
          </Text>
        </View>
      </LinearGradient>
      )}
      {/* kitabın hangi dillerde olduğu: kendi dilin varsa vurgulu */}
      {langs.length > 0 && width >= 70 && (
        <View
          accessibilityLabel={langs.join(', ')}
          style={{ position: 'absolute', top: width * 0.06, right: width * 0.06, flexDirection: 'row', gap: 3 }}
        >
          {langs.slice(0, maxBadges).map((l) => (
            <View key={l} style={{ paddingHorizontal: Math.max(4, width * 0.035), paddingVertical: 2, borderRadius: 6, backgroundColor: l === uiLang ? colors.accent : colors.dimStrong }}>
              <Text allowFontScaling={false} style={{ fontFamily: fonts.bodySemi, fontSize: Math.max(8, width * 0.07), letterSpacing: 0.4, color: l === uiLang ? colors.accentText : colors.white }}>{l.toUpperCase()}</Text>
            </View>
          ))}
          {langs.length > maxBadges && (
            <View style={{ paddingHorizontal: 4, paddingVertical: 2, borderRadius: 6, backgroundColor: colors.dimStrong }}>
              <Text allowFontScaling={false} style={{ fontFamily: fonts.bodySemi, fontSize: Math.max(8, width * 0.07), color: colors.white }}>+{langs.length - maxBadges}</Text>
            </View>
          )}
        </View>
      )}
      {done && (
        <View pointerEvents="none" style={width < 64 ? { position: 'absolute', right: width * 0.06, bottom: width * 0.06 } : { position: 'absolute', right: width * 0.04, top: height * 0.2 }}>
          <FinishStamp size={width < 64 ? width : width * 0.4} />
        </View>
      )}
    </Animated.View>
  );
  if (!onPress) return content;
  return (
    <Pressable
      accessibilityRole="button"
      accessibilityLabel={book.title}
      onPressIn={() => !reduceMotion() && Animated.spring(scale, { toValue: 0.96, useNativeDriver: true }).start()}
      onPressOut={() => !reduceMotion() && Animated.spring(scale, { toValue: 1, useNativeDriver: true }).start()}
      onPress={() => {
        tap();
        onPress();
      }}
    >
      {content}
    </Pressable>
  );
}

/** Havada hafifçe süzülme animasyonu */
export function Floating({ children, distance = 12, duration = 2600, delay = 0 }: { children: React.ReactNode; distance?: number; duration?: number; delay?: number }) {
  const v = useState(() => new Animated.Value(0))[0];
  const onScreen = useScreenActive(); // başka sekmedeyken dur
  const reduce = useReduceMotion() || !onScreen;
  useEffect(() => {
    if (reduce) {
      v.setValue(0);
      return;
    }
    const loop = Animated.loop(
      Animated.sequence([
        Animated.timing(v, { toValue: 1, duration, delay, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
        Animated.timing(v, { toValue: 0, duration, easing: Easing.inOut(Easing.sin), useNativeDriver: true }),
      ]),
    );
    loop.start();
    return () => loop.stop();
  }, [v, duration, delay, reduce]);
  const translateY = v.interpolate({ inputRange: [0, 1], outputRange: [0, -distance] });
  return <Animated.View style={{ transform: [{ translateY }] }}>{children}</Animated.View>;
}

/** Aynı kitap/ölçü/başlıkla tekrar çizilmez (raflar ve listeler kaydırılırken gereksiz iş yapılmasın).
 *  onPress her çizimde yeni bir fonksiyon olsa da hep aynı kitaba gider, karşılaştırmaya katılmaz. */
export const BookCover = React.memo(
  BookCoverImpl,
  (a, b) => a.book === b.book && a.width === b.width && a.title === b.title && a.tilt === b.tilt && a.style === b.style && !!a.onPress === !!b.onPress,
);
