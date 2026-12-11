-- Army-Plattform, Erweiterung 5: Wach-Abfrage schreibt in eine Tabelle
-- Einmal ausführen: Supabase → SQL Editor → alles einfügen → Run (nach 004_wach.sql).
-- Grund: Am 11.12.2026 wurde das Projekt trotz erfolgreicher Wach-Abfrage pausiert.
-- Supabase zählt nur echte Datenbank-Arbeit. wach() schreibt darum neu bei jedem Aufruf
-- die Uhrzeit in eine Tabelle (eine einzige Zeile, keine Personendaten).
create table if not exists public.wach_log (
  id int primary key default 1 check (id = 1),
  zuletzt timestamptz not null default now()
);
alter table public.wach_log enable row level security;   -- keine Regeln: nur wach() kommt hinein
revoke all on public.wach_log from anon, authenticated;

create or replace function public.wach() returns text
language plpgsql volatile security definer set search_path = public as $$
begin
  insert into public.wach_log (id, zuletzt) values (1, now())
    on conflict (id) do update set zuletzt = excluded.zuletzt;
  return 'geschrieben';
end $$;

revoke execute on function public.wach() from public;
grant execute on function public.wach() to anon, authenticated;
