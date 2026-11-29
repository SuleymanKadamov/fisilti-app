// Admin paneli: hikâye videoları. Kitaba kısa dikey video (en fazla 1 dakika, 50 MB) yüklenir;
// uygulamada o kitabın halkasında, kitabın kendi animasyonlu sahnelerinden önce oynar.
import * as DocumentPicker from 'expo-document-picker';
import { router, useFocusEffect } from 'expo-router';
import React, { useCallback, useState } from 'react';
import { ActivityIndicator, Linking, Platform, Pressable, Text, TextInput, View } from 'react-native';
import { AdminGate } from '@/components/AdminGate';
import { BookCover } from '@/components/BookCover';
import { Button, Chip, Icon, IconButton, Screen, T } from '@/components/ui';
import { adultBooks, type Book, bookTitle } from '@/data/books';
import { type AdminStory, deleteStory, listStories, setStoryPublished, uploadStory } from '@/lib/admin';
import { canPlayVideo, useStories } from '@/lib/stories';
import { colors, fonts } from '@/theme';

const norm = (s: string) => s.toLocaleLowerCase('tr').normalize('NFD').replace(/[̀-ͯ]/g, '').replace(/ı/g, 'i').replace(/[‘’ʻ'`]/g, '');
const LANG_OPTS: { id: 'tr' | 'en' | 'uz' | null; label: string }[] = [
  { id: null, label: 'Her dil' },
  { id: 'tr', label: 'Türkçe' },
  { id: 'uz', label: 'Oʻzbekcha' },
  { id: 'en', label: 'English' },
];

async function readBytes(a: DocumentPicker.DocumentPickerAsset) {
  if (Platform.OS === 'web' && a.file) return new Uint8Array(await a.file.arrayBuffer());
  return new Uint8Array(await (await fetch(a.uri)).arrayBuffer());
}

function StoriesAdmin() {
  const [items, setItems] = useState<AdminStory[] | null>(null);
  const [err, setErr] = useState<string | null>(null);
  const [q, setQ] = useState('');
  const [book, setBook] = useState<Book | null>(null);
  const [file, setFile] = useState<DocumentPicker.DocumentPickerAsset | null>(null);
  const [caption, setCaption] = useState('');
  const [lang, setLang] = useState<'tr' | 'en' | 'uz' | null>(null);
  const [busy, setBusy] = useState(false);
  const [msg, setMsg] = useState<string | null>(null);
  const [confirmId, setConfirmId] = useState<string | null>(null); // silmeden önce bir kez daha sor

  const refresh = useCallback(() => {
    listStories()
      .then((x) => {
        setItems(x);
        setErr(null);
      })
      .catch((e: Error) => setErr(/stories/.test(e.message) ? 'Hikâye tablosu yok. Önce Supabase’de 20261120000000_stories.sql dosyasını çalıştır.' : e.message));
  }, []);
  useFocusEffect(refresh);

  const found = q.trim() ? adultBooks.filter((b) => norm(`${b.title} ${b.author} ${b.id} ${Object.values(b.editions).map((e) => e?.title).join(' ')}`).includes(norm(q.trim()))).slice(0, 8) : [];

  const pick = async () => {
    const r = await DocumentPicker.getDocumentAsync({ type: Platform.OS === 'web' ? ['video/mp4', 'video/quicktime', 'video/webm', '.mp4', '.mov', '.webm'] : 'video/*', copyToCacheDirectory: true });
    if (r.canceled) return;
    const a = r.assets[0];
    if (a.size && a.size > 50 * 1024 * 1024) {
      setMsg('Video 50 MB’tan büyük. Daha kısa ya da daha düşük kalitede kaydet.');
      return;
    }
    setFile(a);
    setMsg(null);
  };

  const save = async () => {
    if (!book || !file) return;
    setBusy(true);
    setMsg(null);
    try {
      await uploadStory(book.id, await readBytes(file), file.mimeType, caption, lang);
      setFile(null);
      setCaption('');
      setMsg('Yüklendi. Kullanıcılar uygulamayı yeniden açınca görür.');
      useStories.getState().load(true).catch(() => {});
      refresh();
    } catch (e) {
      setMsg(`Hata: ${(e as Error).message}`);
    } finally {
      setBusy(false);
    }
  };

  return (
    <Screen>
      <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12, marginTop: 8 }}>
        <IconButton name="chevron-back" label="Geri" onPress={() => (router.canGoBack() ? router.back() : router.replace('/admin'))} />
        <View style={{ flex: 1 }}>
          <T v="title">Hikâyeler</T>
          {items && <T v="small">{items.length} video · {items.filter((x) => x.published).length} yayında</T>}
        </View>
      </View>

      <View style={{ marginTop: 14, padding: 14, borderRadius: 16, backgroundColor: colors.surface, flexDirection: 'row', gap: 10 }}>
        <Icon name="information-circle-outline" size={20} color={colors.textSoft} />
        <T v="small" style={{ flex: 1, lineHeight: 18 }}>
          Dikey (9:16), en fazla 1 dakikalık video yükle. Video yoksa da her kitabın halkası çalışır: kapak animasyonu, soru–cevap ve Bilge’nin anlatımıyla. Sadece kendi çektiğin ya da kullanma iznin olan görüntü ve müzikleri kullan.
          {!canPlayVideo() && '\n\nBu cihazdaki uygulama sürümü video oynatamıyor; yeni sürüm yüklenince videolar görünür.'}
        </T>
      </View>

      {/* yeni video */}
      <View style={{ marginTop: 16, padding: 16, borderRadius: 18, backgroundColor: colors.surface, gap: 12, borderWidth: 1, borderColor: colors.border }}>
        <T v="heading">Yeni hikâye</T>
        {book ? (
          <View style={{ flexDirection: 'row', alignItems: 'center', gap: 12 }}>
            <BookCover book={book} width={44} />
            <View style={{ flex: 1 }}>
              <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>{bookTitle(book, 'tr')}</Text>
              <T v="small">{book.author}</T>
            </View>
            <Chip label="Değiştir" onPress={() => setBook(null)} />
          </View>
        ) : (
          <View style={{ gap: 8 }}>
            <TextInput
              value={q}
              onChangeText={setQ}
              placeholder="Kitap ara (ad, yazar)"
              placeholderTextColor={colors.textMuted}
              style={{ height: 46, borderRadius: 14, paddingHorizontal: 14, backgroundColor: colors.bg, color: colors.text, fontFamily: fonts.body, fontSize: 15, borderWidth: 1, borderColor: colors.border }}
            />
            {found.map((b) => (
              <Pressable key={b.id} onPress={() => setBook(b)} style={{ flexDirection: 'row', alignItems: 'center', gap: 10, paddingVertical: 6 }}>
                <BookCover book={b} width={30} />
                <View style={{ flex: 1 }}>
                  <Text numberOfLines={1} style={{ fontFamily: fonts.bodyMedium, fontSize: 14, color: colors.text }}>{bookTitle(b, 'tr')}</Text>
                  <T v="small">{b.author}</T>
                </View>
              </Pressable>
            ))}
          </View>
        )}

        <Button title={file ? `Video: ${file.name}` : 'Video seç'} icon="videocam-outline" kind="secondary" onPress={pick} />

        <TextInput
          value={caption}
          onChangeText={setCaption}
          multiline
          maxLength={300}
          placeholder={'Videonun üstündeki yazı (isteğe bağlı)\nör. — Bu nasıl bir kitap?\n— Kitap değil, bir dünya.'}
          placeholderTextColor={colors.textMuted}
          style={{ minHeight: 80, borderRadius: 14, padding: 12, backgroundColor: colors.bg, color: colors.text, fontFamily: fonts.body, fontSize: 14, borderWidth: 1, borderColor: colors.border, textAlignVertical: 'top' }}
        />
        <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
          {LANG_OPTS.map((o) => (
            <Chip key={o.label} label={o.label} active={lang === o.id} onPress={() => setLang(o.id)} />
          ))}
        </View>
        <Button title={busy ? 'Yükleniyor…' : 'Yükle ve yayınla'} icon="cloud-upload-outline" disabled={!book || !file || busy} onPress={save} />
        {msg && <T style={{ color: msg.startsWith('Hata') ? colors.danger : colors.success }}>{msg}</T>}
      </View>

      {err && <T style={{ color: colors.danger, marginTop: 16 }}>{err}</T>}
      {!items && !err && <ActivityIndicator color={colors.accent} style={{ marginTop: 30 }} />}

      <View style={{ marginTop: 18, gap: 10, paddingBottom: 60 }}>
        {(items ?? []).map((s) => {
          const b = adultBooks.find((x) => x.id === s.book_id);
          return (
            <View key={s.id} style={{ padding: 12, borderRadius: 16, backgroundColor: colors.surface, flexDirection: 'row', gap: 12, alignItems: 'center' }}>
              {b ? <BookCover book={b} width={40} /> : <View style={{ width: 40, height: 58, borderRadius: 4, backgroundColor: colors.border }} />}
              <View style={{ flex: 1, gap: 2 }}>
                <Text numberOfLines={1} style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: colors.text }}>{b ? bookTitle(b, 'tr') : s.book_id}</Text>
                <T v="small" numberOfLines={2}>
                  {[LANG_OPTS.find((o) => o.id === s.lang)?.label, s.caption].filter(Boolean).join(' · ')}
                </T>
                <View style={{ flexDirection: 'row', gap: 8, marginTop: 6 }}>
                  <Chip label="İzle" onPress={() => Linking.openURL(s.url)} />
                  <Chip
                    label={s.published ? 'Yayından kaldır' : 'Yayınla'}
                    onPress={() =>
                      setStoryPublished(s.id, !s.published)
                        .then(refresh)
                        .catch((e: Error) => setErr(e.message))
                    }
                  />
                  <Chip
                    label={confirmId === s.id ? 'Emin misin? Sil' : 'Sil'}
                    active={confirmId === s.id}
                    onPress={() => {
                      if (confirmId !== s.id) return setConfirmId(s.id);
                      setConfirmId(null);
                      deleteStory(s)
                        .then(refresh)
                        .catch((e: Error) => setErr(e.message));
                    }}
                  />
                </View>
              </View>
              <View style={{ paddingHorizontal: 10, minHeight: 26, borderRadius: 13, justifyContent: 'center', backgroundColor: s.published ? colors.successSurface : colors.accentSurfaceHigh }}>
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 11, color: s.published ? colors.success : colors.accent }}>{s.published ? 'Yayında' : 'Gizli'}</Text>
              </View>
            </View>
          );
        })}
      </View>
    </Screen>
  );
}

export default function AdminStories() {
  return (
    <AdminGate>
      <StoriesAdmin />
    </AdminGate>
  );
}
