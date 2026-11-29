// Google (Gmail) ile giriş + hesap kaydı + profil fotoğrafı yükleme
import { makeRedirectUri } from 'expo-auth-session';
import * as WebBrowser from 'expo-web-browser';
import { Platform } from 'react-native';
import { backendEnabled, supabase } from './supabase';

WebBrowser.maybeCompleteAuthSession();

export type AuthUser = { id: string; email: string; name: string; avatarUrl?: string };

/** Google hesabı seçme penceresini açar. Demo modunda null döner. */
export async function signInWithGoogle(): Promise<AuthUser | null> {
  if (!backendEnabled || !supabase) return null;
  if (Platform.OS === 'web') {
    // Web'de açılır pencere (popup) iPhone Safari'de engelleniyor: sayfanın kendisi Google'a gider,
    // giriş bitince /auth/callback sayfasına döner (oturum orada açılır, kayıt ekranı kaldığı yerden devam eder).
    const { error } = await supabase.auth.signInWithOAuth({
      provider: 'google',
      options: { redirectTo: `${window.location.origin}/auth/callback`, queryParams: { prompt: 'select_account' } },
    });
    if (error) throw error;
    return null;
  }
  const redirectTo = makeRedirectUri({ scheme: 'kitapapp', path: 'auth/callback' });
  const { data, error } = await supabase.auth.signInWithOAuth({
    provider: 'google',
    options: { redirectTo, skipBrowserRedirect: true, queryParams: { prompt: 'select_account' } },
  });
  if (error || !data.url) throw error ?? new Error('no url');

  const result = await WebBrowser.openAuthSessionAsync(data.url, redirectTo);
  // Android'de dönüş adresini (kitapapp://auth/callback) bazen tarayıcı penceresi değil uygulamanın kendisi
  // yakalar: o zaman sonuç "dismiss" gelir ama oturumu /auth/callback ekranı açar. Bu yüzden önce oturuma bak.
  if (result.type !== 'success') return waitForSession(4000);

  const code = new URL(result.url).searchParams.get('code');
  if (!code) return waitForSession(4000);
  const { data: session, error: exErr } = await supabase.auth.exchangeCodeForSession(code);
  if (exErr || !session.user) {
    const already = await sessionUser(); // kod callback ekranında zaten kullanılmış olabilir
    if (already) return already;
    throw exErr ?? new Error('no user');
  }
  return toAuthUser(session.user);
}

/** Oturum açılmasını kısa bir süre bekler (dönüşü callback ekranı yakaladıysa). Açılmazsa null: kullanıcı vazgeçti. */
async function waitForSession(ms: number): Promise<AuthUser | null> {
  const until = Date.now() + ms;
  while (Date.now() < until) {
    const u = await sessionUser();
    if (u) return u;
    await new Promise((r) => setTimeout(r, 400));
  }
  return null;
}

const toAuthUser = (u: { id: string; email?: string; user_metadata?: Record<string, unknown> }): AuthUser => ({
  id: u.id,
  email: u.email ?? '',
  name: (u.user_metadata?.full_name as string) ?? (u.user_metadata?.name as string) ?? '',
  avatarUrl: (u.user_metadata?.avatar_url as string) ?? undefined,
});

/** Açık oturumun kullanıcısı (web'de Google'dan dönünce kayda devam etmek için) */
export async function sessionUser(): Promise<AuthUser | null> {
  if (!supabase) return null;
  const { data } = await supabase.auth.getSession();
  return data.session?.user ? toAuthUser(data.session.user) : null;
}

export async function currentUser(): Promise<AuthUser | null> {
  if (!supabase) return null;
  const { data } = await supabase.auth.getUser();
  const u = data.user;
  return u ? { id: u.id, email: u.email ?? '', name: (u.user_metadata?.full_name as string) ?? '' } : null;
}

/** Profil fotoğrafını kullanıcının kendi klasörüne yükler, herkese açık adresini döner */
export async function uploadAvatar(userId: string, localUri: string): Promise<string | null> {
  if (!supabase) return null;
  const res = await fetch(localUri);
  const buf = await res.arrayBuffer();
  if (buf.byteLength > 2 * 1024 * 1024) throw new Error('too large'); // sunucu da 2 MB üstünü reddeder
  const path = `${userId}/avatar.jpg`;
  const { error } = await supabase.storage.from('avatars').upload(path, buf, { contentType: 'image/jpeg', upsert: true });
  if (error) throw error;
  const { data } = supabase.storage.from('avatars').getPublicUrl(path);
  return `${data.publicUrl}?v=${Date.now()}`;
}

