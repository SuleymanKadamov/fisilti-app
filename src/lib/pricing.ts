// Abonelik fiyatları (TL). Mağazalar (App Store / Google Play) bağlanınca gerçek fiyatlar
// RevenueCat'ten gelir ve burası sadece yedek olarak kalır. Fiyatı değiştirmek için sadece burayı düzenle.
import type { UiLang } from '@/i18n';
import type { Plan } from '@/store';

export const PRICES = {
  monthly: 359.99, // normal aylık
  monthlyIntro: 180, // ilk 3 ay %50 indirimli (Google Play 180,00 ₺ alıyor)
  introMonths: 3,
  yearly: 1499.99, // yılda bir
  family: 459.99, // aylık, 3 kişi
} as const;

export const FAMILY_ADULTS = 3; // Aile planında en fazla kaç yetişkin profili

/** Kullanıcının bu planda ödediği güncel aylık/yıllık tutar */
export const planPrice = (plan: Plan) => (plan === 'yearly' ? PRICES.yearly : plan === 'family' ? PRICES.family : PRICES.monthly);

/** Yıllık planın aylığa göre tasarrufu (%) */
export const yearlySavingPct = () => Math.round((1 - PRICES.yearly / (PRICES.monthly * 12)) * 100);

/** 1499.99 → "1.499,99 ₺" (tr/uz) veya "₺1,499.99" (en) */
export function formatTRY(n: number, lang: UiLang) {
  const [int, dec] = n.toFixed(2).split('.');
  const sep = lang === 'en' ? ',' : '.';
  const grouped = int.replace(/\B(?=(\d{3})+(?!\d))/g, sep);
  return lang === 'en' ? `₺${grouped}.${dec}` : `${grouped},${dec} ₺`;
}

/** Tarih: 27.10.2026 (tr/uz) veya Oct 27, 2026 (en) */
export function formatDate(ms: number, lang: UiLang) {
  const d = new Date(ms);
  if (lang === 'en') return `${['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'][d.getMonth()]} ${d.getDate()}, ${d.getFullYear()}`;
  return `${String(d.getDate()).padStart(2, '0')}.${String(d.getMonth() + 1).padStart(2, '0')}.${d.getFullYear()}`;
}
