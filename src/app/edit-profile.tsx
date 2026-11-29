// Profili düzenle: fotoğraf, ad, kullanıcı adı (takma ad), doğum günü. E-posta Google'dan gelir.
import { router } from 'expo-router';
import React, { useEffect, useRef, useState } from 'react';
import { ActivityIndicator, Pressable, Text, TextInput, View } from 'react-native';
import { Avatar, pickPhoto } from '@/components/Avatar';
import { BackHeader, Button, Icon, Screen, T, Tap } from '@/components/ui';
import { useT } from '@/i18n';
import { removeAvatar, updateAccountRemote, uploadAvatar, USERNAME_RE, usernameAvailable } from '@/lib/auth';
import { success } from '@/lib/haptics';
import { ageFrom, OWNER_PROFILE, useApp } from '@/store';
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

const cleanName = (s: string) => s.replace(/[\u0000-\u001F\u007F<>]/g, '').replace(/\s+/g, ' ').trim().slice(0, 40);

function parseBirthday(d: string, m: string, y: string): string | null {
  const day = Number(d);
  const mon = Number(m);
  const yr = Number(y);
  if (!Number.isInteger(day) || !Number.isInteger(mon) || !Number.isInteger(yr) || yr < 1900) return null;
  const dt = new Date(Date.UTC(yr, mon - 1, day));
  if (dt.getUTCFullYear() !== yr || dt.getUTCMonth() !== mon - 1 || dt.getUTCDate() !== day) return null;
  if (dt.getTime() > Date.now()) return null;
  return `${yr}-${String(mon).padStart(2, '0')}-${String(day).padStart(2, '0')}`;
}

type UState = 'idle' | 'invalid' | 'checking' | 'free' | 'taken';

function Label({ children }: { children: string }) {
  return (
    <T v="label" style={{ marginBottom: 8 }}>
      {children}
    </T>
  );
}

