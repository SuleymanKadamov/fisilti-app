// Örnek kitapları veritabanına yüklemek için supabase/seed.sql dosyasını üretir.
// Çalıştır: node --experimental-strip-types scripts/make-seed.ts
import { writeFileSync } from 'node:fs';
import { BOOKS } from '../src/data/books.ts';

const q = (s: string) => `'${s.replace(/'/g, "''")}'`;
const lines: string[] = ['-- Otomatik üretildi: scripts/make-seed.ts', 'begin;'];
for (const b of BOOKS) {
  lines.push(
    `insert into public.books (id, author, categories, color, ink, kids_age_group, description, published) values (${q(b.id)}, ${q(b.author)}, array[${b.categories.map(q).join(',')}]::text[], ${q(b.color)}, ${q(b.ink)}, ${b.kids ? q(b.kids.ageGroup) : 'null'}, ${q(JSON.stringify(b.description))}::jsonb, true) on conflict (id) do nothing;`,
  );
  for (const [lang, ed] of Object.entries(b.editions)) {
    if (!ed) continue;
    lines.push(`insert into public.editions (book_id, lang, title) values (${q(b.id)}, ${q(lang)}, ${q(ed.title)}) on conflict do nothing;`);
    ed.chapters.forEach((c, i) =>
      lines.push(`insert into public.chapters (book_id, lang, idx, title, body, duration_sec) values (${q(b.id)}, ${q(lang)}, ${i}, ${q(c.title)}, ${q(c.text)}, ${c.durationSec}) on conflict do nothing;`),
    );
  }
}
lines.push('commit;');
writeFileSync(new URL('../supabase/seed.sql', import.meta.url), lines.join('\n') + '\n');
console.log(`seed.sql: ${BOOKS.length} kitap`);
