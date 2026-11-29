// Dokununca 3D olarak açılan kitap. Kapak sola doğru döner, sayfalar tek tek çevrilir.
import React, { useEffect, useState } from 'react';
import { Animated, Easing, Text, View } from 'react-native';
import type { Book } from '@/data/books';
import { useT } from '@/i18n';
import { pageTurn } from '@/lib/haptics';
import { reduceMotion } from '@/lib/motion';
import { fonts, colors, paper, readerThemes } from '@/theme';
import { BookCover } from './BookCover';

export function Book3D({
  book,
  width = 200,
  open,
  previewText,
  footer,
  title,
  onOpened,
}: {
  book: Book;
  width?: number;
  open: boolean;
  previewText: string;
  footer?: string;
  title?: string;
  onOpened?: () => void;
}) {
  const height = width * 1.45;
  const t = useT();
  const cover = useState(() => new Animated.Value(0))[0];
  const pages = [useState(() => new Animated.Value(0))[0], useState(() => new Animated.Value(0))[0], useState(() => new Animated.Value(0))[0]];

  useEffect(() => {
    const to = open ? 1 : 0;
    // "Hareketi azalt" açıksa kitap dönmeden doğrudan okuyucuya geçilir
    if (reduceMotion()) {
      [cover, ...pages].forEach((v) => v.setValue(to));
      if (open) {
        pageTurn();
        onOpened?.();
      }
      return;
    }
    const cfg = (v: Animated.Value, delay: number) =>
      Animated.timing(v, { toValue: to, duration: 1000, delay, easing: Easing.bezier(0.2, 0.8, 0.2, 1), useNativeDriver: true });
    if (open) {
      pageTurn();
      setTimeout(pageTurn, 220);
      setTimeout(pageTurn, 380);
    }
    Animated.parallel([cfg(cover, 0), cfg(pages[0], 90), cfg(pages[1], 180), cfg(pages[2], 270)]).start(({ finished }) => {
      if (finished && open) onOpened?.();
    });
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [open]);

  const rot = (v: Animated.Value, end: number) => v.interpolate({ inputRange: [0, 1], outputRange: ['0deg', `${end}deg`] });
  // kitap açılınca biraz sağa kayar ki ortada dursun
  const shift = cover.interpolate({ inputRange: [0, 1], outputRange: [0, width / 2] });
  const frontOpacity = cover.interpolate({ inputRange: [0, 0.49, 0.5, 1], outputRange: [1, 1, 0, 0] });
  const backOpacity = cover.interpolate({ inputRange: [0, 0.49, 0.5, 1], outputRange: [0, 0, 1, 1] });

  const leaf = { position: 'absolute' as const, left: 0, top: 0, width, height, transformOrigin: 'left center' };

  return (
    <Animated.View style={{ width, height, transform: [{ translateX: shift }] }}>
      {/* sabit sayfa: kitabın ilk satırları */}
      <View style={{ ...leaf, backgroundColor: paper.page, borderRadius: 4, padding: width * 0.1, borderTopRightRadius: 12, borderBottomRightRadius: 12 }}>
        <Text allowFontScaling={false} style={{ fontFamily: fonts.display, fontSize: 11, letterSpacing: 1.5, color: paper.label }}>{t('book.firstChapter')}</Text>
        <Text allowFontScaling={false} numberOfLines={12} style={{ marginTop: 10, fontFamily: fonts.reading, fontSize: width * 0.062, lineHeight: width * 0.1, color: readerThemes.sepya.fg }}>
          {previewText}
        </Text>
      </View>

      {/* çevrilen sayfalar */}
      {pages
        .slice()
        .reverse()
        .map((p, i) => (
          <Animated.View
            key={i}
            style={{
              ...leaf,
              backgroundColor: [paper.leafA, paper.leafB, paper.page][i],
              borderRadius: 4,
              borderTopRightRadius: 12,
              borderBottomRightRadius: 12,
              transform: [{ perspective: 1400 }, { rotateY: rot(p, [-152, -160, -166][i]) }],
            }}
          />
        ))}

      {/* kapak: önü ve iç yüzü */}
      <Animated.View style={{ ...leaf, transform: [{ perspective: 1400 }, { rotateY: rot(cover, -172) }] }}>
        <Animated.View style={{ position: 'absolute', inset: 0, opacity: frontOpacity }}>
          <BookCover book={book} width={width} title={title} />
        </Animated.View>
        <Animated.View
          style={{
            position: 'absolute',
            inset: 0,
            opacity: backOpacity,
            backgroundColor: colors.wineDeep,
            borderRadius: width * 0.08,
            padding: width * 0.1,
            justifyContent: 'flex-end',
            transform: [{ scaleX: -1 }],
          }}
        >
          <Text allowFontScaling={false} style={{ fontFamily: fonts.display, fontSize: 13, color: colors.textSoft }}>{footer ?? t('book.enjoy')}</Text>
        </Animated.View>
      </Animated.View>
    </Animated.View>
  );
}
