// Kitap sayfası: puan ver, yorum yaz, yorumları oku; uygunsuz yorumu şikâyet et, yazanı engelle.
import React, { useEffect, useState } from 'react';
import { ActivityIndicator, Alert, Platform, Pressable, Text, TextInput, View } from 'react-native';
import { type TKey, useT } from '@/i18n';
import {
  blockReviewAuthor,
  deleteReview,
  fetchMyReview,
  fetchReviews,
  reportReview,
  type ReportReason,
  type Review,
  saveReview,
  useCommunity,
} from '@/lib/community';
import { success } from '@/lib/haptics';
import { formatDate } from '@/lib/pricing';
import { supabase } from '@/lib/supabase';
import { useApp } from '@/store';
import { colors, fonts } from '@/theme';
import { RatingBadge, StarPicker, Stars } from './Stars';
import { Button, Icon, Sheet, T, Tap } from './ui';

const REASONS: [ReportReason, TKey][] = [
  ['offensive', 'review.r.offensive'],
  ['spam', 'review.r.spam'],
  ['spoiler', 'review.r.spoiler'],
  ['other', 'review.r.other'],
];

function confirm(title: string, msg: string, ok: string, cancel: string, onOk: () => void) {
  if (Platform.OS === 'web') {
    if (window.confirm(`${title}\n\n${msg}`)) onOk();
    return;
  }
  Alert.alert(title, msg, [{ text: cancel, style: 'cancel' }, { text: ok, style: 'destructive', onPress: onOk }]);
}

