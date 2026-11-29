// RevenueCat → abonelik durumu. App Store / Google Play satın alımları burada doğrulanmış olarak gelir.
// Uygulama aboneliği KENDİSİ yazamaz; sadece bu fonksiyon (service_role) yazar.
import { createClient } from 'npm:@supabase/supabase-js@2';
import { hasBearer, json } from '../_shared/security.ts';

const UUID = /^[0-9a-f]{8}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{4}-[0-9a-f]{12}$/i;
const ACTIVE = new Set(['INITIAL_PURCHASE', 'RENEWAL', 'PRODUCT_CHANGE', 'UNCANCELLATION', 'NON_RENEWING_PURCHASE', 'SUBSCRIPTION_EXTENDED']);
const INACTIVE = new Set(['EXPIRATION']);
// BILLING_ISSUE: kart çekilemedi. Mağazanın tanıdığı ek süre (grace period) bitene kadar erişim sürer,
// süre dolarsa ayrıca EXPIRATION gelir.

// Mağazadaki ürün kimliklerin → plan. Ürün kimliğinde "family", "year/annual" veya "month" geçmeli.
function planFor(productId: string): 'monthly' | 'yearly' | 'family' | null {
  const p = productId.toLowerCase();
  if (p.includes('family')) return 'family';
  if (p.includes('year') || p.includes('annual')) return 'yearly';
  if (p.includes('month')) return 'monthly';
  return null;
}

type Admin = ReturnType<typeof createClient>;

/** Hesap değiştirme (TRANSFER): satın alma bir hesaptan diğerine geçti.
 *  Eski hesabın erişimi kapanır; yeni hesabın durumu RevenueCat'ten sorulur (REVENUECAT_API_KEY varsa). */
async function transfer(admin: Admin, ev: Record<string, unknown>) {
  const ids = (k: string) => (Array.isArray(ev[k]) ? (ev[k] as unknown[]).map(String).filter((x) => UUID.test(x)) : []);
  const now = new Date().toISOString();
  for (const uid of ids('transferred_from')) {
    await admin.from('entitlements').upsert({ user_id: uid, is_active: false, will_renew: false, in_trial: false, updated_at: now, last_event_ms: Date.now() });
  }
  const key = Deno.env.get('REVENUECAT_API_KEY'); // RevenueCat → API keys → Secret key (sadece sunucuda)
  if (!key) return;
  for (const uid of ids('transferred_to')) {
    const res = await fetch(`https://api.revenuecat.com/v1/subscribers/${encodeURIComponent(uid)}`, { headers: { Authorization: `Bearer ${key}` } });
    if (!res.ok) continue;
    const body = await res.json().catch(() => null);
    const ent = body?.subscriber?.entitlements?.premium;
    const exp = ent?.expires_date ? Date.parse(ent.expires_date) : NaN;
    const sub = ent?.product_identifier ? body?.subscriber?.subscriptions?.[ent.product_identifier] : null;
    const active = !!ent && (Number.isNaN(exp) ? true : exp > Date.now());
    await admin.from('entitlements').upsert({
      user_id: uid,
      plan: active ? (planFor(String(ent?.product_identifier ?? '')) ?? 'monthly') : null,
      is_active: active,
      in_trial: sub?.period_type === 'trial',
      will_renew: active && !sub?.unsubscribe_detected_at,
      expires_at: Number.isNaN(exp) ? null : new Date(exp).toISOString(),
      updated_at: now,
      last_event_ms: Date.now(),
    });
  }
}

Deno.serve(async (req) => {
  if (req.method !== 'POST') return json({ error: 'method' }, 405);
  if (!hasBearer(req, Deno.env.get('REVENUECAT_WEBHOOK_SECRET'))) return json({ error: 'unauthorized' }, 401);

  let payload: { event?: Record<string, unknown> };
  try {
    payload = await req.json();
  } catch {
    return json({ error: 'bad json' }, 400);
  }
  const ev = payload.event ?? {};
  const type = String(ev.type ?? '');
  const userId = String(ev.app_user_id ?? '');
  if (type !== 'TRANSFER' && !UUID.test(userId)) return json({ ignored: 'anonymous user' }); // giriş yapmamış kullanıcı

  const admin = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, {
    auth: { persistSession: false },
  });

  if (type === 'TRANSFER') {
    await transfer(admin, ev).catch(() => {});
    return json({ ok: true });
  }

  if (ACTIVE.has(type) || INACTIVE.has(type) || type === 'CANCELLATION' || type === 'BILLING_ISSUE') {
    // olaylar sırasız gelebilir: elimizdekinden eski bir olayı uygulama
    const eventMs = typeof ev.event_timestamp_ms === 'number' ? ev.event_timestamp_ms : Date.now();
    const { data: current } = await admin.from('entitlements').select('last_event_ms, plan').eq('user_id', userId).maybeSingle();
    if (current && Number(current.last_event_ms) > eventMs) return json({ ignored: 'stale event' });
    const expMs = typeof ev.expiration_at_ms === 'number' ? ev.expiration_at_ms : null;
    // ek süre (grace period) varsa erişim o zamana kadar sürer
    const graceMs = typeof ev.grace_period_expiration_at_ms === 'number' ? ev.grace_period_expiration_at_ms : null;
    const until = Math.max(expMs ?? 0, graceMs ?? 0) || null;
    const expires = until ? new Date(until).toISOString() : null;
    const row = {
      user_id: userId,
      // bilinmeyen ürün kimliği: eski planı koru (o da yoksa aylık say) — aktif kayıt plansız olamaz
      plan: planFor(String(ev.product_id ?? '')) ?? (current?.plan as string | null) ?? 'monthly',
      // iptal edilen abonelik süre bitene kadar aktif kalır
      is_active: INACTIVE.has(type) ? false : type === 'BILLING_ISSUE' ? !!until && until > Date.now() : true,
      in_trial: ev.period_type === 'TRIAL',
      // kullanıcı mağazadan iptal ettiyse yenilenmez (UNCANCELLATION / RENEWAL tekrar true yapar)
      will_renew: !['CANCELLATION', 'EXPIRATION', 'NON_RENEWING_PURCHASE'].includes(type),
      expires_at: expires,
      updated_at: new Date().toISOString(),
      last_event_ms: eventMs,
    };
    const { error } = await admin.from('entitlements').upsert(row);
    if (error) return json({ error: 'db' }, 500); // ayrıntıyı dışarı sızdırma
  }
  return json({ ok: true });
});
