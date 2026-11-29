// Admin paneli: EPUB dosyalarından toplu kitap ekleme.
// Dosyalar seçilir → telefonda/tarayıcıda okunur → kontrol edilir → TASLAK olarak eklenir.
import * as DocumentPicker from 'expo-document-picker';
import { router } from 'expo-router';
import React, { useState } from 'react';
import { ActivityIndicator, Platform, Pressable, Text, View } from 'react-native';
import { AdminGate } from '@/components/AdminGate';
import { Button, Chip, Icon, IconButton, Screen, T } from '@/components/ui';
import { type Lang, LANGS } from '@/data/books';
import { importEpub } from '@/lib/admin';
import { type EpubBook, parseEpub } from '@/lib/epub';
import { colors, fonts } from '@/theme';

type Item = {
  key: string;
  name: string;
  book?: EpubBook;
  error?: string;
  lang: Lang | null;
  status?: 'saving' | 'done' | 'failed';
  id?: string;
  note?: string;
};

async function readBytes(a: DocumentPicker.DocumentPickerAsset) {
  if (Platform.OS === 'web' && a.file) return new Uint8Array(await a.file.arrayBuffer());
  return new Uint8Array(await (await fetch(a.uri)).arrayBuffer());
}

function EpubImport() {
  const [items, setItems] = useState<Item[]>([]);
  const [reading, setReading] = useState(false);
  const [saving, setSaving] = useState(false);
  const update = (key: string, patch: Partial<Item>) => setItems((list) => list.map((x) => (x.key === key ? { ...x, ...patch } : x)));

  const pick = async () => {
    const r = await DocumentPicker.getDocumentAsync({
      type: Platform.OS === 'web' ? ['.epub', 'application/epub+zip'] : '*/*',
      multiple: true,
      copyToCacheDirectory: true,
    });
    if (r.canceled) return;
    setReading(true);
    const added: Item[] = [];
    for (const a of r.assets) {
      const key = `${a.name}-${a.size}-${Math.random().toString(36).slice(2, 7)}`;
      if (!/\.epub$/i.test(a.name)) {
        added.push({ key, name: a.name, error: 'EPUB dosyası değil', lang: null });
        continue;
      }
      try {
        // Arayüz donmasın diye her dosyadan önce kısa bir mola
        await new Promise((res) => setTimeout(res, 30));
        const book = parseEpub(await readBytes(a));
        added.push({ key, name: a.name, book, lang: book.lang });
      } catch (e) {
        added.push({ key, name: a.name, error: (e as Error).message, lang: null });
      }
    }
    setItems((list) => [...list, ...added]);
    setReading(false);
  };

  const ready = items.filter((x) => x.book && x.lang && x.status !== 'done');
  const needLang = items.filter((x) => x.book && !x.lang && x.status !== 'done').length;
  const done = items.filter((x) => x.status === 'done');

  const saveAll = async () => {
    setSaving(true);
    for (const it of ready) {
      update(it.key, { status: 'saving' });
      try {
        const r = await importEpub(it.book!, it.lang!);
        update(it.key, { status: 'done', id: r.id, note: r.coverError ? `Kapak yüklenemedi: ${r.coverError}` : undefined });
      } catch (e) {
        update(it.key, { status: 'failed', note: (e as Error).message });
      }
    }
    setSaving(false);
  };

  return (
    <Screen>
      <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12, marginTop: 8 }}>
        <IconButton name="chevron-back" label="Geri" onPress={() => (router.canGoBack() ? router.back() : router.replace('/admin'))} />
        <View style={{ flex: 1 }}>
          <T v="title">EPUB’dan ekle</T>
          <T v="small">Bir veya birden çok dosya seçebilirsin</T>
        </View>
      </View>

      <View style={{ marginTop: 16, padding: 14, borderRadius: 16, backgroundColor: colors.surface, flexDirection: 'row', gap: 10 }}>
        <Icon name="information-circle-outline" size={20} color={colors.textSoft} />
        <T v="small" style={{ flex: 1, lineHeight: 18 }}>
          Kitapların adı, yazarı, dili, kapağı ve bölümleri dosyadan otomatik alınır. Hepsi TASLAK olarak eklenir; kontrol edip kategorisini seçtikten sonra yayına alırsın. Sadece hakkı sende olan ya da telifi bitmiş kitapları ekle.
        </T>
      </View>

      <Button title={reading ? 'Okunuyor…' : 'EPUB dosyası seç'} icon="document-attach-outline" disabled={reading || saving} style={{ marginTop: 16 }} onPress={pick} />
      {reading && <ActivityIndicator color={colors.accent} style={{ marginTop: 14 }} />}

      <View style={{ marginTop: 18, gap: 10 }}>
        {items.map((it) => (
          <View key={it.key} style={{ padding: 14, borderRadius: 18, backgroundColor: colors.surface, borderWidth: 1, borderColor: it.error || it.status === 'failed' ? colors.danger : it.status === 'done' ? colors.success : colors.border, gap: 8 }}>
            <View style={{ flexDirection: 'row', alignItems: 'flex-start', gap: 10 }}>
              <View style={{ flex: 1, gap: 3 }}>
                <Text numberOfLines={2} style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>
                  {it.book?.title ?? it.name}
                </Text>
                {it.book ? (
                  <T v="small">
                    {it.book.author} · {it.book.chapters.length} bölüm · ~{Math.max(1, Math.round(it.book.words / 230 / 60))} sa okuma{it.book.cover ? ' · kapak ✓' : ' · kapak yok'}
                  </T>
                ) : (
                  <T v="small" style={{ color: colors.danger }}>
                    {it.error}
                  </T>
                )}
              </View>
              {it.status !== 'done' && it.status !== 'saving' && (
                <IconButton name="close" label="Listeden çıkar" onPress={() => setItems((l) => l.filter((x) => x.key !== it.key))} />
              )}
              {it.status === 'saving' && <ActivityIndicator color={colors.accent} />}
            </View>

            {it.book && it.status !== 'done' && (
              <View style={{ gap: 6 }}>
                <T v="small">{it.lang ? 'Kitabın dili:' : `Dil tanınmadı (${it.book.rawLang || 'yok'}) — seç:`}</T>
                <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 6 }}>
                  {LANGS.map((l) => (
                    <Chip key={l.id} label={l.label} active={it.lang === l.id} onPress={() => update(it.key, { lang: l.id })} />
                  ))}
                </View>
                {it.book.chapters.length > 0 && (
                  <T v="small" numberOfLines={2}>
                    İlk bölümler: {it.book.chapters.slice(0, 4).map((c) => c.title).join(' · ')}
                  </T>
                )}
              </View>
            )}

            {it.note && (
              <T v="small" style={{ color: it.status === 'failed' ? colors.danger : colors.accent }}>
                {it.note}
              </T>
            )}
            {it.status === 'done' && it.id && (
              <Pressable accessibilityRole="button" onPress={() => router.push(`/admin/${it.id}`)} style={{ flexDirection: 'row', alignItems: 'center', gap: 6, minHeight: 44 }}>
                <Icon name="checkmark-circle" size={18} color={colors.success} />
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13, color: colors.success }}>Taslak eklendi — düzenlemek için dokun</Text>
              </Pressable>
            )}
          </View>
        ))}
      </View>

      {items.length > 0 && (
        <View style={{ marginTop: 18, gap: 10, marginBottom: 30 }}>
          {needLang > 0 && <T v="small">{needLang} kitabın dilini seçmen gerekiyor.</T>}
          <Button title={saving ? 'Ekleniyor…' : `${ready.length} kitabı taslak olarak ekle`} icon="cloud-upload-outline" disabled={saving || ready.length === 0} onPress={saveAll} />
          {done.length > 0 && !saving && <Button title="Kitap listesine dön" kind="secondary" onPress={() => router.replace('/admin')} />}
        </View>
      )}
    </Screen>
  );
}

export default function AdminEpub() {
  return (
    <AdminGate>
      <EpubImport />
    </AdminGate>
  );
}
