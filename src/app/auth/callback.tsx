// Google girişinden dönülen sayfa.
// Web: Supabase adresteki ?code= ile oturumu açar; hesap zaten varsa ana sayfaya, yoksa kayıt formuna gidilir.
// Android: dönüş adresini (kitapapp://auth/callback?code=…) uygulama yakalarsa kodu burada oturuma çeviririz.
import { router, useLocalSearchParams } from 'expo-router';
import * as WebBrowser from 'expo-web-browser';
import React, { useEffect } from 'react';
import { ActivityIndicator, Platform, View } from 'react-native';
import { restoreAccount, sessionUser } from '@/lib/auth';
import { supabase } from '@/lib/supabase';
import { useApp } from '@/store';
import { colors } from '@/theme';

WebBrowser.maybeCompleteAuthSession();

export default function AuthCallback() {
  const { code } = useLocalSearchParams<{ code?: string }>();
  useEffect(() => {
    let done = false;
    const go = (signedIn: boolean) => {
      if (done) return;
      done = true;
      if (!signedIn) return router.replace('/signup');
      if (useApp.getState().account) return router.replace('/');
      // Android: kayıt ekranı arkada açık duruyor; ona dön, oturumu orada yakalayıp forma geçer
      if (Platform.OS !== 'web' && router.canGoBack()) return router.back();
      // daha önce kayıt olduysa hesabı geri yükle, olmadıysa kayıt formuna git
      sessionUser()
        .then((u) => (u ? restoreAccount(u) : false))
        .catch(() => false)
        .then((ok) => router.replace(ok ? '/' : '/signup?resume=1'));
    };
    if (!supabase) return go(false);
    const { data: sub } = supabase.auth.onAuthStateChange((_e, session) => {
      if (session) go(true);
    });
    supabase.auth.getSession().then(async ({ data }) => {
      if (data.session) return go(true);
      if (Platform.OS !== 'web' && typeof code === 'string' && code) {
        const { data: ex } = await supabase!.auth.exchangeCodeForSession(code).catch(() => ({ data: { session: null } }));
        if (ex.session) go(true);
      }
    });
    const timer = setTimeout(() => go(false), 10000);
    return () => {
      sub.subscription.unsubscribe();
      clearTimeout(timer);
    };
  }, [code]);
  return (
    <View style={{ flex: 1, backgroundColor: colors.bg, alignItems: 'center', justifyContent: 'center' }}>
      <ActivityIndicator color={colors.accent} />
    </View>
  );
}