export function Reviews({ bookId, lang }: { bookId: string; lang: string }) {
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const account = useApp((s) => s.account);
  const rating = useCommunity((s) => s.ratings[bookId]);
  const [list, setList] = useState<Review[] | null>(null);
  const [more, setMore] = useState(false);
  const [mine, setMine] = useState<{ rating: number; body: string | null } | null>(null);
  const [edit, setEdit] = useState(false);
  const [stars, setStars] = useState(0);
  const [body, setBody] = useState('');
  const [busy, setBusy] = useState(false);
  const [menu, setMenu] = useState<Review | null>(null);
  const [reporting, setReporting] = useState(false);
  const [notice, setNotice] = useState<string | null>(null);
  const [expanded, setExpanded] = useState<Record<string, boolean>>({});
  const online = !!supabase && !!account && !account.demo;

  // rev değişince liste yeniden çekilir (kaydet/sil/engelle sonrası)
  const [rev, setRev] = useState(0);
  const reload = () => setRev((r) => r + 1);
  useEffect(() => {
    if (!online) return;
    let live = true;
    Promise.all([fetchReviews(bookId), fetchMyReview(bookId)])
      .then(([l, m]) => {
        if (!live) return;
        setList(l ?? []);
        setMore((l?.length ?? 0) >= 20);
        setMine(m);
      })
      .catch(() => live && setList([]));
    return () => {
      live = false;
    };
  }, [online, bookId, rev]);

  if (!online) return null;

  const openEditor = (initial?: number) => {
    setStars(initial ?? mine?.rating ?? 0);
    setBody(mine?.body ?? '');
    setEdit(true);
  };

  const save = async () => {
    if (!stars || busy) return;
    setBusy(true);
    const ok = await saveReview(bookId, stars, body, lang);
    setBusy(false);
    if (!ok) return setNotice(t('review.failed'));
    success();
    setEdit(false);
    reload();
  };

  const remove = () =>
    confirm(t('review.deleteTitle'), t('review.deleteMsg'), t('common.delete'), t('common.cancel'), async () => {
      setBusy(true);
      await deleteReview(bookId);
      setBusy(false);
      setEdit(false);
      setMenu(null);
      reload();
    });

  const loadMore = async () => {
    const last = list?.[list.length - 1];
    if (!last) return;
    const next = await fetchReviews(bookId, last.createdAt);
    if (next) {
      setList((l) => [...(l ?? []), ...next]);
      setMore(next.length >= 20);
    }
  };

  return (
    <View style={{ marginTop: 30 }}>
      <View style={{ flexDirection: 'row', alignItems: 'center', justifyContent: 'space-between', gap: 12 }}>
        <T v="label">{t('review.title')}</T>
        {rating && <RatingBadge avg={rating.avg} n={rating.n} size={13} />}
      </View>

      {/* benim puanım: yıldıza dokununca yazma paneli açılır */}
      <View style={{ marginTop: 12, padding: 14, borderRadius: 18, backgroundColor: colors.surfaceLow, borderWidth: 1, borderColor: colors.border, gap: 6 }}>
        <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 14, color: colors.text }}>{mine ? t('review.yours') : t('review.ask')}</Text>
        <StarPicker value={mine?.rating ?? 0} onChange={(v) => openEditor(v)} size={30} />
        {mine?.body ? (
          <Text numberOfLines={3} style={{ fontFamily: fonts.body, fontSize: 13, color: colors.textOnTint, lineHeight: 19 }}>
            {mine.body}
          </Text>
        ) : null}
        {mine && (
          <Tap onPress={() => openEditor()} style={{ minHeight: 44, justifyContent: 'center', alignSelf: 'flex-start' }}>
            <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 13, color: colors.accent }}>{mine.body ? t('review.edit') : t('review.addText')}</Text>
          </Tap>
        )}
      </View>

      {list === null ? (
        <ActivityIndicator color={colors.accent} style={{ marginTop: 18 }} />
      ) : list.length === 0 ? (
        <T v="muted" style={{ marginTop: 14 }}>
          {t('review.empty')}
        </T>
      ) : (
        list.map((r) => (
          <View key={r.id} style={{ paddingVertical: 14, borderBottomWidth: 1, borderColor: colors.borderSubtle, gap: 6 }}>
            <View style={{ flexDirection: 'row', alignItems: 'center', gap: 10 }}>
              <View style={{ width: 32, height: 32, borderRadius: 16, backgroundColor: colors.wine, alignItems: 'center', justifyContent: 'center' }}>
                <Text style={{ fontFamily: fonts.display, fontSize: 14, color: colors.textBright }}>{r.name.replace('@', '')[0]?.toLocaleUpperCase('tr') ?? '?'}</Text>
              </View>
              <View style={{ flex: 1, gap: 2 }}>
                <Text style={{ fontFamily: fonts.bodySemi, fontSize: 13.5, color: colors.text }}>
                  {r.name}
                  {r.mine ? ` · ${t('review.you')}` : ''}
                </Text>
                <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8 }}>
                  <Stars value={r.rating} size={12} />
                  <Text style={{ fontFamily: fonts.body, fontSize: 11, color: colors.textMuted }}>{formatDate(new Date(r.createdAt).getTime(), uiLang)}</Text>
                </View>
              </View>
              <Pressable accessibilityRole="button" accessibilityLabel={t('review.more')} onPress={() => setMenu(r)} style={{ minWidth: 44, minHeight: 44, alignItems: 'center', justifyContent: 'center' }}>
                <Icon name="ellipsis-horizontal" size={18} color={colors.textMuted} />
              </Pressable>
            </View>
            <Pressable onPress={() => setExpanded((e) => ({ ...e, [r.id]: !e[r.id] }))} accessibilityRole="text">
              <Text numberOfLines={expanded[r.id] ? undefined : 6} style={{ fontFamily: fonts.body, fontSize: 14, color: colors.textOnTintStrong, lineHeight: 21 }}>
                {r.body}
              </Text>
            </Pressable>
          </View>
        ))
      )}
      {more && <Button title={t('review.loadMore')} kind="secondary" style={{ marginTop: 14 }} onPress={loadMore} />}
      {notice && (
        <T v="small" style={{ marginTop: 10, color: colors.danger }}>
          {notice}
        </T>
      )}

      {/* puan + yorum yazma paneli */}
      <Sheet visible={edit} onClose={() => setEdit(false)}>
        <View style={{ gap: 14, paddingBottom: 6 }}>
          <T v="heading">{mine ? t('review.editTitle') : t('review.writeTitle')}</T>
          <StarPicker value={stars} onChange={setStars} />
          <TextInput
            value={body}
            onChangeText={setBody}
            maxLength={1000}
            multiline
            placeholder={t('review.placeholder')}
            placeholderTextColor={colors.textMuted}
            accessibilityLabel={t('review.placeholder')}
            style={{ minHeight: 120, maxHeight: 240, textAlignVertical: 'top', borderRadius: 16, borderWidth: 1, borderColor: colors.border, backgroundColor: colors.surfaceLow, padding: 14, color: colors.text, fontFamily: fonts.body, fontSize: 15, lineHeight: 21 }}
          />
          <T v="small">{t('review.rules')}</T>
          <Button title={busy ? t('review.saving') : t('common.save')} disabled={!stars || busy} onPress={save} />
          {mine && <Button title={t('review.delete')} kind="secondary" onPress={remove} />}
        </View>
      </Sheet>

      {/* yorum menüsü: kendi yorumunsa düzenle/sil, başkasınınsa şikâyet et/engelle */}
      <Sheet
        visible={!!menu}
        onClose={() => {
          setMenu(null);
          setReporting(false);
        }}
      >
        {menu && (
          <View style={{ gap: 10, paddingBottom: 6 }}>
            {menu.mine ? (
              <>
                <Button
                  title={t('review.edit')}
                  kind="secondary"
                  onPress={() => {
                    setMenu(null);
                    openEditor();
                  }}
                />
                <Button title={t('review.delete')} kind="secondary" onPress={remove} />
              </>
            ) : reporting ? (
              <>
                <T v="heading">{t('review.reportWhy')}</T>
                {REASONS.map(([r, k]) => (
                  <Button
                    key={r}
                    title={t(k)}
                    kind="secondary"
                    onPress={async () => {
                      const ok = await reportReview(menu.id, r);
                      setMenu(null);
                      setReporting(false);
                      setNotice(ok ? t('review.reported') : t('review.failed'));
                    }}
                  />
                ))}
              </>
            ) : (
              <>
                <Button title={t('review.report')} icon="flag-outline" kind="secondary" onPress={() => setReporting(true)} />
                <Button
                  title={t('review.block', { name: menu.name })}
                  icon="ban-outline"
                  kind="secondary"
                  onPress={() =>
                    confirm(t('review.blockTitle'), t('review.blockMsg', { name: menu.name }), t('review.blockOk'), t('common.cancel'), async () => {
                      const ok = await blockReviewAuthor(menu.id);
                      setMenu(null);
                      setNotice(ok ? t('review.blocked') : t('review.failed'));
                      if (ok) setList((l) => (l ?? []).filter((x) => x.name !== menu.name));
                    })
                  }
                />
              </>
            )}
          </View>
        )}
      </Sheet>
    </View>
  );
}
