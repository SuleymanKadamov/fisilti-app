-- =====================================================================
-- [Uygulama Adı] — veritabanı şeması + güvenlik kuralları (RLS)
-- Kural: Her tablo varsayılan olarak KAPALI. Sadece aşağıda açıkça izin
-- verilen işlemler yapılabilir. Uygulama sadece "anon" anahtarını bilir;
-- "service_role" anahtarı yalnızca sunucu fonksiyonlarında durur.
-- =====================================================================

create extension if not exists pg_cron;
create extension if not exists pg_net;

-- ---------------------------------------------------------------------
-- HESAPLAR: Google ile giriş yapan her kullanıcı için bir satır
-- ---------------------------------------------------------------------
create table public.accounts (
  id uuid primary key references auth.users (id) on delete cascade,
  email text not null,
  display_name text not null check (char_length(display_name) between 1 and 40),
  birthday date not null check (birthday >= date '1900-01-01'), -- 13 yaş kontrolü aşağıdaki tetikleyicide
  ui_lang text not null default 'tr' check (ui_lang in ('tr', 'en', 'uz')),
  interests text[] not null default '{}' check (cardinality(interests) <= 20),
  avatar_path text check (avatar_path is null or avatar_path ~ '^[0-9a-f-]{36}/avatar\.(jpg|png|webp)$'),
  birthday_emails boolean not null default true, -- kullanıcı kapatabilir
  last_birthday_email_year int,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.accounts enable row level security;

create policy "kendi hesabını oku" on public.accounts
  for select using (auth.uid() = id);
create policy "kendi hesabını oluştur" on public.accounts
  for insert with check (auth.uid() = id);
create policy "kendi hesabını güncelle" on public.accounts
  for update using (auth.uid() = id) with check (auth.uid() = id);

-- e-posta adresi her zaman Google’dan gelen gerçek adres olsun (kullanıcı değiştiremesin)
create or replace function public.accounts_lock_email()
returns trigger language plpgsql security definer set search_path = '' as $$
begin
  if new.birthday is distinct from (case when tg_op = 'UPDATE' then old.birthday end)
     and new.birthday > (current_date - interval '13 years') then
    raise exception 'hesap açmak için en az 13 yaşında olmak gerekir' using errcode = '22023';
  end if;
  new.email := coalesce((select u.email from auth.users u where u.id = new.id), new.email);
  new.updated_at := now();
  if tg_op = 'INSERT' then
    new.last_birthday_email_year := null;
  end if;
  if tg_op = 'UPDATE' and coalesce(current_setting('request.jwt.claims', true)::jsonb ->> 'role', '') <> 'service_role' then
    new.last_birthday_email_year := old.last_birthday_email_year; -- sadece sunucu değiştirir
    new.created_at := old.created_at;
  end if;
  return new;
end $$;

create trigger accounts_lock_email
  before insert or update on public.accounts
  for each row execute function public.accounts_lock_email();

-- ---------------------------------------------------------------------
-- KULLANICI VERİSİ: profiller, ilerleme, alıntılar, koleksiyonlar
-- (telefonla senkronize edilen tek bir JSON belge; küçük ve hızlı)
-- ---------------------------------------------------------------------
create table public.user_state (
  user_id uuid primary key references auth.users (id) on delete cascade,
  data jsonb not null default '{}'::jsonb check (pg_column_size(data) < 512000), -- en fazla ~500 KB
  updated_at timestamptz not null default now()
);

alter table public.user_state enable row level security;

create policy "kendi verisini oku" on public.user_state
  for select using (auth.uid() = user_id);
create policy "kendi verisini yaz" on public.user_state
  for insert with check (auth.uid() = user_id);
create policy "kendi verisini güncelle" on public.user_state
  for update using (auth.uid() = user_id) with check (auth.uid() = user_id);

-- ---------------------------------------------------------------------
-- ABONELİK HAKLARI: SADECE sunucu (RevenueCat webhook) yazar.
-- Uygulama sadece okuyabilir — kimse kendine bedava abonelik veremez.
-- ---------------------------------------------------------------------
create table public.entitlements (
  user_id uuid primary key references auth.users (id) on delete cascade,
  plan text check (plan in ('monthly', 'yearly', 'family')),
  is_active boolean not null default false,
  in_trial boolean not null default false,
  expires_at timestamptz,
  updated_at timestamptz not null default now()
);

alter table public.entitlements enable row level security;

create policy "kendi aboneliğini oku" on public.entitlements
  for select using (auth.uid() = user_id);
-- insert/update/delete politikası YOK → sadece service_role yazabilir

create or replace function public.has_active_subscription(uid uuid)
returns boolean language sql stable security definer set search_path = '' as $$
  select exists (
    select 1 from public.entitlements e
    where e.user_id = uid and e.is_active and (e.expires_at is null or e.expires_at > now())
  );
$$;

-- ---------------------------------------------------------------------
-- KİTAPLAR (içeriği sen admin panelinden yönetirsin)
-- ---------------------------------------------------------------------
create table public.books (
  id text primary key check (id ~ '^[a-z0-9-]{2,60}$'),
  author text not null,
  categories text[] not null default '{}',
  color text not null check (color ~ '^#[0-9A-Fa-f]{6}$'),
  ink text not null check (ink ~ '^#[0-9A-Fa-f]{6}$'),
  kids_age_group text check (kids_age_group in ('3-5', '6-8', '9-12')),
  description jsonb not null default '{}'::jsonb,
  published boolean not null default false,
  created_at timestamptz not null default now()
);

create table public.editions (
  book_id text not null references public.books (id) on delete cascade,
  lang text not null check (lang in ('tr', 'en', 'uz', 'ar', 'es')),
  title text not null,
  primary key (book_id, lang)
);

create table public.chapters (
  book_id text not null,
  lang text not null,
  idx int not null check (idx >= 0),
  title text not null,
  body text not null,
  duration_sec int not null default 0,
  audio_path text, -- "audio" deposundaki dosya (özel depo)
  primary key (book_id, lang, idx),
  foreign key (book_id, lang) references public.editions (book_id, lang) on delete cascade
);

alter table public.books enable row level security;
alter table public.editions enable row level security;
alter table public.chapters enable row level security;

-- kitap listesi ve başlıklar: yayınlanmışsa giriş yapan herkes görebilir
create policy "yayındaki kitaplar" on public.books
  for select to authenticated using (published);
create policy "yayındaki baskılar" on public.editions
  for select to authenticated using (exists (select 1 from public.books b where b.id = book_id and b.published));

-- bölüm metni: 1. bölüm herkese açık, diğerleri sadece abonelere
create policy "bölüm erişimi" on public.chapters
  for select to authenticated using (
    exists (select 1 from public.books b where b.id = book_id and b.published)
    and (idx = 0 or public.has_active_subscription(auth.uid()))
  );
-- yazma politikası YOK → kitapları sadece admin paneli (service_role) ekler

-- ---------------------------------------------------------------------
-- DEPOLAMA
-- avatars: herkes görebilir, ama herkes SADECE kendi klasörüne yazar
-- audio:   özel; dosyalar süreli imzalı bağlantıyla verilir
-- ---------------------------------------------------------------------
insert into storage.buckets (id, name, public, file_size_limit, allowed_mime_types)
values
  ('avatars', 'avatars', true, 2097152, array['image/jpeg', 'image/png', 'image/webp']),
  ('audio', 'audio', false, 524288000, array['audio/mpeg', 'audio/mp4', 'audio/aac'])
on conflict (id) do nothing;

-- (herkese açık depo olduğu için fotoğraflar adresle görüntülenir; listeleme sadece kendi klasörü)
create policy "avatar oku (kendi klasörü)" on storage.objects
  for select to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "avatar yükle (kendi klasörü)" on storage.objects
  for insert to authenticated
  with check (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "avatar güncelle (kendi klasörü)" on storage.objects
  for update to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "avatar sil (kendi klasörü)" on storage.objects
  for delete to authenticated
  using (bucket_id = 'avatars' and (storage.foldername(name))[1] = auth.uid()::text);

create policy "ses dosyası: 1. bölüm herkese, gerisi abonelere" on storage.objects
  for select to authenticated using (
    bucket_id = 'audio'
    and exists (
      select 1 from public.chapters c
      where c.audio_path = storage.objects.name
        and (c.idx = 0 or public.has_active_subscription(auth.uid()))
    )
  );

-- ---------------------------------------------------------------------
-- DOĞUM GÜNÜ E-POSTASI: her sabah 09:00 (İstanbul) = 06:00 UTC
-- Proje URL’sini ve CRON_SECRET’i kurulumda Vault’a ekle (README’de anlatılıyor)
-- ---------------------------------------------------------------------
select cron.schedule(
  'birthday-emails-daily',
  '0 6 * * *',
  $$
  select net.http_post(
    url := (select decrypted_secret from vault.decrypted_secrets where name = 'project_url') || '/functions/v1/birthday-emails',
    headers := jsonb_build_object(
      'Content-Type', 'application/json',
      'Authorization', 'Bearer ' || (select decrypted_secret from vault.decrypted_secrets where name = 'cron_secret')
    ),
    body := '{}'::jsonb
  );
  $$
);
