// Her sabah çalışır: bugün doğum günü olan kullanıcılara "İyi ki doğdun" e-postası gönderir.
// Tetikleyen: veritabanındaki pg_cron görevi (CRON_SECRET ile korunur).
// E-posta servisi: Resend (https://resend.com) — kendi alan adınla gönderilir, kullanıcının Gmail kutusuna düşer.
import { createClient } from 'npm:@supabase/supabase-js@2';
import { escapeHtml, hasBearer, json } from '../_shared/security.ts';

const TEMPLATES = {
  tr: {
    subject: 'İyi ki doğdun, {name}! 🎂',
    title: 'İyi ki doğdun, {name}!',
    body: 'Yeni yaşın kitap dolu, huzurlu ve güzel geçsin. Bugün sana özel bir hikaye seni bekliyor.',
    cta: 'Uygulamayı aç',
  },
  en: {
    subject: 'Happy birthday, {name}! 🎂',
    title: 'Happy birthday, {name}!',
    body: 'May your new year be full of books, calm and joy. A special story is waiting for you today.',
    cta: 'Open the app',
  },
  uz: {
    subject: 'Tugʻilgan kuningiz bilan, {name}! 🎂',
    title: 'Tugʻilgan kuningiz bilan, {name}!',
    body: 'Yangi yoshingiz kitoblarga boy, tinch va goʻzal oʻtsin. Bugun siz uchun maxsus hikoya kutmoqda.',
    cta: 'Ilovani ochish',
  },
} as const;

function render(lang: keyof typeof TEMPLATES, name: string, appName: string, appUrl: string) {
  const t = TEMPLATES[lang] ?? TEMPLATES.tr;
  const n = escapeHtml(name);
  return {
    subject: t.subject.replace('{name}', name.slice(0, 40)),
    html: `<!doctype html><html><body style="margin:0;background:#1A0D0D;font-family:Georgia,serif">
<table width="100%" cellpadding="0" cellspacing="0"><tr><td align="center" style="padding:40px 16px">
<table width="100%" style="max-width:520px;background:#2B1515;border-radius:24px;padding:36px;color:#F3E3D3">
<tr><td style="font-size:13px;letter-spacing:2px;color:#D9A98C">${escapeHtml(appName).toUpperCase()}</td></tr>
<tr><td style="font-size:30px;line-height:1.2;padding:18px 0 12px">${t.title.replace('{name}', n)}</td></tr>
<tr><td style="font-family:Arial,sans-serif;font-size:15px;line-height:1.6;color:#E6D6C8">${t.body}</td></tr>
<tr><td style="padding-top:26px"><a href="${appUrl}" style="background:#F0A35E;color:#1A1208;text-decoration:none;font-family:Arial,sans-serif;font-weight:bold;padding:14px 26px;border-radius:999px;display:inline-block">${t.cta}</a></td></tr>
</table></td></tr></table></body></html>`,
  };
}

Deno.serve(async (req) => {
  if (req.method !== 'POST') return json({ error: 'method' }, 405);
  if (!hasBearer(req, Deno.env.get('CRON_SECRET'))) return json({ error: 'unauthorized' }, 401);

  const resendKey = Deno.env.get('RESEND_API_KEY');
  const from = Deno.env.get('BIRTHDAY_FROM_EMAIL'); // örn: "Uygulama <merhaba@alanadin.com>"
  if (!resendKey || !from) return json({ error: 'email not configured' }, 500);
  const appName = Deno.env.get('APP_NAME') ?? 'Kitap';
  const appUrl = Deno.env.get('APP_URL') ?? 'https://example.com';

  const admin = createClient(Deno.env.get('SUPABASE_URL')!, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, {
    auth: { persistSession: false },
  });

  // İstanbul saatine göre bugünün ay/günü
  const now = new Date(new Date().toLocaleString('en-US', { timeZone: 'Europe/Istanbul' }));
  const month = now.getMonth() + 1;
  const day = now.getDate();
  const year = now.getFullYear();

  const { data, error } = await admin
    .from('accounts')
    .select('id, email, display_name, ui_lang, birthday, last_birthday_email_year')
    .eq('birthday_emails', true)
    .or(`last_birthday_email_year.is.null,last_birthday_email_year.lt.${year}`)
    .limit(5000);
  if (error) return json({ error: error.message }, 500);

  // 29 Şubat doğanlar, artık yıl olmayan yıllarda 28 Şubat’ta kutlanır
  const isLeap = (y: number) => (y % 4 === 0 && y % 100 !== 0) || y % 400 === 0;
  const todays = (data ?? []).filter((a) => {
    const [, m, d] = String(a.birthday).split('-').map(Number);
    if (m === month && d === day) return true;
    return m === 2 && d === 29 && month === 2 && day === 28 && !isLeap(year);
  });

  let sent = 0;
  for (const a of todays) {
    const mail = render(a.ui_lang, a.display_name, appName, appUrl);
    const res = await fetch('https://api.resend.com/emails', {
      method: 'POST',
      headers: { Authorization: `Bearer ${resendKey}`, 'Content-Type': 'application/json' },
      body: JSON.stringify({ from, to: [a.email], subject: mail.subject, html: mail.html }),
    });
    if (res.ok) {
      sent++;
      // aynı yıl ikinci kez gönderilmesin
      await admin.from('accounts').update({ last_birthday_email_year: year }).eq('id', a.id);
    }
  }
  return json({ checked: data?.length ?? 0, birthdays: todays.length, sent });
});
