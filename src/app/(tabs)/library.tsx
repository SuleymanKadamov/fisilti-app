// Kitaplığım: devam edenler, indirilenler, alıntılar
import { ScreenActive } from '@/lib/motion';
import { router, useIsFocused } from 'expo-router';
import React, { useState } from 'react';
import { Text, TextInput, View } from 'react-native';
import { BookCover } from '@/components/BookCover';
import { EmptyOwl } from '@/components/EmptyOwl';
import { Button, Chip, Icon, Progress, Screen, Sheet, T, Tap } from '@/components/ui';
import { bookTitle, getBook, type Lang, LANGS } from '@/data/books';
import { type TKey, useT } from '@/i18n';
import { useActiveProfile, useApp } from '@/store';
import { colors, fonts } from '@/theme';

function Library() {
  useApp((s) => s.catalogRev); // kitaplar yenilenince ekran yeniden çizilsin
  const t = useT();
  const profile = useActiveProfile();
  const pid = profile?.id ?? '_';
  const progress = useApp((s) => s.progress[pid]) ?? {};
  const downloads = useApp((s) => s.downloads);
  const finished = useApp((s) => s.finished[pid]) ?? {};
  const allQuotes = useApp((s) => s.quotes);
  const quotes = allQuotes.filter((q) => q.profileId === pid);
  const collections = useApp((s) => s.collections);
  const [tab, setTab] = useState<'devam' | 'bitti' | 'indirilen'>('devam');
  const [newColl, setNewColl] = useState<string | null>(null); // null = panel kapalı
  const [delColl, setDelColl] = useState<{ id: string; name: string } | null>(null); // basılı tutunca silme onayı

  const items =
    tab === 'devam'
      ? Object.entries(progress)
          .filter(([id, p]) => !finished[id] || p.updatedAt > finished[id].at)
          .sort((a, b) => b[1].updatedAt - a[1].updatedAt)
          .map(([id, p]) => ({ book: getBook(id), lang: p.lang as Lang, p }))
      : tab === 'bitti'
      ? Object.entries(finished)
          .sort((a, b) => b[1].at - a[1].at)
          .map(([id]) => {
            const book = getBook(id);
            const p = progress[id];
            return { book, lang: (p?.lang ?? (book ? (Object.keys(book.editions)[0] as Lang) : 'tr')) as Lang, p };
          })
      : downloads.map((k) => {
          const [id, lang] = k.split(':');
          return { book: getBook(id), lang: lang as Lang, p: progress[id] };
        });

  return (
    <Screen>
      <T v="title" style={{ marginTop: 12 }}>
        {t('library.title')}
      </T>

      {/* kart bir View: içindeki "yeni koleksiyon" düğmesi iç içe düğme olmasın diye */}
      <View style={{ marginTop: 18, backgroundColor: colors.surface, borderRadius: 20, padding: 16, borderWidth: 1, borderColor: colors.border, gap: 12 }}>
        <Tap onPress={() => router.push('/quotes')} style={{ flexDirection: 'row', justifyContent: 'space-between', alignItems: 'center', minHeight: 44 }}>
          <Text style={{ fontFamily: fonts.display, fontSize: 18, color: colors.text }}>{t('library.quotes')}</Text>
          <Icon name="chevron-forward" size={18} color={colors.textMuted} />
        </Tap>
        <View style={{ flexDirection: 'row', gap: 8, flexWrap: 'wrap' }}>
          {/* bütün koleksiyonlar (yeni açılanlar dahil) */}
          {collections.map((c) => (
            <Tap
              key={c.id}
              onPress={() => router.push(`/quotes?c=${c.id}`)}
              onLongPress={() => setDelColl({ id: c.id, name: c.name })}
              delayLongPress={450}
              accessibilityHint={t('coll.holdHint')}
              style={{ flexDirection: 'row', alignItems: 'center', gap: 6, paddingHorizontal: 12, height: 36, borderRadius: 18, backgroundColor: colors.bg }}>
              <View style={{ width: 8, height: 8, borderRadius: 4, backgroundColor: c.color }} />
              <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 12, color: colors.text }}>
                {c.name} · {quotes.filter((q) => q.collectionIds.includes(c.id)).length}
              </Text>
            </Tap>
          ))}
          <Tap
            accessibilityLabel={t('coll.title')}
            onPress={() => setNewColl('')}
            style={{ flexDirection: 'row', alignItems: 'center', gap: 4, paddingHorizontal: 12, height: 36, borderRadius: 18, borderWidth: 1, borderColor: colors.accentLine, borderStyle: 'dashed' }}
          >
            <Icon name="add" size={14} color={colors.accent} />
            <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 12, color: colors.accent }}>{t('coll.title')}</Text>
          </Tap>
        </View>
        {collections.length > 0 && (
          <T v="muted" style={{ fontSize: 11 }}>
            {t('coll.holdHint')}
          </T>
        )}
      </View>

      <Sheet visible={delColl !== null} onClose={() => setDelColl(null)}>
        <View style={{ gap: 14, paddingBottom: 6 }}>
          <T v="heading">{t('coll.delTitle', { name: delColl?.name ?? '' })}</T>
          <T v="muted" style={{ lineHeight: 20 }}>
            {t('coll.delBody')}
          </T>
          <Button title={t('common.cancel')} onPress={() => setDelColl(null)} style={{ marginTop: 6 }} />
          <Button
            title={t('common.delete')}
            kind="ghost"
            onPress={() => {
              if (delColl) useApp.getState().deleteCollection(delColl.id);
              setDelColl(null);
            }}
          />
        </View>
      </Sheet>

      <Sheet visible={newColl !== null} onClose={() => setNewColl(null)}>
        <View style={{ gap: 14, paddingBottom: 6 }}>
          <T v="heading">{t('coll.title')}</T>
          <TextInput
            value={newColl ?? ''}
            onChangeText={setNewColl}
            maxLength={30}
            autoFocus
            placeholder={t('reader.newCollPh')}
            placeholderTextColor={colors.textMuted}
            accessibilityLabel={t('coll.title')}
            onSubmitEditing={() => {
              if (newColl?.trim()) useApp.getState().addCollection(newColl.trim());
              setNewColl(null);
            }}
            style={{ minHeight: 50, borderRadius: 16, borderWidth: 1, borderColor: colors.border, backgroundColor: colors.surfaceLow, paddingHorizontal: 14, color: colors.text, fontFamily: fonts.body, fontSize: 15 }}
          />
          <Button
            title={t('coll.create')}
            disabled={!newColl?.trim()}
            onPress={() => {
              if (newColl?.trim()) useApp.getState().addCollection(newColl.trim());
              setNewColl(null);
            }}
          />
        </View>
      </Sheet>

      <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8, marginTop: 22 }}>
        <Chip label={t('library.inProgress')} active={tab === 'devam'} onPress={() => setTab('devam')} />
        <Chip label={t('library.finished', { n: Object.keys(finished).length })} active={tab === 'bitti'} onPress={() => setTab('bitti')} />
        <Chip label={t('library.downloads', { n: downloads.length })} active={tab === 'indirilen'} onPress={() => setTab('indirilen')} />
      </View>

      <View style={{ marginTop: 16, gap: 12 }}>
        {items.map(({ book, lang, p }) =>
          book ? (
            <Tap key={book.id + lang} onPress={() => router.push(`/book/${book.id}?lang=${lang}`)} style={{ flexDirection: 'row', gap: 14, alignItems: 'center', backgroundColor: colors.surfaceLow, borderRadius: 18, padding: 12 }}>
              <BookCover book={book} width={58} title={bookTitle(book, lang)} />
              <View style={{ flex: 1, gap: 6 }}>
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>{bookTitle(book, lang)}</Text>
                <T v="muted" style={{ fontSize: 12 }}>
                  {LANGS.find((l) => l.id === lang)?.label}
                  {p && p.lang === lang ? ` · ${book.editions[lang]?.chapters[p.chapter]?.title ?? ''}` : ''}
                </T>
                {tab !== 'bitti' && p && p.lang === lang && <Progress value={(p.chapter + 1) / (book.editions[lang]?.chapters.length ?? 1)} />}
              </View>
              {downloads.includes(`${book.id}:${lang}`) && <Icon name="cloud-done-outline" size={20} color={colors.success} />}
            </Tap>
          ) : null,
        )}
        {items.length === 0 && <EmptyOwl mood={tab === 'devam' ? 'reading' : tab === 'bitti' ? 'think' : 'sleepy'} buddy={tab === 'devam' ? { name: 'damla', mood: 'shy' } : undefined} title={tab === 'devam' ? t('crew.readMe' as TKey) : undefined} onPress={tab === 'devam' ? () => router.push('/explore') : undefined} text={tab === 'devam' ? t('library.emptyProgress') : tab === 'bitti' ? t('library.emptyFinished') : t('library.emptyDownloads')} />}
      </View>
    </Screen>
  );
}

/** Sekme görünmüyorken içindeki maskot/animasyonlar dursun */
export default function LibraryScreen() {
  const focused = useIsFocused();
  return (
    <ScreenActive value={focused}>
      <Library />
    </ScreenActive>
  );
}
