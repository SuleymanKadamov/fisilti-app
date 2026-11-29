-- =====================================================================
-- TOPLULUK: çok okunanlar, puanlar ve yorumlar (8 Kasım 2026)
-- Supabase → SQL Editor'e yapıştırıp bir kez çalıştır. Tekrar çalıştırmak zararsızdır.
--
-- Google Play kuralı: kullanıcıların yazı yazabildiği uygulamalarda
--   1) uygunsuz içeriği ŞİKÂYET ETME, 2) kullanıcıyı ENGELLEME, 3) moderasyon olmalı.
--   → review_reports + user_blocks + 3 şikâyette otomatik gizleme + admin her şeyi görür.
-- Gizlilik: başka kullanıcıların kimliği (uuid, e-posta) asla dışarı verilmez; yorumlarda sadece
--   kullanıcı adı ya da "Ad S." görünür. Engelleme de yorum üzerinden yapılır.
-- =====================================================================

-- ---------------------------------------------------------------------
-- 1) ÇOK OKUNANLAR: her kitabı açmış (ilerlemesi olan) farklı kullanıcı sayısı.
--    Veriyi zaten senkronize edilen user_state.progress'ten okur; sadece toplam sayı döner.
-- ---------------------------------------------------------------------
create or replace function public.popular_books(p_limit int default 20)
returns table (book_id text, readers int)
language sql
stable
security definer
set search_path = ''
as $$
  with x as (
    select distinct s.user_id, k.book_id
    from public.user_state s
    cross join lateral jsonb_each(case when jsonb_typeof(s.data -> 'progress') = 'object' then s.data -> 'progress' else '{}'::jsonb end) p(pid, books)
    cross join lateral jsonb_object_keys(case when jsonb_typeof(p.books) = 'object' then p.books else '{}'::jsonb end) k(book_id)
  )
  select x.book_id, count(*)::int as readers
  from x
  join public.books b on b.id = x.book_id and b.published
  group by x.book_id
  order by readers desc, x.book_id
  limit least(greatest(coalesce(p_limit, 20), 1), 50);
$$;
revoke all on function public.popular_books(int) from public, anon;
grant execute on function public.popular_books(int) to authenticated;

-- ---------------------------------------------------------------------
-- 2) YORUMLAR ve PUANLAR (her kullanıcı her kitaba bir puan; yorum yazmak isteğe bağlı)
-- ---------------------------------------------------------------------
create table if not exists public.reviews (
  id uuid primary key default gen_random_uuid(),
  book_id text not null references public.books (id) on delete cascade,
  user_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  rating smallint not null check (rating between 1 and 5),
  body text check (body is null or char_length(body) <= 1000),
  lang text check (lang is null or lang in ('tr', 'en', 'uz', 'ar', 'es')),
  hidden boolean not null default false, -- 3 şikâyette ya da admin kararıyla gizlenir
  report_count int not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now(),
  unique (book_id, user_id)
);
create index if not exists reviews_book_idx on public.reviews (book_id, created_at desc);
alter table public.reviews enable row level security;

drop policy if exists "kendi yorumunu oku" on public.reviews;
create policy "kendi yorumunu oku" on public.reviews for select to authenticated using (user_id = (select auth.uid()));
drop policy if exists "yorum yaz" on public.reviews;
create policy "yorum yaz" on public.reviews for insert to authenticated with check (
  user_id = (select auth.uid())
  and exists (select 1 from public.books b where b.id = book_id and b.published)
);
drop policy if exists "kendi yorumunu düzenle" on public.reviews;
create policy "kendi yorumunu düzenle" on public.reviews for update to authenticated using (user_id = (select auth.uid())) with check (user_id = (select auth.uid()));
drop policy if exists "kendi yorumunu sil" on public.reviews;
create policy "kendi yorumunu sil" on public.reviews for delete to authenticated using (user_id = (select auth.uid()));
drop policy if exists "admin: yorumlar" on public.reviews;
create policy "admin: yorumlar" on public.reviews for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- kullanıcı kendi yorumunun gizlenme / şikâyet bilgisini değiştiremez; düzenleyince tarih güncellenir
create or replace function private.reviews_guard()
returns trigger
language plpgsql
set search_path = ''
as $$
begin
  if tg_op = 'INSERT' then
    new.hidden := false;
    new.report_count := 0;
    new.created_at := now();
  -- pg_trigger_depth() > 1: güncelleme şikâyet tetikleyicisinden geliyor (sayaç/gizleme oradan yazılır)
  elsif pg_trigger_depth() = 1 and not coalesce((select public.is_admin()), false) then
    new.hidden := old.hidden;
    new.report_count := old.report_count;
    new.user_id := old.user_id;
    new.book_id := old.book_id;
    new.created_at := old.created_at;
  end if;
  new.body := nullif(btrim(new.body), '');
  new.updated_at := now();
  return new;
end;
$$;
drop trigger if exists reviews_guard on public.reviews;
create trigger reviews_guard before insert or update on public.reviews for each row execute function private.reviews_guard();

