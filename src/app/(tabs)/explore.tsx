// Keşfet: arama + okuma dili + kategori
import { router, useLocalSearchParams, useIsFocused } from 'expo-router';
import React, { useDeferredValue, useEffect, useMemo, useState } from 'react';
import { FlatList, Platform, ScrollView, Text, TextInput, View, useWindowDimensions } from 'react-native';
import { useSafeAreaInsets } from 'react-native-safe-area-context';
import { BookCover } from '@/components/BookCover';
import { BookBuddy } from '@/components/Crew';
import { EmptyOwl } from '@/components/EmptyOwl';
import { useMascotOn, ScreenActive } from '@/lib/motion';
import { Chip, Icon, Screen, T } from '@/components/ui';
import { adultBooks, bookTitle, CATEGORY_IDS, type CategoryId, type Lang, LANGS, ownLangFirst } from '@/data/books';
import { catKey, type TKey, useT } from '@/i18n';
import { useApp } from '@/store';
import { colors, fonts } from '@/theme';

const norm = (s: string) => s.toLocaleLowerCase('tr').normalize('NFD').replace(/[̀-ͯ]/g, '');

function MerakSearch({ typing, query, count }: { typing: boolean; query: string; count: number }) {
  const t = useT();
  const on = useMascotOn();
  const [joyFor, setJoyFor] = useState(''); // sevinci biten arama
  useEffect(() => {
    if (!query || !count) return;
    const id = setTimeout(() => setJoyFor(query), 1800); // 1,8 sn sevinir, sonra sakinleşir
    return () => clearTimeout(id);
  }, [query, count]);
  if (!on) return null;
  const mood = typing ? 'think' : query && count && joyFor !== query ? 'found' : query && !count ? 'think' : 'idle';
  return (
    <View style={{ alignItems: 'center', marginBottom: -6 }}>
      {query && count > 0 && !typing ? <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 11, color: colors.accent, marginBottom: 2 }}>{t('crew.found' as TKey, { n: count })}</Text> : null}
      <BookBuddy name="merak" mood={mood} size={50} still={mood === 'idle'} />
    </View>
  );
}

