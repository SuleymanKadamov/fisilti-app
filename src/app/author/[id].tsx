// Yazar sayfası: fotoğraf, yaşadığı yıllar, kısa hayatı ve uygulamadaki kitapları
import { router, useLocalSearchParams } from 'expo-router';
import React from 'react';
import { Linking, Text, View } from 'react-native';
import { AuthorPhoto } from '@/components/Authors';
import { BookCover } from '@/components/BookCover';
import { IconButton, Screen, T, Tap } from '@/components/ui';
import { authorName, authorYears, BOOK_YEAR, booksOfAuthor, getAuthor } from '@/data/authors';
import { bookTitle, ownLangFirst } from '@/data/books';
import { useT } from '@/i18n';
import { useApp } from '@/store';
import { colors, fonts } from '@/theme';

export default function AuthorPage() {
  const t = useT();
  const { id } = useLocalSearchParams<{ id: string }>();
  const uiLang = useApp((s) => s.uiLang);
  useApp((s) => s.catalogRev);
  const author = getAuthor(String(id));
  const back = () => (router.canGoBack() ? router.back() : router.replace('/(tabs)'));
  if (!author) return null;
  const books = ownLangFirst(booksOfAuthor(author.id), uiLang);
  const name = authorName(author, uiLang);

  return (
    <Screen>
      <View style={{ flexDirection: 'row', marginTop: 8 }}>
        <IconButton name="chevron-back" label={t('common.back')} onPress={back} />
      </View>
      <View style={{ alignItems: 'center', gap: 10, marginTop: 6 }}>
        <AuthorPhoto author={author} size={148} lang={uiLang} />
        <T v="title" style={{ textAlign: 'center', marginTop: 6 }}>
          {name}
        </T>
        {!!author.years && <T v="muted">{authorYears(author, uiLang)}</T>}
      </View>

      <T style={{ marginTop: 20, color: colors.textOnTint, lineHeight: 23 }}>{author.bio[uiLang] || author.bio.tr}</T>

      <T v="label" style={{ marginTop: 28, marginBottom: 12 }}>
        {t('author.inApp', { n: books.length })}
      </T>
      <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 14 }}>
        {books.map((b) => (
          <View key={b.id} style={{ width: 104, gap: 6 }}>
            <BookCover book={b} width={104} onPress={() => router.push(`/book/${b.id}`)} />
            <Text numberOfLines={2} style={{ fontFamily: fonts.bodyMedium, fontSize: 12.5, color: colors.text }}>
              {bookTitle(b, uiLang)}
            </Text>
            {!!BOOK_YEAR[b.id] && <Text style={{ fontFamily: fonts.body, fontSize: 11, color: colors.textMuted }}>{BOOK_YEAR[b.id]}</Text>}
          </View>
        ))}
      </View>

      {author.photo && (
        <Tap onPress={() => author.photo?.page && Linking.openURL(author.photo.page)} style={{ marginTop: 32, minHeight: 44, justifyContent: 'center' }}>
          <Text style={{ fontFamily: fonts.body, fontSize: 11, color: colors.textMuted }}>
            {t('author.photoCredit', { who: author.photo.credit || '—', lic: author.photo.license })}
          </Text>
        </Tap>
      )}
    </Screen>
  );
}
