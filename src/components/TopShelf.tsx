// "Çok okunanlar": büyük sıra numaralı raf (1, 2, 3…)
import { router } from 'expo-router';
import React, { useMemo } from 'react';
import { FlatList, Text, View } from 'react-native';
import { bookTitle } from '@/data/books';
import { popularBooks, useCommunity } from '@/lib/community';
import { useApp } from '@/store';
import { colors, fonts } from '@/theme';
import { BookCover } from './BookCover';
import { RatingBadge } from './Stars';

export const TopShelf = React.memo(function TopShelf() {
  const uiLang = useApp((s) => s.uiLang);
  const rev = useApp((s) => s.catalogRev);
  const popular = useCommunity((s) => s.popular);
  const ratings = useCommunity((s) => s.ratings);
  // eslint-disable-next-line react-hooks/exhaustive-deps
  const list = useMemo(() => popularBooks(popular), [popular, rev]);
  if (list.length < 3) return null;
  return (
    <FlatList
      horizontal
      data={list}
      keyExtractor={(b) => b.id}
      showsHorizontalScrollIndicator={false}
      contentContainerStyle={{ gap: 6, paddingRight: 20 }}
      style={{ marginHorizontal: -20, paddingLeft: 12 }}
      initialNumToRender={4}
      maxToRenderPerBatch={3}
      windowSize={5}
      renderItem={({ item: b, index: i }) => (
        <View style={{ flexDirection: 'row', alignItems: 'flex-end' }}>
          {/* sıra numarası kapağın arkasından taşar */}
          <Text
            accessibilityElementsHidden
            importantForAccessibility="no"
            style={{ fontFamily: fonts.display, fontSize: 92, lineHeight: 100, color: colors.borderStrong, marginRight: -6, marginBottom: 40, textShadowColor: colors.accent, textShadowRadius: 2, textShadowOffset: { width: 0, height: 0 } }}
          >
            {i + 1}
          </Text>
          <View style={{ width: 104, gap: 6 }}>
            <BookCover book={b} width={104} onPress={() => router.push(`/book/${b.id}`)} />
            <Text numberOfLines={1} style={{ fontFamily: fonts.bodyMedium, fontSize: 13, color: colors.text }}>
              {bookTitle(b, uiLang)}
            </Text>
            {ratings[b.id] ? <RatingBadge avg={ratings[b.id].avg} n={ratings[b.id].n} size={11} /> : <Text numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 11, color: colors.textMuted }}>{b.author}</Text>}
          </View>
        </View>
      )}
    />
  );
});
