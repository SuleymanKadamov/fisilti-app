// Bulut senkronizasyonu: telefon değişse bile ilerleme, alıntılar ve profiller kaybolmaz.
// Sunucu bağlı değilse (demo modu) hiçbir şey yapmaz.
import { useEffect } from 'react';
import { type Plan, SYNC_KEYS, useApp } from '@/store';
import { supabase } from './supabase';

async function pull(userId: string) {
  if (!supabase) return;
  const [{ data: state }, { data: ent, error: entErr }, { data: acc }] = await Promise.all([
    supabase.from('user_state').select('data').eq('user_id', userId).maybeSingle(),
    supabase.from('entitlements').select('plan, is_active, in_trial, expires_at, will_renew').eq('user_id', userId).maybeSingle(),
    supabase.from('accounts').select('display_name, username, birthday, birthday_emails').eq('id', userId).maybeSingle(),
  ]);
  // başka telefonda düzenlenen profil bilgileri
  if (acc) {
    useApp.setState((s) =>
      s.account ? { account: { ...s.account, name: acc.display_name ?? s.account.name, username: acc.username ?? undefined, birthday: acc.birthday ?? s.account.birthday, birthdayEmails: acc.birthday_emails !== false } } : {},
    );
  }
  if (state?.data && typeof state.data === 'object') {
    const patch: Record<string, unknown> = {};
    for (const k of SYNC_KEYS) if (k in state.data) patch[k] = (state.data as Record<string, unknown>)[k];
    useApp.setState(patch);
  }
  // abonelik durumu SADECE sunucudan gelir (uygulama kendine abonelik veremez)
  if (ent) {
    const exp = ent.expires_at ? new Date(ent.expires_at).getTime() : null;
    const active = ent.is_active && (!exp || exp > Date.now());
    useApp.setState({
      subscription: active
        ? { plan: ent.plan as Plan, startedAt: null, trialEndsAt: ent.in_trial ? exp : null, periodEndsAt: exp, willRenew: ent.will_renew !== false }
        : { plan: null, startedAt: null, trialEndsAt: null, periodEndsAt: null, willRenew: false },
    });
  } else if (!entErr && !__DEV__) {
    // sunucuda abonelik kaydı yok: telefonda kalmış eski/sahte abonelik bilgisi silinir
    useApp.setState({ subscription: { plan: null, startedAt: null, trialEndsAt: null, periodEndsAt: null, willRenew: false } });
  }
}

async function push(userId: string) {
  if (!supabase) return;
  const s = useApp.getState() as unknown as Record<string, unknown>;
  const data: Record<string, unknown> = {};
  for (const k of SYNC_KEYS) data[k] = s[k];
  await supabase.from('user_state').upsert({ user_id: userId, data, updated_at: new Date().toISOString() });
}

/** Kök bileşende bir kez çağrılır */
export function useCloudSync() {
  const account = useApp((s) => s.account);
  const userId = account && !account.demo ? account.id : null;

  useEffect(() => {
    if (!userId || !supabase) return;
    let timer: ReturnType<typeof setTimeout> | null = null;
    let ready = false;
    pull(userId)
      .catch(() => {})
      .finally(() => {
        ready = true;
      });
    // değişiklikleri 5 sn biriktirip tek seferde gönder (pil ve internet dostu)
    const unsub = useApp.subscribe((s, prev) => {
      if (!ready) return;
      if (!SYNC_KEYS.some((k) => s[k] !== prev[k])) return;
      if (timer) clearTimeout(timer);
      timer = setTimeout(() => push(userId).catch(() => {}), 5000);
    });
    return () => {
      unsub();
      if (timer) clearTimeout(timer);
    };
  }, [userId]);
}