-- ---------------------------------------------------------------------
-- 3) ŞİKÂYET ve ENGELLEME
-- ---------------------------------------------------------------------
create table if not exists public.review_reports (
  review_id uuid not null references public.reviews (id) on delete cascade,
  reporter_id uuid not null default auth.uid() references auth.users (id) on delete cascade,
  reason text not null check (reason in ('spam', 'offensive', 'spoiler', 'other')),
  created_at timestamptz not null default now(),
  primary key (review_id, reporter_id)
);
alter table public.review_reports enable row level security;
drop policy if exists "şikâyet et" on public.review_reports;
create policy "şikâyet et" on public.review_reports for insert to authenticated with check (
  reporter_id = (select auth.uid())
  and not exists (select 1 from public.reviews r where r.id = review_id and r.user_id = (select auth.uid()))
);
drop policy if exists "admin: şikâyetler" on public.review_reports;
create policy "admin: şikâyetler" on public.review_reports for all to authenticated using (public.is_admin()) with check (public.is_admin());

-- şikâyet sayısını güncelle; 3 farklı kişi şikâyet ederse yorum otomatik gizlenir
create or replace function private.review_reported()
returns trigger
language plpgsql
security definer
set search_path = ''
as $$
declare n int;
begin
  select count(*) into n from public.review_reports where review_id = new.review_id;
  update public.reviews set report_count = n, hidden = hidden or n >= 3 where id = new.review_id;
  return new;
end;
$$;
drop trigger if exists review_reported on public.review_reports;
create trigger review_reported after insert on public.review_reports for each row execute function private.review_reported();

create table if not exists public.user_blocks (
  blocker_id uuid not null references auth.users (id) on delete cascade,
  blocked_id uuid not null references auth.users (id) on delete cascade,
  created_at timestamptz not null default now(),
  primary key (blocker_id, blocked_id),
  check (blocker_id <> blocked_id)
);
alter table public.user_blocks enable row level security;
drop policy if exists "engellediklerimi gör" on public.user_blocks;
create policy "engellediklerimi gör" on public.user_blocks for select to authenticated using (blocker_id = (select auth.uid()));
drop policy if exists "engeli kaldır" on public.user_blocks;
create policy "engeli kaldır" on public.user_blocks for delete to authenticated using (blocker_id = (select auth.uid()));

-- yorumun sahibini engelle (kimliği öğrenmeden)
create or replace function public.block_review_author(p_review uuid)
returns void
language plpgsql
security definer
set search_path = ''
as $$
declare uid uuid := auth.uid(); target uuid;
begin
  if uid is null then raise exception 'not signed in'; end if;
  select user_id into target from public.reviews where id = p_review;
  if target is null or target = uid then return; end if;
  insert into public.user_blocks (blocker_id, blocked_id) values (uid, target) on conflict do nothing;
end;
$$;
revoke all on function public.block_review_author(uuid) from public, anon;
grant execute on function public.block_review_author(uuid) to authenticated;

-- ---------------------------------------------------------------------
-- 4) OKUMA: kitap puanları ve bir kitabın yorumları
-- ---------------------------------------------------------------------
create or replace function public.book_ratings()
returns table (book_id text, avg numeric, n int)
language sql
stable
security definer
set search_path = ''
as $$
  select r.book_id, round(avg(r.rating)::numeric, 1), count(*)::int
  from public.reviews r
  join public.books b on b.id = r.book_id and b.published
  where not r.hidden
  group by r.book_id;
$$;
revoke all on function public.book_ratings() from public, anon;
grant execute on function public.book_ratings() to authenticated;

create or replace function public.book_reviews(p_book text, p_before timestamptz default null, p_limit int default 20)
returns table (id uuid, rating smallint, body text, lang text, created_at timestamptz, name text, mine boolean)
language sql
stable
security definer
set search_path = ''
as $$
  select r.id, r.rating, r.body, r.lang, r.created_at,
    coalesce('@' || a.username,
             split_part(btrim(a.display_name), ' ', 1)
               || case when position(' ' in btrim(a.display_name)) > 0
                       then ' ' || upper(left(split_part(btrim(a.display_name), ' ', 2), 1)) || '.' else '' end,
             '—') as name,
    r.user_id = auth.uid() as mine
  from public.reviews r
  left join public.accounts a on a.id = r.user_id
  where r.book_id = p_book
    and r.body is not null
    and (not r.hidden or r.user_id = auth.uid())
    and not exists (select 1 from public.user_blocks ub where ub.blocker_id = auth.uid() and ub.blocked_id = r.user_id)
    and (p_before is null or r.created_at < p_before)
  order by r.created_at desc
  limit least(greatest(coalesce(p_limit, 20), 1), 50);
$$;
revoke all on function public.book_reviews(text, timestamptz, int) from public, anon;
grant execute on function public.book_reviews(text, timestamptz, int) to authenticated;
