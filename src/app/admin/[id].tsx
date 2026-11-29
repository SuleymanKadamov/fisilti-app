// Admin paneli: kitap ekle / düzenle (genel bilgiler, kapak, 5 dilde başlık ve bölümler)
import * as ImagePicker from 'expo-image-picker';
import { router, useLocalSearchParams } from 'expo-router';
import React, { useEffect, useState } from 'react';
import { ActivityIndicator, KeyboardAvoidingView, Platform, Pressable, ScrollView, Switch, Text, TextInput, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { AdminGate } from '@/components/AdminGate';
import { BookCover } from '@/components/BookCover';
import { Button, Chip, Icon, IconButton, T } from '@/components/ui';
import { type Book, CATEGORY_IDS, type CategoryId, estimateDuration, formatTime, type Lang, LANGS } from '@/data/books';
import { catKey, useT } from '@/i18n';
import { type AdminBook, type AdminEdition, deleteBook, loadBook, saveBook, slugify, uploadCover } from '@/lib/admin';
import { coverUrl } from '@/lib/catalog';
import { success } from '@/lib/haptics';
import { colors, fonts } from '@/theme';

const COLORS = ['#6E2A2A', '#8A3B2E', '#B4622A', '#C9A227', '#3E5A3A', '#2F6B5E', '#2F4F6F', '#3B3F7A', '#5B3A6E', '#1F1F2A', '#E8D9C0', '#F2C4C4'];
const INKS = ['#F6E3D3', '#FFFFFF', '#1E1B16', '#3B2A17'];
const AGES = [null, '3-5', '6-8', '9-12'] as const;

const emptyBook = (): AdminBook => ({
  id: '',
  author: '',
  categories: [],
  color: '#6E2A2A',
  ink: '#F6E3D3',
  kids_age_group: null,
  description: { tr: '', en: '', uz: '' },
  published: false,
  cover_path: null,
  sort: 0,
});

function Field({ label, hint, children }: { label: string; hint?: string; children: React.ReactNode }) {
  return (
    <View style={{ gap: 6 }}>
      <T v="label">{label}</T>
      {children}
      {hint && <T v="small">{hint}</T>}
    </View>
  );
}

function Input(props: React.ComponentProps<typeof TextInput> & { big?: boolean }) {
  const { big, style, ...rest } = props;
  return (
    <TextInput
      placeholderTextColor={colors.textMuted}
      multiline={big}
      textAlignVertical={big ? 'top' : 'center'}
      {...rest}
      style={[{ minHeight: big ? 180 : 48, borderRadius: 14, borderWidth: 1, borderColor: colors.border, backgroundColor: colors.bgDeep, color: colors.text, paddingHorizontal: 14, paddingVertical: big ? 12 : 0, fontFamily: big ? fonts.reading : fonts.body, fontSize: 15, lineHeight: big ? 22 : undefined }, style]}
    />
  );
}

function Swatches({ list, value, onChange }: { list: string[]; value: string; onChange: (c: string) => void }) {
  const [hex, setHex] = useState(value);
  return (
    <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8, alignItems: 'center' }}>
      {list.map((c) => (
        <Pressable key={c} accessibilityRole="button" accessibilityLabel={c} accessibilityState={{ selected: value === c }} onPress={() => { onChange(c); setHex(c); }} style={{ width: 44, height: 44, borderRadius: 22, backgroundColor: c, borderWidth: value === c ? 3 : 1, borderColor: value === c ? colors.accent : colors.dim }} />
      ))}
      <Input
        value={hex}
        onChangeText={(v) => {
          setHex(v);
          if (/^#[0-9A-Fa-f]{6}$/.test(v)) onChange(v.toUpperCase());
        }}
        autoCapitalize="characters"
        maxLength={7}
        accessibilityLabel="Renk kodu"
        style={{ width: 100, minHeight: 44 }}
      />
    </View>
  );
}

