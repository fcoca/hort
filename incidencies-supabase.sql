-- Taula d'incidències pròpies (cada usuari només veu les seves). Executa-ho al SQL Editor de Supabase.
-- Cal activar: Authentication > Sign In / Providers > "Allow anonymous sign-ins".
create table if not exists public.incidencies (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  titol text not null check (char_length(titol) between 1 and 120),
  descripcio text check (descripcio is null or char_length(descripcio) <= 2000),
  tipus_plaga text check (tipus_plaga is null or char_length(tipus_plaga) <= 80),
  cultiu_afectat text check (cultiu_afectat is null or char_length(cultiu_afectat) <= 80),
  url_foto text check (url_foto is null or char_length(url_foto) <= 500),
  latitud double precision check (latitud is null or latitud between -90 and 90),
  longitud double precision check (longitud is null or longitud between -180 and 180),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade
);
create index if not exists incidencies_user_created_idx on public.incidencies (user_id, created_at desc);
alter table public.incidencies enable row level security;
revoke all on public.incidencies from anon;
grant select, insert, update, delete on public.incidencies to authenticated;
create policy incidencies_select_own on public.incidencies for select to authenticated using ((select auth.uid()) = user_id);
create policy incidencies_insert_own on public.incidencies for insert to authenticated with check ((select auth.uid()) = user_id);
create policy incidencies_update_own on public.incidencies for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy incidencies_delete_own on public.incidencies for delete to authenticated using ((select auth.uid()) = user_id);
