// Gerçek ödeme: RevenueCat → App Store / Google Play.
// Anahtarlar .env'de (EXPO_PUBLIC_RC_IOS_KEY / EXPO_PUBLIC_RC_ANDROID_KEY). Bunlar RevenueCat'in "public SDK key"leridir,
// uygulamada durması güvenlidir. Gizli anahtar (secret key) ASLA buraya yazılmaz.
//
// Güvenlik: Uygulama kendine abonelik veremez. Satın alma mağazada olur, RevenueCat doğrular ve
// sunucumuzdaki "revenuecat-webhook" fonksiyonuna bildirir; kilitli bölümleri sunucu bu kayda göre açar.
// Telefondaki abonelik bilgisi sadece ekranda göstermek içindir.
//
// RevenueCat panelinde kurulacaklar (rehber: REVENUECAT.md):
//   Entitlement: "premium"
//   Offering "default" (denemeli):   $rc_annual, $rc_monthly, family  → 7 gün ücretsiz denemeli ürünler
//   Offering "direct"  (denemesiz):  $rc_annual, $rc_monthly, family  → denemesiz ürünler (sadece iOS)
//   Google Play'de deneme bir "teklif" (offer) olarak aynı aboneliğin içindedir: denemesiz satın almada
//   o aboneliğin ücretsiz dönemi olmayan seçeneği (temel plan ya da sadece indirimli teklif) seçilir.
import { Platform } from 'react-native';
import Purchases, { type CustomerInfo, LOG_LEVEL, type PurchasesPackage, type SubscriptionOption } from 'react-native-purchases';
import type { Plan, Subscription } from '@/store';

const KEY = Platform.select({ ios: process.env.EXPO_PUBLIC_RC_IOS_KEY, android: process.env.EXPO_PUBLIC_RC_ANDROID_KEY });
export const ENTITLEMENT = 'premium';
const PACKAGE: Record<Plan, string> = { yearly: '$rc_annual', monthly: '$rc_monthly', family: 'family' };
const OFFERING = { trial: 'default', direct: 'direct' } as const;

/** Gerçek mağaza satın alması bu cihazda mümkün mü (telefon + anahtar var) */
export const storeEnabled = Platform.OS !== 'web' && !!KEY;

let configured = false;
/** Son mağaza hatası (ödeme ekranında küçük yazıyla gösterilir; sorun bulmak için) */
export let lastStoreError = '';
function noteError(where: string, e: unknown) {
  const x = e as { code?: string | number; message?: string; readableErrorCode?: string; underlyingErrorMessage?: string };
  lastStoreError = `${where}: ${x?.readableErrorCode ?? x?.code ?? ''} ${x?.message ?? String(e)} ${x?.underlyingErrorMessage ?? ''}`.trim().slice(0, 300);
}
let currentUser: string | null = null;

/** Giriş yapan kullanıcıyı RevenueCat'e bağlar (satın alma bu hesaba yazılır). Çıkışta null ver. */
export async function identify(userId: string | null) {
  if (!storeEnabled) return;
  try {
    if (!configured) {
      if (__DEV__) Purchases.setLogLevel(LOG_LEVEL.WARN);
      Purchases.configure({ apiKey: KEY!, appUserID: userId ?? undefined });
      configured = true;
      currentUser = userId;
      return;
    }
    if (userId === currentUser) return;
    if (userId) await Purchases.logIn(userId);
    else await Purchases.logOut();
    currentUser = userId;
  } catch (e) {
    noteError('configure', e); // mağazaya ulaşılamadı: satın alma ekranı sonra tekrar dener
  }
}

async function findPackage(plan: Plan, trial: boolean): Promise<PurchasesPackage | null> {
  const offerings = await Purchases.getOfferings();
  // Android: denemeli ve denemesiz aynı ürün (teklif farkı), o yüzden hep "default" teklif listesi
  const useDirect = !trial && Platform.OS === 'ios';
  const offering = offerings.all[useDirect ? OFFERING.direct : OFFERING.trial] ?? offerings.current;
  return offering?.availablePackages.find((p) => p.identifier === PACKAGE[plan]) ?? null;
}