export default function EditProfile() {
  const t = useT();
  const account = useApp((s) => s.account);
  const owner = useApp((s) => s.profiles.find((p) => p.id === OWNER_PROFILE));
  const updateAccount = useApp((s) => s.updateAccount);

  const [by, bm, bd] = (account?.birthday ?? '').split('-');
  const [name, setName] = useState(account?.name ?? '');
  const [username, setUsername] = useState(account?.username ?? '');
  const [d, setD] = useState(bd ?? '');
  const [m, setM] = useState(bm ?? '');
  const [y, setY] = useState(by ?? '');
  const [photo, setPhoto] = useState<string | undefined>(account?.avatarUri);
  const [remote, setRemote] = useState<{ name: string; state: UState } | null>(null); // sunucunun cevabı
  const [error, setError] = useState('');
  const [busy, setBusy] = useState(false);
  const [saved, setSaved] = useState(false);
  const reqId = useRef(0);

  const back = () => (router.canGoBack() ? router.back() : router.replace('/(tabs)/profile'));

  // kullanıcı adı yazıldıkça (0.5 sn bekleyip) boşta mı diye bak
  const uname = username.trim().toLowerCase();
  const localState: UState | null = !uname || uname === (account?.username ?? '') ? 'idle' : !USERNAME_RE.test(uname) ? 'invalid' : null;
  useEffect(() => {
    if (localState) return;
    const id = ++reqId.current;
    const h = setTimeout(async () => {
      const ok = await usernameAvailable(uname).catch(() => null);
      if (id !== reqId.current) return;
      setRemote({ name: uname, state: ok === null ? 'idle' : ok ? 'free' : 'taken' });
    }, 500);
    return () => clearTimeout(h);
  }, [uname, localState]);
  const uState: UState = localState ?? (remote?.name === uname ? remote.state : 'checking');

  if (!account) return null;

  const change = <V,>(set: (v: V) => void) => (v: V) => {
    setSaved(false);
    setError('');
    set(v);
  };

  const save = async () => {
    const n = cleanName(name);
    const birthday = parseBirthday(d, m, y);
    if (!n) return setError(t('signup.namePh'));
    if (uname && !USERNAME_RE.test(uname)) return setError(t('edit.usernameInvalid'));
    if (uState === 'taken') return setError(t('edit.usernameTaken'));
    if (!birthday) return setError(t('signup.invalidDate'));
    if (ageFrom(birthday) < 13) return setError(t('signup.tooYoung'));
    setError('');
    setBusy(true);
    try {
      let avatarUri = photo;
      if (!account.demo) {
        if (photo && photo !== account.avatarUri && !photo.startsWith('http')) avatarUri = (await uploadAvatar(account.id, photo)) ?? photo;
        if (!photo && account.avatarUri) await removeAvatar(account.id);
        await updateAccountRemote(account.id, {
          name: n,
          username: uname || null,
          birthday,
          hasAvatar: !!avatarUri && !avatarUri.includes('googleusercontent'),
        });
      }
      updateAccount({ name: n, username: uname || undefined, birthday, avatarUri });
      setName(n);
      setUsername(uname);
      setPhoto(avatarUri);
      setSaved(true);
      success();
    } catch (e) {
      const code = (e as { code?: string })?.code;
      setError(code === '23505' ? t('edit.usernameTaken') : t('edit.saveError'));
    } finally {
      setBusy(false);
    }
  };

  const uMsg: Record<UState, { text: string; color: string } | null> = {
    idle: null,
    invalid: { text: t('edit.usernameInvalid'), color: colors.danger },
    checking: { text: t('edit.checking'), color: colors.textMuted },
    free: { text: t('edit.usernameFree'), color: colors.success },
    taken: { text: t('edit.usernameTaken'), color: colors.danger },
  };
  const um = uMsg[uState];

  return (
    <Screen>
      <BackHeader title={t('edit.title')} onBack={back} />

        {/* Fotoğraf */}
        <View style={{ alignItems: 'center', marginTop: 24, gap: 10 }}>
          <Pressable
            accessibilityRole="button"
            accessibilityLabel={t('profile.editPhoto')}
            onPress={async () => {
              const uri = await pickPhoto();
              if (uri) change(setPhoto)(uri);
            }}
          >
            <Avatar uri={photo} name={name || '?'} size={104} radius={52} color={owner?.color} />
            <View style={{ position: 'absolute', right: 0, bottom: 0, width: 32, height: 32, borderRadius: 16, backgroundColor: colors.accent, alignItems: 'center', justifyContent: 'center', borderWidth: 2, borderColor: colors.bg }}>
              <Icon name="camera" size={16} color={colors.accentText} />
            </View>
          </Pressable>
          {!!photo && (
            <Tap onPress={() => change(setPhoto)(undefined)} style={{ minHeight: 44, justifyContent: 'center' }}>
              <Text style={{ fontFamily: fonts.bodyMedium, fontSize: 13, color: colors.danger }}>{t('edit.removePhoto')}</Text>
            </Tap>
          )}
        </View>

        <View style={{ marginTop: 22, gap: 20 }}>
          <View>
            <Label>{t('edit.name')}</Label>
            <TextInput value={name} onChangeText={change(setName)} maxLength={40} placeholder={t('signup.namePh')} placeholderTextColor={colors.textMuted} accessibilityLabel={t('edit.name')} autoComplete="name" style={input} />
          </View>

          <View>
            <Label>{t('edit.username')}</Label>
            <View style={{ flexDirection: 'row', alignItems: 'center' }}>
              <Text style={{ position: 'absolute', left: 16, zIndex: 1, fontFamily: fonts.bodySemi, fontSize: 15, color: colors.textMuted }}>@</Text>
              <TextInput
                value={username}
                onChangeText={(v) => change(setUsername)(v.toLowerCase().replace(/[^a-z0-9_.]/g, '').slice(0, 20))}
                maxLength={20}
                autoCapitalize="none"
                autoCorrect={false}
                placeholder={t('edit.usernamePh')}
                placeholderTextColor={colors.textMuted}
                accessibilityLabel={t('edit.username')}
                style={[input, { flex: 1, paddingLeft: 34 }]}
              />
              {uState === 'checking' && <ActivityIndicator color={colors.textMuted} style={{ position: 'absolute', right: 16 }} />}
              {uState === 'free' && <Icon name="checkmark-circle" size={20} color={colors.success} style={{ position: 'absolute', right: 16 }} />}
            </View>
            <T v="small" accessibilityLiveRegion="polite" style={{ marginTop: 6, lineHeight: 17, color: um?.color }}>
              {um?.text ?? t('edit.usernameHint')}
            </T>
          </View>

          <View>
            <Label>{t('edit.birthday')}</Label>
            <View style={{ flexDirection: 'row', gap: 10 }}>
              <TextInput value={d} onChangeText={(v) => change(setD)(v.replace(/\D/g, ''))} maxLength={2} keyboardType="number-pad" placeholder={t('signup.day')} placeholderTextColor={colors.textMuted} accessibilityLabel={t('signup.day')} style={[input, { flex: 1, flexBasis: 0, minWidth: 0, textAlign: 'center' }]} />
              <TextInput value={m} onChangeText={(v) => change(setM)(v.replace(/\D/g, ''))} maxLength={2} keyboardType="number-pad" placeholder={t('signup.month')} placeholderTextColor={colors.textMuted} accessibilityLabel={t('signup.month')} style={[input, { flex: 1, flexBasis: 0, minWidth: 0, textAlign: 'center' }]} />
              <TextInput value={y} onChangeText={(v) => change(setY)(v.replace(/\D/g, ''))} maxLength={4} keyboardType="number-pad" placeholder={t('signup.year')} placeholderTextColor={colors.textMuted} accessibilityLabel={t('signup.year')} style={[input, { flex: 1.4, flexBasis: 0, minWidth: 0, textAlign: 'center' }]} />
            </View>
          </View>

          {!account.demo && (
            <View>
              <Label>{t('edit.email')}</Label>
              <View style={[input, { justifyContent: 'center', opacity: 0.7 }]}>
                <Text style={{ fontFamily: fonts.body, fontSize: 15, color: colors.text }} numberOfLines={1}>
                  {account.email}
                </Text>
              </View>
              <T v="small" style={{ marginTop: 6 }}>
                {t('edit.emailHint')}
              </T>
            </View>
          )}
        </View>

        {!!error && (
          <T style={{ marginTop: 16, color: colors.danger }} accessibilityLiveRegion="polite">
            {error}
          </T>
        )}
        {saved && !error && (
          <View accessibilityLiveRegion="polite" style={{ flexDirection: 'row', gap: 8, alignItems: 'center', marginTop: 16 }}>
            <Icon name="checkmark-circle" size={18} color={colors.success} />
            <T>{t('edit.saved')}</T>
          </View>
        )}

        <Button title={t('common.save')} onPress={save} disabled={busy || uState === 'checking'} style={{ marginTop: 22, marginBottom: 30 }} />
    </Screen>
  );
}
