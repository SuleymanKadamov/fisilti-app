-- =====================================================================
-- Profil düzenleme (kullanıcı adı) + abonelik iptali (will_renew)
-- =====================================================================

-- ---------------------------------------------------------------------
-- KULLANICI ADI (takma ad): harfle başlar, 3–20 karakter, a-z 0-9 _ .
-- Büyük/küçük harf fark etmeden benzersiz.
-- ---------------------------------------------------------------------
alter table public.accounts add column if not exists username text;

alter table public.accounts drop constraint if exists accounts_username_format;
alter table public.accounts add constraint accounts_username_format
  check (username is null or (username ~ '^[a-z][a-z0-9_.]{2,19}$' and username !~ '\.\.' and username !~ '\.$'));

create unique index if not exists accounts_username_unique on public.accounts (lower(username));

-- Ayrılmış adlar (kimse alamaz)
create or replace function public.username_reserved(p_name text)
returns boolean
language sql
immutable
set search_path = ''
as $$
  select lower(p_name) = any (array[
    'admin', 'administrator', 'root', 'support', 'destek', 'help', 'yardim', 'system', 'sistem',
    'moderator', 'mod', 'staff', 'official', 'resmi', 'fisilti', 'kitapapp', 'storytel',
    'null', 'undefined', 'api', 'www', 'mail', 'info', 'iletisim', 'contact', 'security', 'guvenlik'
  ]);
$$;

create or replace function public.accounts_check_username()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if new.username is not null then
    new.username := lower(new.username);
    if public.username_reserved(new.username) and new.username is distinct from old.username then
      raise exception 'username reserved' using errcode = '23514';
    end if;
  end if;
  return new;
end;
$$;

drop trigger if exists accounts_check_username on public.accounts;
create trigger accounts_check_username
  before insert or update of username on public.accounts
  for each row execute function public.accounts_check_username();

-- Kullanıcı adı boşta mı? Sadece giriş yapmış kullanıcılar sorabilir; kimin aldığını SÖYLEMEZ.
create or replace function public.username_available(p_name text)
returns boolean
language plpgsql
stable
security definer
set search_path = ''
as $$
begin
  if auth.uid() is null then
    raise exception 'not authenticated' using errcode = '42501';
  end if;
  if p_name is null or p_name !~ '^[a-z][a-z0-9_.]{2,19}$' or public.username_reserved(p_name) then
    return false;
  end if;
  return not exists (
    select 1 from public.accounts a
    where lower(a.username) = lower(p_name) and a.id <> auth.uid()
  );
end;
$$;

revoke all on function public.username_available(text) from public, anon;
grant execute on function public.username_available(text) to authenticated;

-- ---------------------------------------------------------------------
-- ABONELİK İPTALİ: iptal edilen abonelik dönem sonuna kadar açık kalır,
-- sadece yenilenmez. Bunu yalnızca RevenueCat webhook'u (service_role) yazar.
-- ---------------------------------------------------------------------
alter table public.entitlements add column if not exists will_renew boolean not null default true;
