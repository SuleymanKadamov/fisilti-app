// Kayıt: Google (Gmail) ile giriş → fotoğraf, ad, doğum günü, ilgi alanları, uygulama dili
import { router } from 'expo-router';
import React, { useEffect, useState, useRef } from 'react';
import { ActivityIndicator, KeyboardAvoidingView, Platform, Pressable, ScrollView, Text, TextInput, View } from 'react-native';
import { SafeAreaView } from 'react-native-safe-area-context';
import { AvatarPicker } from '@/components/Avatar';
import { BackHeader, Button, Chip, Icon, T, ThresholdGlow } from '@/components/ui';
import { CATEGORY_IDS, type CategoryId } from '@/data/books';
import { catKey, UI_LANGS, useT } from '@/i18n';
import { type AuthUser, restoreAccount, saveAccount, sessionUser, signInWithGoogle, uploadAvatar } from '@/lib/auth';
import { success } from '@/lib/haptics';
import { backendEnabled, supabase } from '@/lib/supabase';
import { LegalLinks } from '@/components/LegalLinks';
import { ageFrom, useApp } from '@/store';
import { colors, fonts } from '@/theme';

const input = {
  minHeight: 52,
  borderRadius: 16,
  borderWidth: 1,
  borderColor: colors.border,
  backgroundColor: colors.surface,
  color: colors.text,
  paddingHorizontal: 16,
  fontFamily: fonts.body,
  fontSize: 15,
} as const;

// İsimden kontrol karakterlerini ve HTML işaretlerini temizler
const cleanName = (s: string) => s.replace(/[\u0000-\u001F\u007F<>]/g, '').replace(/\s+/g, ' ').trim().slice(0, 40);

function parseBirthday(d: string, m: string, y: string): string | null {
  const day = Number(d);
  const mon = Number(m);
  const yr = Number(y);
  if (!Number.isInteger(day) || !Number.isInteger(mon) || !Number.isInteger(yr) || yr < 1900) return null;
  const dt = new Date(Date.UTC(yr, mon - 1, day));
  if (dt.getUTCFullYear() !== yr || dt.getUTCMonth() !== mon - 1 || dt.getUTCDate() !== day) return null; // 31 Şubat gibi tarihler
  if (dt.getTime() > Date.now()) return null;
  return `${yr}-${String(mon).padStart(2, '0')}-${String(day).padStart(2, '0')}`;
}

