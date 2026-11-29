// Uygulamanın tasarım değerleri: renkler, yazı tipleri, boşluklar.
// Renkleri değiştirmek istersen sadece burayı düzenlemen yeterli.

export const colors = {
  bg: '#1A0D0D', // ana zemin (koyu bordo)
  bgDeep: '#120808',
  bgAbyss: '#0E0707', // ekran alt degradelerinin bittiği karanlık
  threshold: '#3A2410', // karşılama ekranının üstündeki sıcak ışık
  surfaceLow: '#221111', // zeminden bir adım yukarı: liste satırı, seçilmemiş kart
  surface: '#2B1515', // kart / panel
  surfaceHigh: '#3A1C1C',
  border: '#4A2525',
  borderSubtle: '#2E1A1A',
  borderStrong: '#5A3333',
  wine: '#6E2A2A', // varsayılan profil rengi
  wineHigh: '#8B3434',
  wineLow: '#5E1F1F',
  wineDeep: '#4A1C1C',
  text: '#F3E3D3',
  textBright: '#FFF3E6',
  textMuted: '#B58E7A',
  textSoft: '#D9A98C',
  textDisabled: '#6A4A40',
  textOnTint: '#C9B6A8', // kitap rengi alan zeminlerde yardımcı metin
  textOnTintStrong: '#E3D6CA',
  textOnWine: '#F0C9A8',
  accent: '#F0A35E', // amber vurgu
  accentText: '#1A1208',
  accentSurface: '#2E1A14', // seçili kart zemini
  accentSurfaceHigh: '#3A2414',
  accentVeil: '#F0A35E30',
  accentLine: '#F0A35E55',
  success: '#7FB7A4',
  successSurface: '#1F3A30',
  danger: '#E8857A',
  dangerSurface: '#4A1E1E',
  // koyu ve kitap rengi alan zeminlerin üstünde kullanılan saydam katmanlar
  veilSoft: '#FFFFFF0D',
  veil: '#FFFFFF14',
  veilStrong: '#FFFFFF1A',
  veilBright: '#FFFFFF30',
  veilEdge: '#FFFFFF40',
  veilMuted: '#FFFFFF60',
  veilText: '#FFFFFF70',
  dim: '#00000040', // görsel üstündeki düğme zemini
  dimStrong: '#000000A0',
  spine: '#00000030', // kitap sırtı
  scrim: '#00000080',
  scrimDeep: '#000000D0',
  stampFill: '#1A0E08B8',
  white: '#FFFFFF',
  black: '#000000',
  onLight: '#1F1F1F', // beyaz düğme üstündeki yazı
};

// 3D kitabın sayfaları ve kağıt alıntı kartı
export const paper = {
  page: '#F5ECDD',
  leafA: '#EFE4D2',
  leafB: '#F2E8D8',
  label: '#8A6A4A',
  cardTop: '#F7EEDD',
  cardBottom: '#EADBC0',
  line: '#3B2A1730',
};

// Açılış: anahtar deliğinden gelen ışık
export const keyhole = { glow: '#FFD08A', flash: '#F6B877', flashDeep: '#E07B3C' };

export const fonts = {
  display: 'Fraunces_600SemiBold',
  displayMedium: 'Fraunces_500Medium',
  body: 'Inter_400Regular',
  bodyMedium: 'Inter_500Medium',
  bodySemi: 'Inter_600SemiBold',
  reading: 'Literata_400Regular',
  kids: 'Baloo2_700Bold',
  kidsHeavy: 'Baloo2_800ExtraBold',
  kidsMedium: 'Baloo2_600SemiBold',
};

export const radius = { sm: 12, md: 16, lg: 20, xl: 28, pill: 999 };

// Okuyucu temaları: Gündüz / Sepya / Gece
export type ReaderThemeKey = 'gunduz' | 'sepya' | 'gece';
export const readerThemes: Record<
  ReaderThemeKey,
  { label: string; bg: string; fg: string; muted: string; chip: string; highlight: string; accent: string }
> = {
  gunduz: { label: 'Gündüz', bg: '#FBFAF7', fg: '#1E1B16', muted: '#6B655B', chip: '#EFECE6', highlight: '#F6DFB8', accent: '#B4622A' },
  sepya: { label: 'Sepya', bg: '#F3E9D6', fg: '#3B2A17', muted: '#76603F', chip: '#E8DCC3', highlight: '#EBCB93', accent: '#A4561F' },
  gece: { label: 'Gece', bg: '#1A0D0D', fg: '#E6D6C8', muted: '#B58E7A', chip: '#2B1515', highlight: '#5A3A20', accent: '#F0A35E' },
};

// Çocuk modu renkleri
export const kids = {
  sky: '#7FD4F0',
  skyShadow: '#4BAFD1',
  cream: '#FFF4DC',
  creamShadow: '#EAD8B0',
  navy: '#1B2A4A',
  navyShadow: '#0E1830',
  muted: '#34476E',
  yellow: '#FFC94A',
  orange: '#FF8A5B',
  green: '#22C55E',
  greenShadow: '#15964A',
  purple: '#8B5CF6',
  white: '#FFFFFF',
  skyDeep: '#3E8ED0', // gökyüzü rengindeki kapak zemine karışmasın diye
  star: '#F59E0B',
  starInk: '#C2410C',
  moon: '#FFE27A',
  track: '#D9E2EC',
  readInk: '#5F6C85', // okunmuş kelimeler
  disabled: '#C9D3E0',
  disabledShadow: '#AAB6C6',
  cloud: '#FFFFFFA0',
  veil: '#FFFFFF90',
};

/** Bir rengi koyulaştırır (0 = aynı, 1 = siyah). Kapak renginden ekran zemini üretmek için. */
export function shade(hex: string, amount: number): string {
  const n = parseInt(hex.replace('#', ''), 16);
  // negatif değer rengi açar
  const f = (c: number) => Math.min(255, Math.max(0, Math.round(c * (1 - amount))));
  const r = f((n >> 16) & 255);
  const g = f((n >> 8) & 255);
  const b = f(n & 255);
  return '#' + [r, g, b].map((v) => v.toString(16).padStart(2, '0')).join('');
}

/** Saydamlık ekler: alpha 0–1 */
export function alpha(hex: string, a: number): string {
  return hex + Math.round(a * 255).toString(16).padStart(2, '0');
}
