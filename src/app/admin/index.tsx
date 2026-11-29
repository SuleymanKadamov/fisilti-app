// Admin paneli: kitap listesi (sadece admin hesabı görebilir)
import { router, useFocusEffect } from 'expo-router';
import React, { useCallback, useState } from 'react';
import { ActivityIndicator, Image, Pressable, ScrollView, Text, TextInput, View } from 'react-native';
import { AdminGate } from '@/components/AdminGate';
import { Button, Chip, Icon, IconButton, Screen, T } from '@/components/ui';
import { BUILTIN_BOOKS, LANGS } from '@/data/books';
import { COVER_ART } from '@/data/coverArt';
import { type AdminListItem, importSamples, listBooks } from '@/lib/admin';
import { colors, fonts } from '@/theme';

// Türkçe büyük/küçük harf ve aksanlardan bağımsız arama (Ö = o, ş = s, â = a)
const norm = (s: string) => s.toLocaleLowerCase('tr').normalize('NFD').replace(/[\u0300-\u036f]/g, '').replace(/ı/g, 'i').replace(/[‘’ʻ'`]/g, '');

function BookList() {
  const [books, setBooks] = useState<AdminListItem[] | null>(null);
  const [err, setErr] = useState<string | null>(null);
  const [importing, setImporting] = useState(false);
  const [q, setQ] = useState('');
  const [filter, setFilter] = useState<string>('all'); // all | draft | dil kodu

  const refresh = useCallback(() => {
    listBooks()
      .then((b) => {
        setBooks(b);
        setErr(null);
      })
      .catch((e: Error) => setErr(e.message));
  }, []);
  useFocusEffect(refresh);

  const published = books?.filter((b) => b.published).length ?? 0;
  const shown = (books ?? []).filter((b) => {
    if (filter === 'draft' && b.published) return false;
    if (filter !== 'all' && filter !== 'draft' && !b.langs.includes(filter as (typeof b.langs)[number])) return false;
    const n = norm(q.trim());
    return !n || norm(`${b.title} ${b.author} ${b.id}`).includes(n);
  });
  const missing = books ? BUILTIN_BOOKS.filter((x) => !books.some((b) => b.id === x.id)).length : 0;

  return (
    <Screen>
      <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12, marginTop: 8 }}>
        <IconButton name="chevron-back" label="Geri" onPress={() => (router.canGoBack() ? router.back() : router.replace('/'))} />
        <View style={{ flex: 1 }}>
          <T v="title">Yönetim paneli</T>
          {books && (
            <T v="small">
              {books.length} kitap · {published} yayında · {books.length - published} taslak
            </T>
          )}
        </View>
      </View>

      <Button title="Yeni kitap ekle" icon="add" style={{ marginTop: 20 }} onPress={() => router.push('/admin/new')} />
      <Button title="EPUB’dan kitap ekle" icon="document-attach-outline" kind="secondary" style={{ marginTop: 10 }} onPress={() => router.push('/admin/epub')} />
      <Button title="Hikâyeler (video)" icon="play-circle-outline" kind="secondary" style={{ marginTop: 10 }} onPress={() => router.push('/admin/stories')} />

      <View style={{ marginTop: 14, padding: 14, borderRadius: 16, backgroundColor: colors.surface, flexDirection: 'row', gap: 10 }}>
        <Icon name="information-circle-outline" size={20} color={colors.textSoft} />
        <T v="small" style={{ flex: 1, lineHeight: 18 }}>
          Yayına aldığın kitaplar, kullanıcılar uygulamayı yeniden açtığında görünür. Sunucuda hiç yayında kitap yoksa uygulama örnek kitapları gösterir.
        </T>
      </View>

      {err && <T style={{ color: colors.danger, marginTop: 16 }}>Hata: {err}</T>}
      {!books && !err && <ActivityIndicator color={colors.accent} style={{ marginTop: 30 }} />}

      {books && books.length === 0 && missing > 0 && (
        <View style={{ marginTop: 16, padding: 16, borderRadius: 18, borderWidth: 1, borderColor: colors.accent, backgroundColor: colors.accentSurface, gap: 10 }}>
          <T v="heading">{books.length === 0 ? 'Henüz kitap yok' : 'Örnek kitaplar'}</T>
          <T v="muted" style={{ lineHeight: 19 }}>
            Uygulamadaki {missing} örnek kitap henüz sunucuda değil. Tek dokunuşla ekle; hepsi yayında olur ve buradan düzenleyebilirsin.
          </T>
          <Button
            title={importing ? 'Ekleniyor…' : `${missing} örnek kitabı ekle`}
            icon="library-outline"
            disabled={importing}
            onPress={async () => {
              setImporting(true);
              try {
                await importSamples();
              } catch (e) {
                setErr((e as Error).message);
              }
              setImporting(false);
              refresh();
            }}
          />
        </View>
      )}

      {books && books.length > 0 && (
        <>
          <View style={{ marginTop: 20, flexDirection: 'row', alignItems: 'center', gap: 10, minHeight: 50, borderRadius: 16, backgroundColor: colors.surface, borderWidth: 1, borderColor: colors.border, paddingHorizontal: 14 }}>
            <Icon name="search" size={18} color={colors.textMuted} />
            <TextInput
              value={q}
              onChangeText={setQ}
              maxLength={60}
              placeholder="Kitap adı, yazar veya kimlik ara"
              placeholderTextColor={colors.textMuted}
              accessibilityLabel="Kitap ara"
              autoCorrect={false}
              style={{ flex: 1, minHeight: 48, color: colors.text, fontFamily: fonts.body, fontSize: 15 }}
            />
            {q ? <IconButton name="close" label="Aramayı temizle" onPress={() => setQ('')} /> : null}
          </View>
          <ScrollView horizontal showsHorizontalScrollIndicator={false} style={{ marginTop: 12, marginHorizontal: -20 }} contentContainerStyle={{ gap: 8, paddingHorizontal: 20 }}>
            <Chip label="Tümü" active={filter === 'all'} onPress={() => setFilter('all')} />
            {books.length > published && <Chip label={`Taslak (${books.length - published})`} active={filter === 'draft'} onPress={() => setFilter('draft')} />}
            {LANGS.map((l) => (
              <Chip key={l.id} label={`${l.id.toUpperCase()} (${books.filter((b) => b.langs.includes(l.id)).length})`} active={filter === l.id} onPress={() => setFilter(l.id)} />
            ))}
          </ScrollView>
          {(q || filter !== 'all') && (
            <T v="small" style={{ marginTop: 10 }}>
              {shown.length} kitap bulundu
            </T>
          )}
        </>
      )}

      <View style={{ marginTop: 14, gap: 10 }}>
        {shown.map((b) => (
          <Pressable
            key={b.id}
            accessibilityRole="button"
            onPress={() => router.push(`/admin/${b.id}`)}
            style={({ pressed }) => ({ flexDirection: 'row', alignItems: 'center', gap: 14, padding: 12, borderRadius: 18, backgroundColor: pressed ? colors.surfaceHigh : colors.surface, borderWidth: 1, borderColor: colors.border })}
          >
            <View style={{ width: 44, height: 64, borderRadius: 6, backgroundColor: b.color, alignItems: 'center', justifyContent: 'center', overflow: 'hidden' }}>
              {COVER_ART[b.id] ? (
                <Image source={COVER_ART[b.id]} style={{ width: 44, height: 64 }} accessibilityIgnoresInvertColors />
              ) : (
                <Text style={{ fontFamily: fonts.display, fontSize: 18, color: b.ink }}>{b.title[0]}</Text>
              )}
            </View>
            <View style={{ flex: 1, gap: 4 }}>
              <Text numberOfLines={1} style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>
                {b.title}
              </Text>
              <Text numberOfLines={1} style={{ fontFamily: fonts.body, fontSize: 12, color: colors.textMuted }}>
                {b.author}
                {b.kids_age_group ? ` · Çocuk ${b.kids_age_group}` : ''}
              </Text>
              <View style={{ flexDirection: 'row', gap: 4 }}>
                {LANGS.map((l) => (
                  <Text key={l.id} style={{ fontFamily: fonts.bodySemi, fontSize: 11, color: b.langs.includes(l.id) ? colors.text : colors.textDisabled, backgroundColor: b.langs.includes(l.id) ? colors.border : 'transparent', paddingHorizontal: 5, paddingVertical: 1, borderRadius: 4, overflow: 'hidden' }}>
                    {l.id.toUpperCase()}
                  </Text>
                ))}
              </View>
            </View>
            <View style={{ paddingHorizontal: 10, minHeight: 26, borderRadius: 13, justifyContent: 'center', backgroundColor: b.published ? colors.successSurface : colors.accentSurfaceHigh }}>
              <Text style={{ fontFamily: fonts.bodySemi, fontSize: 11, color: b.published ? colors.success : colors.accent }}>{b.published ? 'Yayında' : 'Taslak'}</Text>
            </View>
          </Pressable>
        ))}
      </View>
    </Screen>
  );
}

export default function AdminHome() {
  return (
    <AdminGate>
      <BookList />
    </AdminGate>
  );
}