export default function Signup() {
  const t = useT();
  const uiLang = useApp((s) => s.uiLang);
  const setUiLang = useApp((s) => s.setUiLang);
  const completeSignup = useApp((s) => s.completeSignup);

  const [user, setUser] = useState<AuthUser | null>(null);
  const [step, setStep] = useState<'auth' | 'form'>(backendEnabled ? 'auth' : 'form');
  const [busy, setBusy] = useState(false);
  const [authError, setAuthError] = useState('');
  const [photo, setPhoto] = useState<string | undefined>();
  const [name, setName] = useState('');
  const [d, setD] = useState('');
  const [m, setM] = useState('');
  const [y, setY] = useState('');
  const [picked, setPicked] = useState<CategoryId[]>(['roman']);
  const [error, setError] = useState('');

  const handled = useRef(false); // oturum iki yoldan gelebilir (buton / dönüş adresi): hesabı bir kez işle
  // Google'dan geri dönüldüyse oturum açıktır, doğrudan forma geç.
  // Android'de dönüş adresini uygulama yakalayıp bu ekranı yeniden açabilir: o yüzden hem açılışta hem de
  // oturum biraz sonra açılırsa (onAuthStateChange) forma geçilir. Web'de de aynı yol kullanılır.
  useEffect(() => {
    if (!backendEnabled) return;
    const proceed = async (u: AuthUser | null) => {
      if (!u || handled.current) return;
      handled.current = true;
      // daha önce kayıt olmuşsa formu tekrar doldurtma
      if (await restoreAccount(u).catch(() => false)) return router.replace('/');
      setUser(u);
      setName(cleanName(u.name));
      if (u.avatarUrl) setPhoto(u.avatarUrl);
      setBusy(false);
      setStep('form');
    };
    sessionUser().then(proceed).catch(() => {});
    const sub = supabase?.auth.onAuthStateChange((event, session) => {
      if (event === 'SIGNED_IN' && session) sessionUser().then(proceed).catch(() => {});
    });
    return () => sub?.data.subscription.unsubscribe();
  }, []);

  const google = async () => {
    setBusy(true);
    setAuthError('');
    try {
      const u = await signInWithGoogle();
      if (!u || handled.current) return; // vazgeçti ya da dönüş adresi yolu zaten işledi
      handled.current = true;
      if (await restoreAccount(u)) return router.replace('/'); // eski hesap: formu tekrar doldurma
      setUser(u);
      setName(cleanName(u.name));
      if (u.avatarUrl) setPhoto(u.avatarUrl);
      setStep('form');
    } catch {
      setAuthError(t('signup.authError'));
    } finally {
      setBusy(false);
    }
  };

  const finish = async () => {
    const n = cleanName(name);
    const birthday = parseBirthday(d, m, y);
    if (!n) return setError(t('signup.namePh'));
    if (!birthday) return setError(t('signup.invalidDate'));
    if (ageFrom(birthday) < 13) return setError(t('signup.tooYoung'));
    setError('');
    setBusy(true);
    try {
      let avatarUri = photo;
      if (user) {
        // yerel fotoğrafı sunucuya yükle (Google fotoğrafı zaten bir adres)
        if (photo && !photo.startsWith('http')) avatarUri = (await uploadAvatar(user.id, photo)) ?? photo;
        await saveAccount({ id: user.id, name: n, birthday, uiLang, interests: picked, hasAvatar: !!avatarUri && !avatarUri.includes('googleusercontent') });
      }
      completeSignup({
        account: user
          ? { id: user.id, email: user.email, name: n, birthday, avatarUri, demo: false }
          : { id: `local-${Date.now()}`, email: '', name: n, birthday, avatarUri, demo: true },
        interests: picked,
        uiLang,
        collectionNames: [t('coll.ask'), t('coll.hayat'), t('coll.motivasyon')],
      });
      success();
      // önce değer, sonra ödeme: yeni kullanıcı ana sayfadaki "ilk hikâyen" kartıyla 1. bölümü dinler,
      // abonelik ekranı 2. bölüme geçmek istediğinde (kitaba özel) çıkar
      router.replace('/(tabs)');
    } catch {
      setError(t('signup.authError'));
    } finally {
      setBusy(false);
    }
  };

  return (
    <SafeAreaView style={{ flex: 1, backgroundColor: colors.bg }}>
      <ThresholdGlow />
      <KeyboardAvoidingView behavior={Platform.OS === 'ios' ? 'padding' : undefined} style={{ flex: 1 }}>
        <ScrollView contentContainerStyle={{ paddingBottom: 40 }} keyboardShouldPersistTaps="handled">
          <View style={{ width: '100%', maxWidth: 560, alignSelf: 'center', paddingHorizontal: 24, gap: 22 }}>
            <BackHeader title={t('signup.title')} onBack={() => (step === 'form' && backendEnabled ? setStep('auth') : router.back())} />

            {step === 'auth' ? (
              <View style={{ gap: 18, marginTop: 20 }}>
                <T v="muted" style={{ fontSize: 15, lineHeight: 22 }}>
                  {t('signup.sub')}
                </T>
                <Pressable
                  accessibilityRole="button"
                  accessibilityState={{ disabled: busy, busy }}
                  disabled={busy}
                  onPress={google}
                  style={({ pressed }) => ({ minHeight: 56, borderRadius: 28, backgroundColor: colors.white, flexDirection: 'row', alignItems: 'center', justifyContent: 'center', gap: 12, opacity: pressed || busy ? 0.8 : 1 })}
                >
                  {busy ? <ActivityIndicator color={colors.onLight} /> : <Icon name="logo-google" size={20} color={colors.onLight} />}
                  <Text style={{ fontFamily: fonts.bodySemi, fontSize: 15, color: colors.onLight }}>{busy ? t('signup.signingIn') : t('signup.google')}</Text>
                </Pressable>
                {!!authError && (
                  <T accessibilityLiveRegion="polite" style={{ color: colors.danger }}>
                    {authError}
                  </T>
                )}
                <View style={{ flexDirection: 'row', gap: 10, alignItems: 'center', backgroundColor: colors.surface, borderRadius: 16, padding: 14 }}>
                  <Icon name="shield-checkmark-outline" size={20} color={colors.success} />
                  <View style={{ flex: 1, gap: 8 }}>
                    <T v="muted" style={{ lineHeight: 18 }}>
                      {t('signup.terms')}
                    </T>
                    <LegalLinks style={{ justifyContent: 'flex-start' }} />
                  </View>
                </View>
              </View>
            ) : (
              <>
                {user ? (
                  <View style={{ flexDirection: 'row', alignItems: 'center', gap: 8 }}>
                    <Icon name="checkmark-circle" size={18} color={colors.success} />
                    <T v="muted">{t('signup.signedInAs', { email: user.email })}</T>
                  </View>
                ) : (
                  <View style={{ flexDirection: 'row', gap: 10, alignItems: 'center', backgroundColor: colors.surface, borderRadius: 14, padding: 12 }}>
                    <Icon name="information-circle-outline" size={18} color={colors.textSoft} />
                    <T v="muted" style={{ flex: 1 }}>
                      {t('signup.demo')}
                    </T>
                  </View>
                )}

                <AvatarPicker uri={photo} name={name} onPick={setPhoto} label={photo ? t('signup.changePhoto') : t('signup.photo')} />

                <View style={{ gap: 8 }}>
                  <T v="label">{t('signup.name')}</T>
                  <TextInput value={name} onChangeText={setName} maxLength={40} placeholder={t('signup.namePh')} placeholderTextColor={colors.textMuted} accessibilityLabel={t('signup.name')} autoComplete="name" style={input} />
                </View>

                <View style={{ gap: 8 }}>
                  <T v="label">{t('signup.birthday')}</T>
                  <View style={{ flexDirection: 'row', gap: 10 }}>
                    <TextInput value={d} onChangeText={(v) => setD(v.replace(/\D/g, ''))} maxLength={2} keyboardType="number-pad" placeholder={t('signup.day')} placeholderTextColor={colors.textMuted} accessibilityLabel={t('signup.day')} style={[input, { flex: 1, flexBasis: 0, minWidth: 0, textAlign: 'center' }]} />
                    <TextInput value={m} onChangeText={(v) => setM(v.replace(/\D/g, ''))} maxLength={2} keyboardType="number-pad" placeholder={t('signup.month')} placeholderTextColor={colors.textMuted} accessibilityLabel={t('signup.month')} style={[input, { flex: 1, flexBasis: 0, minWidth: 0, textAlign: 'center' }]} />
                    <TextInput value={y} onChangeText={(v) => setY(v.replace(/\D/g, ''))} maxLength={4} keyboardType="number-pad" placeholder={t('signup.year')} placeholderTextColor={colors.textMuted} accessibilityLabel={t('signup.year')} style={[input, { flex: 1.4, flexBasis: 0, minWidth: 0, textAlign: 'center' }]} />
                  </View>
                  <View style={{ flexDirection: 'row', gap: 8, alignItems: 'center' }}>
                    <Icon name="gift-outline" size={15} color={colors.accent} />
                    <T v="muted" style={{ flex: 1 }}>
                      {t('signup.birthdayHint')}
                    </T>
                  </View>
                </View>

                <View style={{ gap: 10 }}>
                  <T v="label">{t('signup.interests')}</T>
                  <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
                    {CATEGORY_IDS.filter((c) => c !== 'cocuk').map((c) => (
                      <Chip key={c} label={t(catKey(c))} active={picked.includes(c)} onPress={() => setPicked(picked.includes(c) ? picked.filter((x) => x !== c) : [...picked, c])} />
                    ))}
                  </View>
                </View>

                <View style={{ gap: 10 }}>
                  <T v="label">{t('signup.uiLang')}</T>
                  <View style={{ flexDirection: 'row', flexWrap: 'wrap', gap: 8 }}>
                    {UI_LANGS.map((l) => (
                      <Chip key={l.id} label={l.label} active={uiLang === l.id} onPress={() => setUiLang(l.id)} />
                    ))}
                  </View>
                </View>

                {!!error && (
                  <T accessibilityLiveRegion="polite" style={{ color: colors.danger, lineHeight: 20 }}>
                    {error}
                  </T>
                )}
                <Button title={busy ? t('signup.signingIn') : t('signup.finish')} onPress={finish} disabled={busy || picked.length === 0} />
              </>
            )}
          </View>
        </ScrollView>
      </KeyboardAvoidingView>
    </SafeAreaView>
  );
}
