// Ana sayfanın üstündeki hikâye halkaları: ilk halka Bilge'nin tanıtımı, sonra kitap fragmanları.
// İzlenmemiş halka renkli (turuncu → bordo), izlenmiş halka gri.
import { LinearGradient } from 'expo-linear-gradient';
import { router } from 'expo-router';
import React, { useEffect, useMemo } from 'react';
import { FlatList, Image, Pressable, Text, View } from 'react-native';
import { LiveOwl } from '@/components/LiveOwl';
import { type Book, bookTitle } from '@/data/books';
import { COVER_ART } from '@/data/coverArt';
import { type TKey, useT } from '@/i18n';
import { tap } from '@/lib/haptics';
import { isStorySeen, storyBooks, useStories } from '@/lib/stories';
import { useApp } from '@/store';
import { colors, fonts } from '@/theme';

const SIZE = 72;

function Ring({ seen, children }: { seen: boolean; children: React.ReactNode }) {
  const inner = (
    <View style={{ width: SIZE - 6, height: SIZE - 6, borderRadius: (SIZE - 6) / 2, backgroundColor: colors.bg, alignItems: 'center', justifyContent: 'center' }}>
      <View style={{ width: SIZE - 12, height: SIZE - 12, borderRadius: (SIZE - 12) / 2, overflow: 'hidden', alignItems: 'center', justifyContent: 'center' }}>{children}</View>
    </View>
  );
  if (seen) return <View style={{ width: SIZE, height: SIZE, borderRadius: SIZE / 2, borderWidth: 1.5, borderColor: colors.borderStrong, alignItems: 'center', justifyContent: 'center' }}>{inner}</View>;
  return (
    <LinearGradient colors={[colors.accent, '#E0644A', colors.wineHigh]} start={{ x: 0, y: 0 }} end={{ x: 1, y: 1 }} style={{ width: SIZE, height: SIZE, borderRadius: SIZE / 2, alignItems: 'center', justifyContent: 'center' }}>
      {inner}
    </LinearGradient>
  );
}

function Thumb({ book }: { book: Book }) {
  const src = COVER_ART[book.id] ?? (book.coverUrl ? { uri: book.coverUrl } : null);
  if (src) return <Image source={src} style={{ width: SIZE - 12, height: (SIZE - 12) * 1.45, marginTop: (SIZE - 12) * 0.2 }} resizeMode="cover" resizeMethod="resize" />;
  return <View style={{ width: SIZE - 12, height: SIZE - 12, backgroundColor: book.color }} />;
}

export const StoryRow = React.memo(function StoryRow() {
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const interests = useApp((s) => s.interests);
  const rev = useApp((s) => s.catalogRev);
  const videos = useStories((s) => s.videos);
  const seen = useStories((s) => s.seen);
  const load = useStories((s) => s.load);

  useEffect(() => {
    load().catch(() => {});
  }, [load, rev]);

  // eslint-disable-next-line react-hooks/exhaustive-deps
  const books = useMemo(() => storyBooks(videos, seen, uiLang, interests), [videos, seen, uiLang, interests, rev]);
  const introSeen = !!seen.intro;
  const items = introSeen ? [...books.map((b) => b.id), 'intro'] : ['intro', ...books.map((b) => b.id)];
  const list = items.join(',');
  if (!books.length) return null;

  return (
    <FlatList
      horizontal
      data={items}
      keyExtractor={(x) => x}
      showsHorizontalScrollIndicator={false}
      style={{ marginHorizontal: -20, marginTop: 16 }}
      contentContainerStyle={{ paddingHorizontal: 16, gap: 10 }}
      initialNumToRender={6}
      windowSize={5}
      renderItem={({ item }) => {
        const book = books.find((b) => b.id === item);
        const label = book ? bookTitle(book, uiLang) : t('stories.introLabel' as TKey);
        const isSeen = item === 'intro' ? introSeen : isStorySeen(videos, seen, item);
        return (
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={label}
            onPress={() => {
              tap();
              router.push({ pathname: '/stories/[id]', params: { id: item, list } });
            }}
            style={({ pressed }) => ({ width: SIZE + 8, alignItems: 'center', gap: 6, transform: [{ scale: pressed ? 0.94 : 1 }] })}
          >
            <Ring seen={isSeen}>{book ? <Thumb book={book} /> : <View style={{ width: SIZE - 12, height: SIZE - 12, backgroundColor: colors.wineHigh, alignItems: 'center', justifyContent: 'center' }}><LiveOwl size={52} bob={false} still mood="idle" /></View>}</Ring>
            <Text numberOfLines={1} style={{ fontFamily: isSeen ? fonts.body : fonts.bodyMedium, fontSize: 11.5, color: isSeen ? colors.textMuted : colors.text, maxWidth: SIZE + 6, textAlign: 'center' }}>
              {label}
            </Text>
          </Pressable>
        );
      }}
    />
  );
});
