-- =====================================================================
-- GÜVENLİK TURU (27 Ekim 2026)
-- =====================================================================

-- 1) Abonelik olayları sırasız gelebilir (RevenueCat yeniden dener).
--    Eski bir "yenilendi" olayı, yeni bir "süresi bitti" olayının üstüne yazıp
--    bitmiş aboneliği yeniden açmasın diye son olayın zamanı tutulur.
alter table public.entitlements add column if not exists last_event_ms bigint not null default 0;

-- 2) Giriş yapmamış (anon) kimse bu yardımcı fonksiyonları çağıramasın
revoke all on function public.has_active_subscription(uuid) from public, anon;
grant execute on function public.has_active_subscription(uuid) to authenticated, service_role;

-- 3) Kullanıcı verisinde ve hesapta tuhaf/çok büyük değerleri engelle
alter table public.accounts add constraint accounts_interests_len check (coalesce(array_length(interests, 1), 0) <= 20 and coalesce(char_length(array_to_string(interests, ',')), 0) <= 400);
alter table public.user_state add constraint user_state_is_object check (jsonb_typeof(data) = 'object');
