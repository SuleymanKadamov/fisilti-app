// Alıntılarım: Instagram tarzı koleksiyonlar + alıntı kartları
import { router, useLocalSearchParams } from 'expo-router';
import React, { useState } from 'react';
import { ScrollView, Text, View, useWindowDimensions } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { EmptyKeyhole } from '@/components/Keyhole';
import { ShareQuoteSheet } from '@/components/QuoteShare';
import { BackHeader, Button, Screen, Sheet, T, Tap } from '@/components/ui';
import { getBook, isRtl, type Lang } from '@/data/books';
import { useT } from '@/i18n';
import { useActiveProfile, useApp, type Quote } from '@/store';
import { colors, fonts, shade } from '@/theme';

export default function Quotes() {
  const t = useT();
  const profile = useActiveProfile();
  const pid = profile?.id ?? '_';
  const allQuotes = useApp((s) => s.quotes);
  const collections = useApp((s) => s.collections);
  const deleteQuote = useApp((s) => s.deleteQuote);
  const { c } = useLocalSearchParams<{ c?: string }>(); // Kitaplığım'dan bir koleksiyona dokunarak gelindiyse
  const [active, setActive] = useState<string>(() => (c && useApp.getState().collections.some((x) => x.id === c) ? c : 'all'));
  const [open, setOpen] = useState<Quote | null>(null);
  const [sharing, setSharing] = useState<Quote | null>(null);
  const { width } = useWindowDimensions();
  const insets = useSafeAreaInsets();
  const contentW = Math.min(width - insets.left - insets.right, 760) - 40;
  const cols = contentW > 560 ? 3 : 2;
  const cardW = (contentW - 12 * (cols - 1)) / cols;

  const mine = allQuotes.filter((q) => q.profileId === pid);
  const activeOk = active === 'all' || collections.some((c) => c.id === active); // silinen koleksiyon açıksa hepsine dön
  const shown = !activeOk || active === 'all' ? mine : mine.filter((q) => q.collectionIds.includes(active));
  const activeColl = collections.find((c) => c.id === active);
  const bookCount = new Set(shown.map((q) => q.bookId)).size;

  const circles = [{ id: 'all', name: t('common.all'), color: colors.accent }, ...collections];

  return (
    <Screen>
      <BackHeader title={t('quotes.title')} onBack={() => (router.canGoBack() ? router.back() : router.replace('/(tabs)/library'))} />

      <ScrollView horizontal showsHorizontalScrollIndicator={false} style={{ marginTop: 20, marginHorizontal: -20 }} contentContainerStyle={{ gap: 16, paddingHorizontal: 20 }}>
        {circles.map((c) => {
          const on = active === c.id;
          const n = c.id === 'all' ? mine.length : mine.filter((q) => q.collectionIds.includes(c.id)).length;
          return (
            <Tap key={c.id} accessibilityState={{ selected: on }} onPress={() => setActive(c.id)} style={{ alignItems: 'center', gap: 8 }}>
              <View style={{ width: 72, height: 72, borderRadius: 36, padding: 3, backgroundColor: on ? c.color : colors.border }}>
                <View style={{ flex: 1, borderRadius: 33, borderWidth: 3, borderColor: colors.bg, backgroundColor: shade(c.color, 0.7), alignItems: 'center', justifyContent: 'center' }}>
                  <Text style={{ fontFamily: fonts.display, fontSize: 22, color: c.color }}>{c.name[0]}</Text>
                </View>
              </View>
              <Text style={{ fontFamily: on ? fonts.bodySemi : fonts.body, fontSize: 12, color: on ? colors.text : colors.textMuted }}>
                {c.name} · {n}
              </Text>
            </Tap>
          );
        })}
      </ScrollView>

      <View style={{ flexDirection: 'row', flexWrap: 'wrap', columnGap: 12, justifyContent: 'space-between', marginTop: 22, marginBottom: 12 }}>
        <T v="label">{activeColl?.name ?? t('quotes.all')}</T>
        <T v="small">
          {t('quotes.count', { n: shown.length, b: bookCount })}
        </T>
      </View>

      <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 12 }}>
        {shown.map((q) => {
          const book = getBook(q.bookId);
          if (!book) return null;
          const ed = book.editions[q.lang as Lang];
          return (
            <Tap key={q.id} onPress={() => setOpen(q)} style={{ width: cardW, borderRadius: 20, backgroundColor: book.color, padding: 16, gap: 14, minHeight: 190, justifyContent: 'space-between' }}>
              <Text style={{ fontFamily: isRtl(q.lang) ? undefined : fonts.display, fontSize: 16, lineHeight: 22, color: book.ink, textAlign: isRtl(q.lang) ? 'right' : 'left' }} numberOfLines={7}>
                “{q.text}”
              </Text>
              {q.note ? (
                <View style={{ backgroundColor: colors.spine, borderRadius: 12, padding: 10 }}>
                  <Text style={{ fontFamily: fonts.body, fontSize: 12, color: book.ink }} numberOfLines={3}>
                    {q.note}
                  </Text>
                </View>
              ) : null}
              <View style={{ gap: 2 }}>
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 11, color: book.ink, opacity: 0.9 }}>{ed?.title ?? book.title}</Text>
                <Text style={{ fontFamily: fonts.body, fontSize: 11, color: book.ink, opacity: 0.75 }}>
                  {ed?.chapters[q.chapter]?.title} · {t('quotes.pageShort', { n: q.page })}
                </Text>
              </View>
            </Tap>
          );
        })}
      </View>
      {shown.length === 0 && <EmptyKeyhole title={t('quotes.empty')} text={t('quotes.emptySub')} />}

      <Sheet visible={!!open} onClose={() => setOpen(null)}>
        {open && (
          <View style={{ gap: 12 }}>
            <T style={{ fontFamily: isRtl(open.lang) ? undefined : fonts.display, fontSize: 19, lineHeight: 26, textAlign: isRtl(open.lang) ? 'right' : 'left' }}>“{open.text}”</T>
            <Button
              title={t('quotes.openInBook')}
              icon="book-outline"
              onPress={() => {
                const q = open;
                setOpen(null);
                useApp.getState().setReadingPosition(q.bookId, q.lang, q.chapter);
                router.push(`/reader/${q.bookId}?lang=${q.lang}`);
              }}
            />
            <Button
              title={t('common.share')}
              kind="secondary"
              icon="share-outline"
              onPress={() => {
                const q = open;
                setOpen(null);
                // bir pencere kapanırken diğeri açılsın (iki pencere üst üste binmesin)
                setTimeout(() => setSharing(q), 350);
              }}
            />
            <Button
              title={t('common.delete')}
              kind="ghost"
              icon="trash-outline"
              onPress={() => {
                deleteQuote(open.id);
                setOpen(null);
              }}
            />
          </View>
        )}
      </Sheet>
      <ShareQuoteSheet quote={sharing} onClose={() => setSharing(null)} />
    </Screen>
  );
}
