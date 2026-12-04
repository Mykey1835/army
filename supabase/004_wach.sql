-- Army-Plattform, Erweiterung 4: Wach-Abfrage
-- Einmal ausführen: Supabase → SQL Editor → alles einfügen → Run (nach 003_palf.sql).
-- GitHub ruft wach() zweimal pro Woche auf (.github/workflows/wach.yml), damit Supabase
-- das Gratis-Projekt nicht pausiert. Die Funktion liest keine Tabelle und gibt nur «ok» zurück.
create function public.wach() returns text
language sql stable set search_path = public as $$ select 'ok'::text $$;

revoke execute on function public.wach() from public;
grant execute on function public.wach() to anon, authenticated;