/** Google Play "Hemen satın al": ücretsiz dönemi olmayan seçenek (varsa ilk aylar indirimli olanı) */
function directOption(pkg: PurchasesPackage): SubscriptionOption | undefined {
  if (Platform.OS !== 'android') return undefined;
  const options: SubscriptionOption[] = pkg.product.subscriptionOptions ?? [];
  return options.find((o) => !o.freePhase && o.introPhase) ?? options.find((o) => !o.freePhase);
}

/** Mağazanın gösterdiği fiyatlar (yerel para birimiyle). Yoksa null → uygulamadaki yedek fiyatlar gösterilir. */
export async function storePrices(trial: boolean): Promise<Partial<Record<Plan, string>> | null> {
  if (!storeEnabled || !configured) return null;
  try {
    const out: Partial<Record<Plan, string>> = {};
    for (const plan of Object.keys(PACKAGE) as Plan[]) {
      const p = await findPackage(plan, trial);
      const direct = trial ? undefined : p && directOption(p);
      // denemesiz satın almada ilk ödenecek tutar (aylıkta indirimli ilk ay) gösterilir
      if (p) out[plan] = direct?.introPhase?.price.formatted ?? direct?.fullPricePhase?.price.formatted ?? p.product.priceString;
    }
    if (!Object.keys(out).length) lastStoreError = 'prices: paket bulunamadı (offerings boş)';
    return Object.keys(out).length ? out : null;
  } catch (e) {
    noteError('prices', e);
    return null;
  }
}

/** RevenueCat'in müşteri bilgisinden ekranda gösterilecek abonelik durumu */
export function toSubscription(info: CustomerInfo): Subscription | null {
  const e = info.entitlements.active[ENTITLEMENT];
  if (!e) return null;
  const id = e.productIdentifier.toLowerCase();
  const plan: Plan = id.includes('family') ? 'family' : id.includes('year') || id.includes('annual') ? 'yearly' : 'monthly';
  const exp = e.expirationDate ? new Date(e.expirationDate).getTime() : null;
  return {
    plan,
    startedAt: e.originalPurchaseDate ? new Date(e.originalPurchaseDate).getTime() : null,
    trialEndsAt: e.periodType === 'TRIAL' ? exp : null,
    periodEndsAt: exp,
    willRenew: e.willRenew,
  };
}

export type BuyResult = { ok: true; sub: Subscription | null } | { ok: false; reason: 'cancelled' | 'unavailable' | 'error' };

/** Satın al. trial=false → denemesiz ürün (hemen ücretli başlar) */
export async function buy(plan: Plan, trial: boolean): Promise<BuyResult> {
  if (!storeEnabled || !configured) return { ok: false, reason: 'unavailable' };
  try {
    const pkg = await findPackage(plan, trial);
    if (!pkg) {
      lastStoreError = `buy: ${plan} paketi bulunamadı`;
      return { ok: false, reason: 'unavailable' };
    }
    const direct = trial ? undefined : directOption(pkg);
    const { customerInfo } = direct ? await Purchases.purchaseSubscriptionOption(direct) : await Purchases.purchasePackage(pkg);
    return { ok: true, sub: toSubscription(customerInfo) };
  } catch (e) {
    if ((e as { userCancelled?: boolean }).userCancelled) return { ok: false, reason: 'cancelled' };
    noteError('buy', e);
    return { ok: false, reason: 'error' };
  }
}

/** "Satın alımları geri yükle": telefon değiştirenler için */
export async function restore(): Promise<Subscription | null | 'unavailable'> {
  if (!storeEnabled || !configured) return 'unavailable';
  try {
    return toSubscription(await Purchases.restorePurchases());
  } catch {
    return null;
  }
}
