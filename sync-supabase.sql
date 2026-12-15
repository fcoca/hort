-- Sincronització privada d'El meu hort (fase 5: accés anònim + codi de recuperació)
create table if not exists public.garden_sync (
  user_id uuid primary key references auth.users(id) on delete cascade,
  payload jsonb not null,
  recovery_hash text,
  updated_at timestamptz not null default now(),
  constraint garden_sync_payload_size check (pg_column_size(payload) < 4500000)
);

-- Actualitza també una taula garden_sync creada en una fase anterior.
alter table public.garden_sync add column if not exists recovery_hash text;
create unique index if not exists garden_sync_recovery_hash_uidx
  on public.garden_sync (recovery_hash)
  where recovery_hash is not null;

alter table public.garden_sync enable row level security;
revoke all on public.garden_sync from anon;
grant select, insert, update on public.garden_sync to authenticated;

drop policy if exists "garden_sync_select_own" on public.garden_sync;
create policy "garden_sync_select_own" on public.garden_sync
  for select to authenticated using (auth.uid() = user_id);

drop policy if exists "garden_sync_insert_own" on public.garden_sync;
create policy "garden_sync_insert_own" on public.garden_sync
  for insert to authenticated with check (auth.uid() = user_id);

drop policy if exists "garden_sync_update_own" on public.garden_sync;
create policy "garden_sync_update_own" on public.garden_sync
  for update to authenticated using (auth.uid() = user_id)
  with check (auth.uid() = user_id);

comment on table public.garden_sync is
  'Còpia privada de les dades de El meu hort; cada usuari només pot llegir i modificar la seva fila.';
comment on column public.garden_sync.recovery_hash is
  'Hash SHA-256 d’un codi secret de recuperació; mai no s’hi desa el codi en clar.';
