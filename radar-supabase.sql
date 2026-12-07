-- =====================================================================
--  RADAR COMUNITARI · El meu hort
--  Servidor gratuït amb Supabase (https://supabase.com)
--
--  Com s'executa: Supabase -> SQL Editor -> New query -> enganxa
--  aquest text sencer -> Run. Es pot executar més d'una vegada.
-- =====================================================================

-- 1) Taula d'avisos.
--    És anònima: no guarda cap nom, identificador de persona ni de
--    dispositiu, ni ubicació exacta. Només comarca, tipus, plaga o
--    cultiu, intensitat i data.
create table if not exists public.reports (
  id          bigint generated always as identity primary key,
  created_at  timestamptz not null default now(),
  kind        text     not null check (kind in ('plaga','collita')),
  comarca     text     not null check (comarca in (
    'Alt Camp',
    'Alt Empordà',
    'Alt Penedès',
    'Alt Urgell',
    'Alta Ribagorça',
    'Anoia',
    'Aran',
    'Bages',
    'Baix Camp',
    'Baix Ebre',
    'Baix Empordà',
    'Baix Llobregat',
    'Baix Penedès',
    'Barcelonès',
    'Berguedà',
    'Cerdanya',
    'Conca de Barberà',
    'Garraf',
    'Garrigues',
    'Garrotxa',
    'Gironès',
    'Maresme',
    'Moianès',
    'Montsià',
    'Noguera',
    'Osona',
    'Pallars Jussà',
    'Pallars Sobirà',
    'Pla d’Urgell',
    'Pla de l’Estany',
    'Priorat',
    'Ribera d’Ebre',
    'Ripollès',
    'Segarra',
    'Segrià',
    'Selva',
    'Solsonès',
    'Tarragonès',
    'Terra Alta',
    'Urgell',
    'Vallès Occidental',
    'Vallès Oriental'
  )),
  crop        text     check (crop is null or char_length(crop) between 2 and 40),
  pest        text     check (pest is null or char_length(pest) between 2 and 60),
  sev         smallint check (sev is null or sev between 0 and 2),
  obs_date    date     not null,
  check ((kind = 'plaga' and pest is not null) or (kind = 'collita' and crop is not null))
);
create index if not exists reports_lookup_idx on public.reports (kind, comarca, created_at);

-- 2) Proteccions bàsiques contra abusos (no substitueixen la moderació).
--    Cal security definer: el trigger compta files interns i l'usuari anònim
--    no té permís de lectura sobre la taula.
create or replace function public.reports_guard() returns trigger
language plpgsql security definer set search_path = '' as $$
begin
  -- la data observada ha de ser recent
  if new.obs_date < current_date - 10 or new.obs_date > current_date + 1 then
    raise exception 'data fora de rang';
  end if;
  -- màxim 60 avisos per minut en total
  if (select count(*) from public.reports where created_at > now() - interval '1 minute') >= 60 then
    raise exception 'massa avisos, torna-ho a provar més tard';
  end if;
  -- màxim 40 avisos per hora de la mateixa cosa a la mateixa comarca
  if (select count(*) from public.reports
        where created_at > now() - interval '1 hour'
          and kind = new.kind and comarca = new.comarca
          and coalesce(pest, crop) = coalesce(new.pest, new.crop)) >= 40 then
    raise exception 'límit per hora assolit';
  end if;
  return new;
end $$;

drop trigger if exists reports_guard on public.reports;
create trigger reports_guard before insert on public.reports
  for each row execute function public.reports_guard();

-- 3) Seguretat: tothom pot ENVIAR un avís, però ningú pot LLEGIR la taula
--    directament. Només es pot consultar el resum agregat del punt 4.
alter table public.reports enable row level security;
drop policy if exists "avisos anonims" on public.reports;
create policy "avisos anonims" on public.reports
  for insert to anon, authenticated with check (true);
revoke all on public.reports from anon, authenticated;
grant insert on public.reports to anon, authenticated;
-- la columna id és identity: cal permís sobre la seqüència per a enviar avisos
grant usage on sequence public.reports_id_seq to anon, authenticated;

-- 4) Resum agregat que llegeix l'app.
--    Les plagues només es mostren quan hi ha 3 avisos o més a la mateixa
--    comarca (protegeix la privadesa i redueix els falsos avisos).
create or replace function public.radar(p_comarca text default null, p_days int default 14)
returns table (kind text, comarca text, item text, n bigint, sev_max smallint,
               first_date date, last_date date)
language sql stable security definer set search_path = '' as $$
  select r.kind, r.comarca, coalesce(r.pest, r.crop) as item, count(*)::bigint,
         max(r.sev)::smallint, min(r.obs_date), max(r.obs_date)
  from public.reports r
  where r.created_at > now() - make_interval(days => greatest(1, least(p_days, 400)))
    and (p_comarca is null or r.comarca = p_comarca)
  group by r.kind, r.comarca, coalesce(r.pest, r.crop)
  having r.kind = 'collita' or count(*) >= 3
$$;
revoke all on function public.radar(text, int) from public;
grant execute on function public.radar(text, int) to anon, authenticated;

-- 5) (Opcional) Esborrar avisos de més d'un any. Cal activar l'extensió
--    pg_cron a Supabase (Database -> Extensions). Si no, es pot ignorar.
-- select cron.schedule('neteja-radar', '0 4 * * 0',
--   $$delete from public.reports where created_at < now() - interval '400 days'$$);
