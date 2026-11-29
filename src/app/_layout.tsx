import { Baloo2_600SemiBold, Baloo2_700Bold, Baloo2_800ExtraBold } from '@expo-google-fonts/baloo-2';
import { Fraunces_500Medium, Fraunces_600SemiBold } from '@expo-google-fonts/fraunces';
import { Inter_400Regular, Inter_500Medium, Inter_600SemiBold } from '@expo-google-fonts/inter';
import { Literata_400Regular } from '@expo-google-fonts/literata';
import { useFonts } from 'expo-font';
import { router, Stack, usePathname } from 'expo-router';
import * as SplashScreen from 'expo-splash-screen';
import { StatusBar } from 'expo-status-bar';
import React, { useEffect, useState } from 'react';
import { AppState, View } from 'react-native';
import { SafeAreaProvider } from 'react-native-safe-area-context';
import { MascotHost } from '@/components/MascotHost';
import { IntroSplash } from '@/components/IntroSplash';
import { useAudioEngine } from '@/lib/audio';
import { restoreFromSession } from '@/lib/auth';
import { loadCatalog } from '@/lib/catalog';
import { loadCommunity, watchCommunity } from '@/lib/community';
import { useReduceMotion } from '@/lib/motion';
import { rescheduleReminders } from '@/lib/reminders';
import { identify } from '@/lib/purchases';
import { useCloudSync } from '@/lib/sync';
import { useApp } from '@/store';
import { colors } from '@/theme';

SplashScreen.preventAutoHideAsync().catch(() => {});

/** Oynatma motoru: çalarken her 250 ms'de ilerlemeyi günceller */
function PlaybackEngine() {
  useAudioEngine(); // gerçek ses dosyası (varsa)
  const playing = useApp((s) => s.player.playing);
  useEffect(() => {
    if (!playing) return;
    let last = Date.now();
    const id = setInterval(() => {
      const now = Date.now();
      useApp.getState().tick((now - last) / 1000);
      last = now;
    }, 250);
    return () => clearInterval(id);
  }, [playing]);
  return null;
}

/**
 * Çocuk koruması: çocuk profili açıkken çocuk modunun dışına çıkılamaz.
 * (Android geri tuşu, bir bağlantıya tıklama vb. ile yetişkin ekranlarına geçmeyi engeller.)
 * Çocuk modundan çıkmak sadece ebeveyn PIN'i ile olur (kids ekranındaki kilit).
 */
function KidsGuard() {
  const path = usePathname();
  const isKid = useApp((s) => s.profiles.find((p) => p.id === s.activeProfileId)?.kind === 'kid');
  useEffect(() => {
    if (isKid && !path.startsWith('/kids')) router.replace('/kids');
  }, [isKid, path]);
  return null;
}

/** Hatırlatmalar: uygulama açılınca ve arka plana geçince güncel bilgilerle yeniden planlanır */
function Reminders() {
  useEffect(() => {
    rescheduleReminders();
    const sub = AppState.addEventListener('change', (st) => {
      if (st !== 'active') rescheduleReminders();
    });
    return () => sub.remove();
  }, []);
  return null;
}

/** Sunucu bağlıysa verileri buluta yedekler */
function CloudSync() {
  useCloudSync();
  // satın almalar giriş yapan hesaba yazılsın (mağaza bağlıysa)
  const userId = useApp((s) => (s.account && !s.account.demo ? s.account.id : null));
  useEffect(() => {
    identify(userId);
  }, [userId]);
  return null;
}

export default function RootLayout() {
  const [loaded] = useFonts({
    Fraunces_500Medium,
    Fraunces_600SemiBold,
    Inter_400Regular,
    Inter_500Medium,
    Inter_600SemiBold,
    Literata_400Regular,
    Baloo2_600SemiBold,
    Baloo2_700Bold,
    Baloo2_800ExtraBold,
  });
  const hydrated = useApp((s) => s.hydrated);
  const [catalog, setCatalogReady] = useState(false);
  useEffect(() => {
    loadCatalog().finally(() => setCatalogReady(true));
    // çok okunanlar ve puanlar: ekranı bekletmez, gelince raflar güncellenir
    watchCommunity();
    loadCommunity().catch(() => {});
  }, []);
  // hesap bilgisi kaybolmuş ama oturum açıksa: tekrar kayıt istemeden geri yükle (en fazla 6 sn beklenir)
  const [restored, setRestored] = useState(false);
  useEffect(() => {
    if (!hydrated) return;
    Promise.race([restoreFromSession(), new Promise((r) => setTimeout(r, 6000))])
      .catch(() => {})
      .finally(() => setRestored(true));
  }, [hydrated]);
  const ready = loaded && hydrated && catalog && restored;
  const [intro, setIntro] = useState(true); // açılış animasyonu her açılışta bir kez
  // "Hareketi azalt" açıksa ekranlar kaymaz, yumuşakça geçiş yapar
  const reduce = useReduceMotion();
  const slide = reduce ? 'fade' : 'slide_from_right';
  const rise = reduce ? 'fade' : 'slide_from_bottom';

  useEffect(() => {
    if (ready) SplashScreen.hideAsync().catch(() => {});
  }, [ready]);

  if (!ready) return <View style={{ flex: 1, backgroundColor: colors.bg }} />;

  return (
    <SafeAreaProvider>
      <StatusBar style="light" />
      <PlaybackEngine />
      <CloudSync />
      <KidsGuard />
      <Reminders />
      <Stack screenOptions={{ headerShown: false, freezeOnBlur: true, contentStyle: { backgroundColor: colors.bg }, animation: reduce ? 'fade' : 'fade_from_bottom' }}>
        <Stack.Screen name="index" options={{ animation: 'none' }} />
        <Stack.Screen name="welcome" options={{ animation: 'fade' }} />
        <Stack.Screen name="signup" options={{ animation: slide }} />
        <Stack.Screen name="profiles" options={{ animation: 'fade' }} />
        <Stack.Screen name="(tabs)" options={{ animation: 'fade' }} />
        <Stack.Screen name="player" options={{ presentation: 'modal', animation: rise }} />
        <Stack.Screen name="paywall" options={{ presentation: 'modal', animation: rise }} />
        <Stack.Screen name="stories/[id]" options={{ presentation: 'fullScreenModal', animation: 'fade', contentStyle: { backgroundColor: '#000' } }} />
        <Stack.Screen name="kids/index" options={{ animation: 'fade' }} />
        <Stack.Screen name="subscription" options={{ animation: slide }} />
        <Stack.Screen name="edit-profile" options={{ animation: slide }} />
        <Stack.Screen name="stats" options={{ animation: slide }} />
        <Stack.Screen name="legal/[doc]" options={{ animation: slide }} />
      </Stack>
      {/* Bilge'nin tepkileri (hedef, kitap bitirme, rozet) */}
      <MascotHost />
      {intro && <IntroSplash onDone={() => setIntro(false)} />}
    </SafeAreaProvider>
  );
}
