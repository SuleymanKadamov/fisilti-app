// Yazar fotoğrafı (yoksa baş harf) ve ana sayfadaki "Yazarlar" rafı
import { router } from 'expo-router';
import React, { useMemo } from 'react';
import { FlatList, Image, Text, View } from 'react-native';
import { AUTHOR_PHOTOS } from '@/data/authorList';
import { type Author, authorName, authorsWithBooks } from '@/data/authors';
import { useT } from '@/i18n';
import { useApp } from '@/store';
import { colors, fonts } from '@/theme';
import { Tap } from './ui';

export function AuthorPhoto({ author, size = 76, lang = 'tr' }: { author: Author; size?: number; lang?: 'tr' | 'en' | 'uz' }) {
  const name = authorName(author, lang);
  const src = AUTHOR_PHOTOS[author.id] ?? (author.photo ? { uri: author.photo.uri } : null);
  if (src)
    return (
      <Image
        source={src}
        accessibilityIgnoresInvertColors
        resizeMode="cover"
        resizeMethod="resize"
        style={{ width: size, height: size, borderRadius: size / 2, backgroundColor: colors.surfaceHigh, borderWidth: 1, borderColor: colors.border }}
      />
    );
  return (
    <View style={{ width: size, height: size, borderRadius: size / 2, backgroundColor: colors.wine, alignItems: 'center', justifyContent: 'center', borderWidth: 1, borderColor: colors.border }}>
      <Text style={{ fontFamily: fonts.display, fontSize: size * 0.4, color: colors.textBright }}>{name.trim()[0]?.toLocaleUpperCase('tr') ?? '?'}</Text>
    </View>
  );
}

/** Ana sayfa: katalogda kitabı olan yazarlar, yatay kaydırmalı (ekrana girdikçe çizilir) */
export const AuthorShelf = React.memo(function AuthorShelf() {
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const rev = useApp((s) => s.catalogRev); // katalog yenilenince yeniden hesaplansın
  // eslint-disable-next-line react-hooks/exhaustive-deps
  const list = useMemo(() => authorsWithBooks().slice(0, 20), [rev]);
  if (!list.length) return null;
  return (
    <FlatList
      horizontal
      data={list}
      keyExtractor={(x) => x.author.id}
      showsHorizontalScrollIndicator={false}
      contentContainerStyle={{ gap: 14, paddingRight: 20 }}
      style={{ marginHorizontal: -20, paddingLeft: 20 }}
      initialNumToRender={5}
      maxToRenderPerBatch={4}
      windowSize={5}
      getItemLayout={(_, i) => ({ length: 110, offset: 110 * i, index: i })}
      renderItem={({ item: { author, count } }) => (
        <Tap
          accessibilityLabel={`${authorName(author, uiLang)}, ${t('author.books', { n: count })}`}
          onPress={() => router.push(`/author/${author.id}`)}
          style={{ width: 96, alignItems: 'center', gap: 8, paddingVertical: 4 }}
        >
          <AuthorPhoto author={author} size={84} lang={uiLang} />
          <Text numberOfLines={2} style={{ fontFamily: fonts.bodyMedium, fontSize: 12.5, color: colors.text, textAlign: 'center', lineHeight: 16 }}>
            {authorName(author, uiLang)}
          </Text>
          <Text style={{ fontFamily: fonts.body, fontSize: 11, color: colors.textMuted }}>{t('author.books', { n: count })}</Text>
        </Tap>
      )}
    />
  );
});
