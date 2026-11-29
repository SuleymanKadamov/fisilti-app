// Kullanıcı hesabını ve tüm verisini kalıcı olarak siler (KVKK / GDPR ve App Store zorunluluğu).
// Sadece giriş yapmış kullanıcı KENDİ hesabını silebilir.
import { createClient } from 'npm:@supabase/supabase-js@2';
import { json } from '../_shared/security.ts';

Deno.serve(async (req) => {
  if (req.method !== 'POST') return json({ error: 'method' }, 405);
  const jwt = (req.headers.get('Authorization') ?? '').replace('Bearer ', '');
  if (!jwt) return json({ error: 'unauthorized' }, 401);

  const url = Deno.env.get('SUPABASE_URL')!;
  const admin = createClient(url, Deno.env.get('SUPABASE_SERVICE_ROLE_KEY')!, { auth: { persistSession: false } });

  // token gerçekten geçerli mi? (sahte token ile başkasının hesabı silinemez)
  const { data, error } = await admin.auth.getUser(jwt);
  if (error || !data.user) return json({ error: 'unauthorized' }, 401);
  const uid = data.user.id;

  // profil fotoğrafını sil
  const { data: files } = await admin.storage.from('avatars').list(uid);
  if (files?.length) await admin.storage.from('avatars').remove(files.map((f) => `${uid}/${f.name}`));

  // kullanıcıyı sil → accounts, user_state, entitlements tabloları "on delete cascade" ile silinir
  const del = await admin.auth.admin.deleteUser(uid);
  if (del.error) return json({ error: 'delete failed' }, 500); // iç hata ayrıntısı dışarı verilmez
  return json({ ok: true });
});