/** Hesap bilgilerini kaydeder (doğum günü e-postası buradan okunur) */
export async function saveAccount(a: { id: string; name: string; birthday: string; uiLang: string; interests: string[]; hasAvatar: boolean }) {
  if (!supabase) return;
  const { error } = await supabase.from('accounts').upsert({
    id: a.id,
    email: '', // sunucu tetikleyicisi gerçek Google e-postasını yazar
    display_name: a.name.slice(0, 40),
    birthday: a.birthday,
    ui_lang: a.uiLang,
    interests: a.interests.slice(0, 20),
    avatar_path: a.hasAvatar ? `${a.id}/avatar.jpg` : null,
  });
  if (error) throw error;
}

/** Daha önce kayıt olmuş kullanıcı başka telefonda / tarayıcıda giriş yapınca hesabını geri yükler.
 *  Kayıt yoksa false döner (kayıt formu gösterilir). Profiller, ilerleme vb. sonra bulut senkronuyla gelir. */
export async function restoreAccount(u: AuthUser): Promise<boolean> {
  if (!supabase) return false;
  const { data, error } = await supabase.from('accounts').select('display_name, username, birthday, ui_lang, interests, avatar_path').eq('id', u.id).maybeSingle();
  if (error || !data?.birthday) return false;
  const avatarUri = data.avatar_path ? `${supabase.storage.from('avatars').getPublicUrl(data.avatar_path).data.publicUrl}?v=${Date.now()}` : u.avatarUrl;
  const { useApp } = await import('@/store');
  const lang = ['tr', 'en', 'uz'].includes(data.ui_lang) ? data.ui_lang : useApp.getState().uiLang;
  useApp.getState().completeSignup({
    account: { id: u.id, email: u.email, name: data.display_name || u.name, birthday: data.birthday, avatarUri, username: data.username ?? undefined, demo: false },
    interests: Array.isArray(data.interests) ? data.interests : [],
    uiLang: lang,
    collectionNames: ['Aşk', 'Hayat', 'Motivasyon'],
  });
  return true;
}

/** Açılışta: telefonda hesap bilgisi yok ama Google oturumu hâlâ açıksa hesabı sessizce geri yükler.
 *  (Uygulama verisi silinmiş / tarayıcı depoyu temizlemiş olabilir; kullanıcıdan tekrar kayıt istenmez.)
 *  Yeni bir yetki vermez: sadece zaten geçerli olan oturumu kullanır. */
export async function restoreFromSession(): Promise<void> {
  if (!supabase) return;
  const { useApp } = await import('@/store');
  if (useApp.getState().account) return;
  const u = await sessionUser();
  if (u) await restoreAccount(u);
}

/** Kullanıcı adı kuralı: harfle başlar, 3–20 karakter, a-z 0-9 _ . (sunucu da aynısını kontrol eder) */
export const USERNAME_RE = /^[a-z][a-z0-9_.]{2,19}$/;

/** Kullanıcı adı boşta mı? Demo modunda her zaman true */
export async function usernameAvailable(name: string): Promise<boolean> {
  if (!supabase) return true;
  const { data, error } = await supabase.rpc('username_available', { p_name: name });
  if (error) throw error;
  return data === true;
}

/** Profil düzenleme: ad, kullanıcı adı, doğum günü, fotoğraf */
export async function updateAccountRemote(id: string, p: { name: string; username: string | null; birthday: string; hasAvatar: boolean }) {
  if (!supabase) return;
  const { error } = await supabase
    .from('accounts')
    .update({ display_name: p.name.slice(0, 40), username: p.username, birthday: p.birthday, avatar_path: p.hasAvatar ? `${id}/avatar.jpg` : null })
    .eq('id', id);
  if (error) throw error;
}

/** Doğum günü e-postasını aç / kapat */
export async function setBirthdayEmails(id: string, on: boolean) {
  if (!supabase) return;
  const { error } = await supabase.from('accounts').update({ birthday_emails: on }).eq('id', id);
  if (error) throw error;
}

/** Profil fotoğrafını sunucudan siler */
export async function removeAvatar(userId: string) {
  if (!supabase) return;
  await supabase.storage.from('avatars').remove([`${userId}/avatar.jpg`]);
}

export async function signOut() {
  if (supabase) await supabase.auth.signOut();
}

/** Hesabı ve tüm veriyi sunucudan kalıcı olarak siler */
export async function deleteAccount() {
  if (!supabase) return;
  const { error } = await supabase.functions.invoke('delete-account', { method: 'POST' });
  if (error) throw error;
  await supabase.auth.signOut();
}
