// Ana sayfanın üstündeki vitrin: kendiliğinden kayan büyük kartlar (her 5 saniyede bir).
// Kullanıcı elle kaydırınca otomatik geçiş bir süre durur; "Hareketi azalt" açıksa hiç kaymaz.
import { LinearGradient } from 'expo-linear-gradient';
import { type Href, router } from 'expo-router';
import React, { useEffect, useMemo, useRef, useState } from 'react';
import { type NativeScrollEvent, type NativeSyntheticEvent, ScrollView, type ScrollViewInstance, Text, View } from 'react-native';
import { booksOfAuthor } from '@/data/authors';
import { adultBooks, type Book, getBook } from '@/data/books';
import { type TKey, useT } from '@/i18n';
import { useReduceMotion, useScreenActive } from '@/lib/motion';
import { useApp } from '@/store';
import { colors, fonts, shade } from '@/theme';
import { BookCover } from './BookCover';
import { Icon, Tap } from './ui';

type Slide = { key: string; book: Book; kicker: TKey; title: string; sub: string; href: Href };

export const Featured = React.memo(function Featured() {
  const t = useT();
  const rev = useApp((s) => s.catalogRev);
  const uiLang = useApp((s) => s.uiLang);
  const onScreen = useScreenActive(); // başka sekmedeyken dur
  const reduce = useReduceMotion() || !onScreen;
  const [w, setW] = useState(0);
  const [page, setPage] = useState(0);
  const ref = useRef<ScrollViewInstance>(null);
  const pausedUntil = useRef(0);

  // kartlar sadece katalog ya da dil değişince hesaplanır (5 saniyelik geçişte tekrar hesaplanmaz)
  const slides = useMemo(() => {
    const out: Slide[] = [];
    const sa = booksOfAuthor('sabahattin-ali');
    const kmm = getBook('kurk-mantolu-madonna');
    if (kmm && sa.length > 1) out.push({ key: 'sa', book: kmm, kicker: 'feat.authorKicker', title: 'Sabahattin Ali', sub: t('feat.authorSub', { n: sa.length }), href: '/author/sabahattin-ali' });
    const det = adultBooks.filter((b) => b.categories.includes('polisiye'));
    const detCover = getBook('hound-baskervilles') ?? getBook('sherlock-holmes') ?? det[0];
    if (detCover && det.length) out.push({ key: 'det', book: detCover, kicker: 'feat.detKicker', title: t('feat.detTitle'), sub: t('feat.detSub', { n: det.length }), href: '/explore?cat=polisiye' });
    const qod = booksOfAuthor('abdulla-qodiriy');
    const ok = getBook('otkan-kunlar');
    if (ok && qod.length) out.push({ key: 'uz', book: ok, kicker: 'feat.uzKicker', title: t('feat.uzTitle'), sub: t('feat.uzSub'), href: '/author/abdulla-qodiriy' });
    const sem = getBook('semaver');
    if (sem) out.push({ key: 'new', book: sem, kicker: 'feat.newKicker', title: t('feat.newTitle'), sub: t('feat.newSub'), href: '/explore' });
    return out;
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [rev, uiLang]);

  const n = slides.length;
  useEffect(() => {
    if (reduce || n < 2 || !w) return;
    const id = setInterval(() => {
      if (Date.now() < pausedUntil.current) return;
      setPage((p) => {
        const next = (p + 1) % n;
        ref.current?.scrollTo({ x: next * w, animated: true });
        return next;
      });
    }, 5000);
    return () => clearInterval(id);
  }, [reduce, n, w]);

  if (!n) return null;
  const onEnd = (e: NativeSyntheticEvent<NativeScrollEvent>) => {
    if (!w) return;
    setPage(Math.round(e.nativeEvent.contentOffset.x / w));
  };

  return (
    <View style={{ marginTop: 20 }} onLayout={(e) => setW(e.nativeEvent.layout.width)}>
      {w > 0 && (
        <ScrollView
          ref={ref}
          horizontal
          pagingEnabled
          showsHorizontalScrollIndicator={false}
          onScrollBeginDrag={() => (pausedUntil.current = Date.now() + 12000)}
          onMomentumScrollEnd={onEnd}
          onScrollEndDrag={onEnd}
          scrollEventThrottle={16}
        >
          {slides.map((s) => (
            <Tap key={s.key} accessibilityLabel={`${t(s.kicker)}: ${s.title}. ${s.sub}`} onPress={() => router.push(s.href)} style={{ width: w }}>
              <LinearGradient
                colors={[shade(s.book.color, 0.75), shade(s.book.color, 0.35), colors.surface]}
                locations={[0, 0.55, 1]}
                start={{ x: 0, y: 0 }}
                end={{ x: 1, y: 1 }}
                style={{ height: 176, borderRadius: 24, padding: 18, flexDirection: 'row', alignItems: 'center', gap: 14, overflow: 'hidden', borderWidth: 1, borderColor: colors.veil }}
              >
                <View style={{ flex: 1, gap: 6 }}>
                  <Text style={{ fontFamily: fonts.bodySemi, fontSize: 11, letterSpacing: 1.2, color: colors.accent, textTransform: 'uppercase' }}>{t(s.kicker)}</Text>
                  <Text numberOfLines={2} style={{ fontFamily: fonts.display, fontSize: 24, lineHeight: 28, color: colors.textBright }}>
                    {s.title}
                  </Text>
                  <Text numberOfLines={2} style={{ fontFamily: fonts.body, fontSize: 13, lineHeight: 18, color: colors.textOnTintStrong }}>
                    {s.sub}
                  </Text>
                  <View style={{ flexDirection: 'row', alignItems: 'center', gap: 4, marginTop: 4 }}>
                    <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: colors.accent }}>{t('feat.cta')}</Text>
                    <Icon name="arrow-forward" size={14} color={colors.accent} />
                  </View>
                </View>
                <View style={{ transform: [{ rotate: '6deg' }] }}>
                  <BookCover book={s.book} width={92} />
                </View>
              </LinearGradient>
            </Tap>
          ))}
        </ScrollView>
      )}
      {n > 1 && (
        <View style={{ flexDirection: 'row', justifyContent: 'center', gap: 6, marginTop: 10 }} accessibilityElementsHidden importantForAccessibility="no-hide-descendants">
          {slides.map((s, i) => (
            <View key={s.key} style={{ width: i === page ? 18 : 6, height: 6, borderRadius: 3, backgroundColor: i === page ? colors.accent : colors.border }} />
          ))}
        </View>
      )}
    </View>
  );
});
