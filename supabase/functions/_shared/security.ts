// Sunucu fonksiyonları için ortak güvenlik yardımcıları

/** Zamanlama saldırılarına karşı sabit sürede karşılaştırma */
export function safeEqual(a: string, b: string): boolean {
  const ea = new TextEncoder().encode(a);
  const eb = new TextEncoder().encode(b);
  let diff = ea.length ^ eb.length;
  const n = Math.max(ea.length, eb.length);
  for (let i = 0; i < n; i++) diff |= (ea[i] ?? 0) ^ (eb[i] ?? 0);
  return diff === 0;
}

/** "Authorization: Bearer <gizli>" başlığını kontrol eder */
export function hasBearer(req: Request, secret: string | undefined): boolean {
  if (!secret || secret.length < 24) return false; // zayıf/boş gizli anahtarla asla çalışma
  const header = req.headers.get('Authorization') ?? '';
  const token = header.startsWith('Bearer ') ? header.slice(7) : '';
  return safeEqual(token, secret);
}

export const json = (body: unknown, status = 200) =>
  new Response(JSON.stringify(body), { status, headers: { 'Content-Type': 'application/json' } });

/** HTML içine güvenle metin koymak için */
export const escapeHtml = (s: string) =>
  s.replace(/[&<>"']/g, (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[c]!);