function Explore() {
  const rev = useApp((s) => s.catalogRev); // kitaplar yenilenince ekran yeniden çizilsin
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const [q, setQ] = useState('');
  const [lang, setLang] = useState<Lang | 'all'>('all');
  const params = useLocalSearchParams<{ cat?: string }>();
  // vitrinden "?cat=polisiye" ile gelince o kategori seçili açılır
  const validCat = (c?: string) => (c && (CATEGORY_IDS as string[]).includes(c) ? (c as CategoryId) : null);
  const [cat, setCat] = useState<CategoryId | 'all'>(() => validCat(params.cat) ?? 'all');
  const [seenCat, setSeenCat] = useState(params.cat);
  if (params.cat !== seenCat) {
    setSeenCat(params.cat);
    const c = validCat(params.cat);
    if (c) setCat(c);
  }
  const { width } = useWindowDimensions();
  const insets = useSafeAreaInsets();
  const contentW = Math.min(width - insets.left - insets.right, 760) - 40;
  const cols = contentW > 600 ? 5 : contentW > 420 ? 4 : 3;
  const gap = 14;
  const coverW = (contentW - gap * (cols - 1)) / cols;
  const shownLang: Lang = lang === 'all' ? uiLang : lang;

  // yazarken her harfte liste baştan çizilmez: arama bir an geriden gelir, yazma akıcı kalır
  const dq = useDeferredValue(q);
  const results = useMemo(() => {
    const needle = norm(dq.trim().slice(0, 60));
    return ownLangFirst(adultBooks, uiLang).filter((b) => {
      if (lang !== 'all' && !b.editions[lang]) return false;
      if (cat !== 'all' && !b.categories.includes(cat)) return false;
      if (!needle) return true;
      // her dildeki başlıkta ve yazarda arar
      const hay = norm([b.author, ...Object.values(b.editions).map((e) => e?.title ?? '')].join(' '));
      return hay.includes(needle);
    });
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [dq, lang, cat, uiLang, rev]);

  // 100'den fazla kapak bir anda çizilmesin: liste ekrana girdikçe çizilir (eski telefonlarda takılmayı önler)
  const header = (
    <View>
      <View style={{ flexDirection: 'row', alignItems: 'flex-end', justifyContent: 'space-between', marginTop: 12 }}>
        <T v="title">{t('explore.title')}</T>
        {/* Merak (arama dedektifi): yazarken düşünür, bulunca sevinir */}
        <MerakSearch typing={!!q.trim() && q !== dq} query={dq.trim()} count={results.length} />
      </View>
      <View style={{ marginTop: 16, flexDirection: 'row', alignItems: 'center', gap: 10, minHeight: 50, borderRadius: 16, backgroundColor: colors.surface, borderWidth: 1, borderColor: colors.border, paddingHorizontal: 14 }}>
        <Icon name="search" size={18} color={colors.textMuted} />
        <TextInput
          value={q}
          onChangeText={setQ}
          maxLength={60}
          placeholder={t('explore.search')}
          placeholderTextColor={colors.textMuted}
          accessibilityLabel={t('explore.search')}
          style={{ flex: 1, minHeight: 48, color: colors.text, fontFamily: fonts.body, fontSize: 15 }}
        />
      </View>

      <T v="label" style={{ marginTop: 20, marginBottom: 10 }}>
        {t('explore.lang')}
      </T>
      <ScrollView horizontal showsHorizontalScrollIndicator={false} style={{ marginHorizontal: -20 }} contentContainerStyle={{ gap: 8, paddingHorizontal: 20 }}>
        <Chip label={t('common.any')} active={lang === 'all'} onPress={() => setLang('all')} />
        {LANGS.map((l) => (
          <Chip key={l.id} label={l.label} active={lang === l.id} onPress={() => setLang(l.id)} />
        ))}
      </ScrollView>

      <T v="label" style={{ marginTop: 18, marginBottom: 10 }}>
        {t('explore.category')}
      </T>
      <ScrollView horizontal showsHorizontalScrollIndicator={false} style={{ marginHorizontal: -20 }} contentContainerStyle={{ gap: 8, paddingHorizontal: 20 }}>
        <Chip label={t('common.any')} active={cat === 'all'} onPress={() => setCat('all')} />
        {CATEGORY_IDS.filter((c) => c !== 'cocuk').map((c) => (
          <Chip key={c} label={t(catKey(c))} active={cat === c} onPress={() => setCat(c)} />
        ))}
      </ScrollView>

      <View style={{ height: 22 }} />
    </View>
  );

  return (
    <Screen scroll={false} contentStyle={{ flex: 1 }}>
      <FlatList
        key={cols}
        data={results}
        keyExtractor={(b) => b.id}
        numColumns={cols}
        columnWrapperStyle={{ gap }}
        contentContainerStyle={{ gap: 16, paddingBottom: 140 }}
        ListHeaderComponent={header}
        ListEmptyComponent={dq.trim() ? <EmptyOwl mood="think" buddy={{ name: 'merak', mood: 'think' }} text={t('empty.search' as TKey)} /> : <EmptyOwl mood="sad" text={t('explore.empty')} />}
        keyboardShouldPersistTaps="handled"
        showsVerticalScrollIndicator={false}
        initialNumToRender={cols * 4}
        maxToRenderPerBatch={cols * 3}
        windowSize={7}
        removeClippedSubviews={Platform.OS === 'android'}
        renderItem={({ item: b }) => (
          <View style={{ width: coverW, gap: 6 }}>
            <BookCover book={b} width={coverW} title={bookTitle(b, shownLang)} onPress={() => router.push(`/book/${b.id}?lang=${shownLang}`)} />
            <Text numberOfLines={1} style={{ fontFamily: fonts.bodyMedium, fontSize: 12, color: colors.text }}>
              {bookTitle(b, shownLang)}
            </Text>
          </View>
        )}
      />
    </Screen>
  );
}

/** Sekme görünmüyorken içindeki maskot/animasyonlar dursun */
export default function ExploreScreen() {
  const focused = useIsFocused();
  return (
    <ScreenActive value={focused}>
      <Explore />
    </ScreenActive>
  );
}
