// Yasal metinlerin internet sayfası sürümünü üretir (App Store / Google Play "Gizlilik Politikası adresi" için).
// Çalıştır: node scripts/build-legal.mjs  → legal-site/ klasörü
// Bu klasörü GitHub Pages sitene "fisilti" adıyla yükle: https://suleymankadamov.github.io/fisilti/gizlilik.html
import fs from 'fs';
import path from 'path';
const root = path.join(path.dirname(new URL(import.meta.url).pathname.replace(/^\/([A-Za-z]:)/, '$1')), '..');
const L = JSON.parse(fs.readFileSync(path.join(root, 'src/data/legal.json'), 'utf8'));
const out = path.join(root, 'legal-site');
fs.mkdirSync(out, { recursive: true });
const esc = (s) => s.replace(/&/g, '&amp;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const nav = Object.entries(L.docs).map(([id, d]) => `<a href="${id}.html">${esc(d.title)}</a>`).join(' · ');
const page = (title, body) => `<!doctype html><html lang="tr"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>${esc(title)} · ${esc(L.app)}</title><link rel="icon" href="icon.png">
<style>:root{color-scheme:dark}body{margin:0;background:#1A0D0D;color:#F3E3D3;font:16px/1.65 system-ui,-apple-system,Segoe UI,Roboto,sans-serif}
main{max-width:760px;margin:0 auto;padding:32px 18px 64px}h1{font:600 30px/1.25 Georgia,serif;margin:18px 0 4px}h2{font-size:18px;margin:28px 0 8px}
p{color:#D9C2B0;margin:8px 0}.muted{color:#B58E7A;font-size:14px}a{color:#F0A35E}header{display:flex;align-items:center;gap:12px}header img{width:44px;height:44px;border-radius:11px}
nav{font-size:14px;margin-top:8px}footer{margin-top:40px;font-size:13px;color:#B58E7A}</style></head>
<body><main><header><img src="icon.png" alt=""><strong style="font:600 22px Georgia,serif">${esc(L.app)}</strong></header><nav>${nav}</nav>${body}
<footer>İletişim: ${esc(L.contact)}</footer></main></body></html>`;
for (const [id, d] of Object.entries(L.docs)) {
  const body = `<h1>${esc(d.title)}</h1><p class="muted">Son güncelleme: ${esc(d.updated)}</p>` + d.sections.map((s) => `<h2>${esc(s.h)}</h2>` + s.p.map((p) => `<p>${esc(p)}</p>`).join('')).join('');
  fs.writeFileSync(path.join(out, `${id}.html`), page(d.title, body));
}
fs.writeFileSync(path.join(out, 'index.html'), page('Yasal', `<h1>Yasal metinler</h1>` + Object.entries(L.docs).map(([id, d]) => `<p><a href="${id}.html">${esc(d.title)}</a></p>`).join('')));
fs.copyFileSync(path.join(root, 'assets/favicon.png'), path.join(out, 'icon.png'));
console.log('Hazır:', out);
