-- Remet le programme et les compétences détaillés d'origine, relus dans l'historique de la base.
-- Les phrases passe-partout ajoutées ensuite (« programme_resume || ' … ' ») ne sont pas reprises.
do $do$
declare n int; col text;
begin
  create temp table maj_src on commit drop as
    select version, ord, m[1] c, m[2] slug
    from supabase_migrations.schema_migrations,
      regexp_matches(array_to_string(statements, E'\n'), $r$update\s+(?:public\.)?filieres\s+set\s+((?:[^';]|'(?:[^']|'')*')*?)\s+where\s+slug\s*=\s*'([^']+)'$r$, 'gi') with ordinality z(m, ord)
    where version < '20261225';
  foreach col in array array['programme_resume', 'competences_visees'] loop
    execute format($q$
      update public.filieres f set %1$I = replace(d.t, '''', '’')
      from (select distinct on (slug) slug, replace((regexp_match(c, %2$L))[1], '''''', '''') t
            from maj_src where c ~ %2$L order by slug, version desc, ord desc) d
      where d.slug = f.slug and length(d.t) > 300$q$, col, '(?:^|,)\s*' || col || '\s*=\s*''((?:[^'']|'''')*)''');
    get diagnostics n = row_count;
    if n <> 214 then raise exception '% : %', col, n; end if;
  end loop;
end $do$;
