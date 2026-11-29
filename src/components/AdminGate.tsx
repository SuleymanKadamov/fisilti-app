// Admin sayfalarının kapısı: admin değilse içeriği göstermez.
// (Asıl koruma sunucuda; bu sadece arayüz.)
import { router, useFocusEffect } from 'expo-router';
import React, { useCallback, useState } from 'react';
import { ActivityIndicator, View } from 'react-native';
import { isAdmin } from '@/lib/admin';
import { backendEnabled } from '@/lib/supabase';
import { colors } from '@/theme';
import { Button, Icon, Screen, T } from './ui';

export function AdminGate({ children }: { children: React.ReactNode }) {
  const [state, setState] = useState<'loading' | 'yes' | 'no'>('loading');
  useFocusEffect(
    useCallback(() => {
      let alive = true;
      isAdmin().then((ok) => alive && setState(ok ? 'yes' : 'no'));
      return () => {
        alive = false;
      };
    }, []),
  );
  if (state === 'loading')
    return (
      <Screen scroll={false}>
        <ActivityIndicator color={colors.accent} style={{ marginTop: 80 }} />
      </Screen>
    );
  if (state === 'no')
    return (
      <Screen>
        <View style={{ alignItems: 'center', gap: 12, marginTop: 80 }}>
          <Icon name="lock-closed" size={36} color={colors.textMuted} />
          <T v="heading">Bu sayfaya erişimin yok</T>
          <T v="muted" style={{ textAlign: 'center' }}>
            {backendEnabled ? 'Yönetim paneli sadece admin hesabına açık.' : 'Sunucu bağlı değil (.env dosyası yok).'}
          </T>
          <Button title="Geri dön" kind="secondary" onPress={() => (router.canGoBack() ? router.back() : router.replace('/'))} />
        </View>
      </Screen>
    );
  return <>{children}</>;
}