function Editor({ id }: { id: string }) {
  const t = useT();
  const isNew = id === 'new';
  const [loading, setLoading] = useState(!isNew);
  const [book, setBook] = useState<AdminBook>(emptyBook);
  const [editions, setEditions] = useState<Partial<Record<Lang, AdminEdition>>>({});
  const [before, setBefore] = useState<Partial<Record<Lang, number>>>({});
  const [audio, setAudio] = useState<Record<string, string[]>>({});
  const [lang, setLang] = useState<Lang>('tr');
  const [open, setOpen] = useState<number | null>(0);
  const [busy, setBusy] = useState<null | 'save' | 'cover' | 'delete'>(null);
  const [msg, setMsg] = useState<{ ok: boolean; text: string } | null>(null);
  const [confirmDelete, setConfirmDelete] = useState(false);
  const [saved, setSaved] = useState(!isNew); // kitap sunucuda var mı

  useEffect(() => {
    if (isNew) return;
    loadBook(id)
      .then((r) => {
        if (!r) return setMsg({ ok: false, text: 'Kitap bulunamadı' });
        setBook(r.book);
        setEditions(r.editions);
        setBefore(Object.fromEntries(Object.entries(r.editions).map(([l, e]) => [l, e!.chapters.length])));
        setAudio(r.audio);
      })
      .catch((e: Error) => setMsg({ ok: false, text: e.message }))
      .finally(() => setLoading(false));
  }, [id, isNew]);

  const ed: AdminEdition = editions[lang] ?? { title: '', chapters: [] };
  const setEd = (next: AdminEdition) => setEditions((e) => ({ ...e, [lang]: next }));
  const setChapter = (i: number, patch: Partial<AdminEdition['chapters'][number]>) => setEd({ ...ed, chapters: ed.chapters.map((c, j) => (j === i ? { ...c, ...patch } : c)) });
  const patch = (p: Partial<AdminBook>) => setBook((b) => ({ ...b, ...p }));

  // canlı kapak önizlemesi
  const preview: Book = {
    id: book.id || 'yeni',
    title: editions.tr?.title || ed.title || 'Kitap adı',
    author: book.author || 'Yazar',
    categories: (book.categories.length ? book.categories : ['roman']) as CategoryId[],
    color: book.color,
    ink: book.ink,
    description: book.description,
    editions: {},
    coverUrl: book.cover_path ? coverUrl(book.cover_path, book.updated_at ?? book.cover_path) : undefined,
  };

  const problems: string[] = [];
  if (!/^[a-z0-9-]{2,60}$/.test(book.id)) problems.push('Kitap kimliği en az 2 karakter olmalı (küçük harf, rakam, tire).');
  if (!book.author.trim()) problems.push('Yazar adı boş.');
  const readyLangs = LANGS.filter((l) => editions[l.id]?.title.trim() && editions[l.id]!.chapters.some((c) => c.title.trim() && c.body.trim()));
  if (book.published && readyLangs.length === 0) problems.push('Yayınlamak için en az bir dilde başlık ve bölüm olmalı.');

  const save = async () => {
    if (problems.length) return setMsg({ ok: false, text: problems[0] });
    setBusy('save');
    setMsg(null);
    try {
      await saveBook(book, editions, before);
      setBefore(Object.fromEntries(Object.entries(editions).map(([l, e]) => [l, e!.chapters.filter((c) => c.title.trim() && c.body.trim()).length])));
      setSaved(true);
      success();
      setMsg({ ok: true, text: book.published ? 'Kaydedildi · Yayında' : 'Kaydedildi · Taslak' });
      if (isNew) router.replace(`/admin/${book.id}`);
    } catch (e) {
      const m = (e as Error).message;
      setMsg({ ok: false, text: /duplicate|unique/i.test(m) ? 'Bu kimlikte bir kitap zaten var.' : m });
    }
    setBusy(null);
  };

  const pickCover = async () => {
    if (!saved) return setMsg({ ok: false, text: 'Kapak yüklemeden önce kitabı bir kez kaydet.' });
    const r = await ImagePicker.launchImageLibraryAsync({ mediaTypes: ['images'], allowsEditing: true, aspect: [2, 3], quality: 0.85 });
    if (r.canceled || !r.assets[0]) return;
    setBusy('cover');
    try {
      const path = await uploadCover(book.id, r.assets[0].uri, r.assets[0].mimeType);
      patch({ cover_path: path, updated_at: String(Date.now()) });
      setMsg({ ok: true, text: 'Kapak yüklendi' });
    } catch (e) {
      setMsg({ ok: false, text: (e as Error).message });
    }
    setBusy(null);
  };

  const remove = async () => {
    if (!confirmDelete) {
      setConfirmDelete(true);
      setTimeout(() => setConfirmDelete(false), 4000);
      return;
    }
    setBusy('delete');
    try {
      await deleteBook(book.id);
      router.replace('/admin');
    } catch (e) {
      setMsg({ ok: false, text: (e as Error).message });
      setBusy(null);
    }
  };

  if (loading)
    return (
      <SafeAreaView style={{ flex: 1, backgroundColor: colors.bg }}>
        <ActivityIndicator color={colors.accent} style={{ marginTop: 80 }} />
      </SafeAreaView>
    );

  return (
    <SafeAreaView edges={['top']} style={{ flex: 1, backgroundColor: colors.bg }}>
      <KeyboardAvoidingView style={{ flex: 1 }} behavior={Platform.OS === 'ios' ? 'padding' : undefined}>
        {/* üst çubuk */}
        <View style={{ flexDirection: 'row', alignItems: 'center', gap: 10, paddingHorizontal: 16, paddingVertical: 8, borderBottomWidth: 1, borderColor: colors.border }}>
          <IconButton name="chevron-back" label="Geri" onPress={() => router.replace('/admin')} />
          <T v="heading" style={{ flex: 1 }} numberOfLines={1}>
            {isNew ? 'Yeni kitap' : editions.tr?.title || book.id}
          </T>
          <Button title={busy === 'save' ? 'Kaydediliyor…' : 'Kaydet'} icon="checkmark" disabled={!!busy} onPress={save} style={{ minHeight: 44, paddingHorizontal: 18 }} />
        </View>
        {msg && (
          <View accessibilityLiveRegion="polite" style={{ paddingHorizontal: 20, paddingVertical: 10, backgroundColor: msg.ok ? colors.successSurface : colors.dangerSurface }}>
            <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 13, color: msg.ok ? colors.success : colors.danger }}>{msg.text}</Text>
          </View>
        )}

        <ScrollView keyboardShouldPersistTaps="handled" contentContainerStyle={{ paddingBottom: 80 }}>
          <View style={{ width: '100%', maxWidth: 820, alignSelf: 'center', padding: 20, gap: 22 }}>
            {/* kapak + yayın */}
            <View style={{ flexDirection: 'row', gap: 18, alignItems: 'flex-start' }}>
              <View style={{ alignItems: 'center', gap: 10 }}>
                <BookCover book={preview} width={110} />
                <Button title={busy === 'cover' ? 'Yükleniyor…' : book.cover_path ? 'Kapağı değiştir' : 'Kapak yükle'} kind="secondary" icon="image-outline" disabled={!!busy} onPress={pickCover} style={{ minHeight: 44, paddingHorizontal: 12 }} />
                {book.cover_path && (
                  <Pressable accessibilityRole="button" onPress={() => patch({ cover_path: null })} style={{ minHeight: 44, justifyContent: 'center' }}>
                    <T v="small" style={{ color: colors.textSoft }}>Resmi kaldır (renkli kapak)</T>
                  </Pressable>
                )}
              </View>
              <View style={{ flex: 1, gap: 14 }}>
                <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', padding: 14, borderRadius: 16, backgroundColor: book.published ? colors.successSurface : colors.surface }}>
                  <View style={{ flex: 1 }}>
                    <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.text }}>{book.published ? 'Yayında' : 'Taslak'}</Text>
                    <T v="small">{book.published ? 'Kullanıcılar görebilir' : 'Sadece sen görürsün'}</T>
                  </View>
                  <Switch value={book.published} onValueChange={(v) => patch({ published: v })} trackColor={{ true: colors.success, false: colors.border }} accessibilityLabel="Yayında" />
                </View>
                <Field label="Yazar">
                  <Input value={book.author} onChangeText={(v) => patch({ author: v })} placeholder="ör. Sabahattin Ali" maxLength={200} accessibilityLabel="Yazar" />
                </Field>
              </View>
            </View>

            <Field label="Kitap kimliği" hint={isNew ? 'Bağlantılarda ve dosya adlarında kullanılır, sonradan değiştirilemez. Türkçe başlıktan otomatik oluşur.' : 'Değiştirilemez.'}>
              <Input value={book.id} editable={isNew} onChangeText={(v) => patch({ id: slugify(v) })} placeholder="ornek-kitap" autoCapitalize="none" accessibilityLabel="Kitap kimliği" style={!isNew ? { opacity: 0.6 } : undefined} />
            </Field>

            <Field label="Kategoriler">
              <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
                {CATEGORY_IDS.map((c) => {
                  const on = book.categories.includes(c);
                  return <Chip key={c} label={t(catKey(c))} active={on} onPress={() => patch({ categories: on ? book.categories.filter((x) => x !== c) : [...book.categories, c] })} />;
                })}
              </View>
            </Field>

            <Field label="Çocuk kitabı mı?" hint="Yaş grubu seçersen kitap sadece çocuk modunda görünür.">
              <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
                {AGES.map((a) => (
                  <Chip key={a ?? 'yok'} label={a ? `${a} yaş` : 'Hayır'} active={book.kids_age_group === a} onPress={() => patch({ kids_age_group: a })} />
                ))}
              </View>
            </Field>

            <Field label="Kapak rengi">
              <Swatches list={COLORS} value={book.color} onChange={(c) => patch({ color: c })} />
            </Field>
            <Field label="Kapak yazı rengi">
              <Swatches list={INKS} value={book.ink} onChange={(c) => patch({ ink: c })} />
            </Field>

            <Field label="Kısa açıklama">
              {(['tr', 'en', 'uz'] as const).map((l) => (
                <Input key={l} value={book.description[l]} onChangeText={(v) => patch({ description: { ...book.description, [l]: v } })} placeholder={l === 'tr' ? 'Türkçe' : l === 'en' ? 'English' : 'Oʻzbekcha'} multiline maxLength={600} accessibilityLabel={`Açıklama ${l}`} style={{ minHeight: 64, paddingVertical: 10, textAlignVertical: 'top' }} />
              ))}
            </Field>

            {/* diller ve bölümler */}
            <View style={{ gap: 12, marginTop: 6 }}>
              <T v="heading">Diller ve bölümler</T>
              <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
                {LANGS.map((l) => {
                  const e = editions[l.id];
                  const n = e?.chapters.length ?? 0;
                  return <Chip key={l.id} label={`${l.label}${n ? ` · ${n}` : ''}`} active={lang === l.id} dot={readyLangs.some((r) => r.id === l.id) ? colors.success : undefined} onPress={() => { setLang(l.id); setOpen(0); }} />;
                })}
              </View>

              <Field label={`Başlık (${LANGS.find((l) => l.id === lang)?.label})`} hint="Başlığı boş bırakırsan bu dil kaydedilmez / silinir.">
                <Input
                  value={ed.title}
                  onChangeText={(v) => {
                    setEd({ ...ed, title: v });
                    if (isNew && lang === 'tr') patch({ id: slugify(v) });
                  }}
                  placeholder="Kitabın bu dildeki adı"
                  maxLength={200}
                  accessibilityLabel="Başlık"
                />
              </Field>

              {ed.chapters.map((c, i) => {
                const isOpen = open === i;
                const voices = audio[`${lang}:${i}`] ?? [];
                const words = c.body.trim() ? c.body.trim().split(/\s+/).length : 0;
                return (
                  <View key={i} style={{ borderRadius: 18, borderWidth: 1, borderColor: isOpen ? colors.accent : colors.border, backgroundColor: colors.surface, overflow: 'hidden' }}>
                    <Pressable accessibilityRole="button" onPress={() => setOpen(isOpen ? null : i)} style={{ flexDirection: 'row', alignItems: 'center', gap: 12, padding: 14 }}>
                      <Text style={{ width: 24, fontFamily: fonts.display, fontSize: 16, color: colors.accent }}>{i + 1}</Text>
                      <View style={{ flex: 1 }}>
                        <Text numberOfLines={1} style={{ fontFamily: fonts.bodySemi, fontSize: 14, color: c.title ? colors.text : colors.textMuted }}>
                          {c.title || 'Başlıksız bölüm'}
                        </Text>
                        <T v="small">
                          {words} kelime · ~{formatTime(estimateDuration(c.body || ' '))}{i === 0 ? ' · ücretsiz' : ''}
                          {voices.length ? ` · 🎧 ${voices.length} ses` : ''}
                        </T>
                      </View>
                      <Icon name={isOpen ? 'chevron-up' : 'chevron-down'} size={18} color={colors.textMuted} />
                    </Pressable>
                    {isOpen && (
                      <View style={{ padding: 14, paddingTop: 0, gap: 10 }}>
                        <Input value={c.title} onChangeText={(v) => setChapter(i, { title: v })} placeholder="Bölüm adı" maxLength={200} accessibilityLabel="Bölüm adı" />
                        <Input big value={c.body} onChangeText={(v) => setChapter(i, { body: v })} placeholder={'Bölüm metnini buraya yapıştır.\n\nParagrafları boş bir satırla ayır.'} maxLength={200000} accessibilityLabel="Bölüm metni" />
                        {voices.length > 0 && <T v="small" style={{ color: colors.accent }}>Bu bölümün sesi var. Metni değiştirirsen sesi yeniden üretmen gerekir.</T>}
                        {i === ed.chapters.length - 1 && (
                          <Pressable accessibilityRole="button" onPress={() => setEd({ ...ed, chapters: ed.chapters.slice(0, -1) })} style={{ alignSelf: 'flex-start', flexDirection: 'row', alignItems: 'center', gap: 6, minHeight: 44 }}>
                            <Icon name="trash-outline" size={16} color={colors.danger} />
                            <T v="small" style={{ color: colors.danger }}>Bu bölümü sil</T>
                          </Pressable>
                        )}
                      </View>
                    )}
                  </View>
                );
              })}
              <Button
                title="Bölüm ekle"
                icon="add"
                kind="secondary"
                onPress={() => {
                  setEd({ ...ed, chapters: [...ed.chapters, { title: `${ed.chapters.length + 1}. Bölüm`, body: '' }] });
                  setOpen(ed.chapters.length);
                }}
              />
              <T v="small">İlk bölüm herkese ücretsiz, diğerleri sadece abonelere açılır. Bölüm sırası değiştirilemez; sadece son bölüm silinebilir.</T>
            </View>

            {!isNew && (
              <Button title={busy === 'delete' ? 'Siliniyor…' : confirmDelete ? 'Emin misin? Silmek için tekrar bas' : 'Kitabı tamamen sil'} kind="ghost" icon="trash-outline" disabled={!!busy} onPress={remove} style={{ marginTop: 20 }} />
            )}
          </View>
        </ScrollView>
      </KeyboardAvoidingView>
    </SafeAreaView>
  );
}

export default function AdminEdit() {
  const { id } = useLocalSearchParams<{ id: string }>();
  return (
    <AdminGate>
      <Editor key={String(id)} id={String(id)} />
    </AdminGate>
  );
}
