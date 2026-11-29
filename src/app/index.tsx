// Başlangıç yönlendirmesi: hesap yok → karşılama, profil seçilmemiş → profiller, çocuk → çocuk modu
import { Redirect } from 'expo-router';
import React from 'react';
import { useActiveProfile, useApp } from '@/store';

export default function Index() {
  const account = useApp((s) => s.account);
  const active = useActiveProfile();
  if (!account) return <Redirect href="/welcome" />;
  if (!active) return <Redirect href="/profiles" />;
  if (active.kind === 'kid') return <Redirect href="/kids" />;
  return <Redirect href="/(tabs)" />;
}
