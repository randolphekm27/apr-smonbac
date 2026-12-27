-- Remet les explications d'origine des filières à la place des textes courts de 009.
-- Elles sont relues dans l'historique des migrations de la base (description et débouchés, dernière version en ligne).
-- Quatre filières n'en avaient jamais eu : elles sont écrites sur le même modèle.
do $do$
declare nd int; nb int; h text;
begin
  create temp table maj_src on commit drop as
    select version, ord, m[1] c, m[2] slug
    from supabase_migrations.schema_migrations,
      regexp_matches(array_to_string(statements, E'\n'), $r$update\s+(?:public\.)?filieres\s+set\s+((?:[^';]|'(?:[^']|'')*')*?)\s+where\s+slug\s*=\s*'([^']+)'$r$, 'gi') with ordinality z(m, ord)
    where version < '20261225';
  create temp table maj_d on commit drop as
    select distinct on (slug) slug, replace((regexp_match(c, $r$(?:^|,)\s*description\s*=\s*'((?:[^']|'')*)'$r$))[1], '''''', '''') t
    from maj_src where c ~ $r$(?:^|,)\s*description\s*=\s*'$r$ order by slug, version desc, ord desc;
  create temp table maj_b on commit drop as
    select distinct on (slug) slug, replace((regexp_match(c, $r$(?:^|,)\s*debouches\s*=\s*'((?:[^']|'')*)'$r$))[1], '''''', '''') t
    from maj_src where c ~ $r$(?:^|,)\s*debouches\s*=\s*'$r$ order by slug, version desc, ord desc;
  -- Les débouchés relus doivent être exactement ceux qui étaient en ligne avant 009.
  select md5(string_agg(slug || md5(t), '|' order by (slug || md5(t)) collate "C")) into h from maj_b join public.filieres using (slug);
  if h is distinct from 'dbf62e14345337379fe2e5658d02e6fb' then raise exception 'débouchés différents : %', h; end if;
  update public.filieres f set description = replace(d.t, '''', '’') from maj_d d where d.slug = f.slug and length(d.t) > 300;
  get diagnostics nd = row_count;
  update public.filieres f set debouches = replace(replace(replace(b.t, '**', ''), '''', '’'), 'ce que tu sais, cette filière te donne', 'ce que tu sais. Elle te donne') from maj_b b where b.slug = f.slug and length(b.t) > 300;
  get diagnostics nb = row_count;
  if nd <> 214 or nb <> 214 then raise exception 'compte % %', nd, nb; end if;
  update public.filieres f set description = v.t from (values
('anglais-adjarra', 'La filière d’Anglais de la FLASH-Adjarra est une licence proposée par la Faculté des Lettres, Arts et Sciences Humaines d’Adjarra, rattachée à l’UAC, qui forme à la maîtrise de la langue anglaise et à la connaissance des pays qui la parlent. Tu y travailles l’écrit, l’oral, la grammaire et la traduction, et tu découvres la culture des pays anglophones. La même licence existe à la FLLAC, à Calavi. L’avantage d’Adjarra, c’est sa position près de Porto-Novo et de la frontière du Nigeria : elle évite un long trajet aux étudiants de la région, et l’anglais s’y pratique dans la vie de tous les jours, au marché comme dans les affaires. Elle prépare surtout à l’interprétariat, au tourisme et à l’enseignement.'),
('genie-energetique-energies-renouvelables', 'La filière de Génie Énergétique, option Énergies Renouvelables et Systèmes Énergétiques, est une formation proposée par l’INSTI, rattaché à l’UNSTIM, qui forme des techniciens capables de produire de l’énergie avec ce qui ne s’épuise pas : le soleil, le vent, l’eau ou les déchets végétaux. Tu y apprends à calculer les besoins d’une maison, d’une école ou d’un village, à choisir les panneaux et les batteries, à les installer, puis à les entretenir. Un système énergétique, c’est tout cet ensemble : ce qui produit le courant, ce qui le stocke et ce qui le distribue. L’orientation est technique, tournée vers le terrain, et non vers l’enseignement. L’autre option de la même filière est consacrée au froid et à la climatisation.'),
('genie-energetique-froid-et-climatisation', 'La filière de Génie Énergétique, option Froid et Climatisation, est une formation proposée par l’INSTI, rattaché à l’UNSTIM, qui forme des techniciens du froid : climatiseurs, chambres froides, réfrigérateurs industriels. Contrairement à ce qu’on croit, un climatiseur ne fabrique pas du froid : il prend la chaleur d’une pièce et la rejette dehors. Tu y apprends comment se fait ce transport de chaleur, comment calculer la puissance qu’il faut pour un bureau ou un hôtel, puis comment installer et dépanner l’équipement sans gaspiller d’électricité. Ce métier sert aussi à conserver le poisson, les vaccins et les médicaments. À ne pas confondre avec le Froid et Climatisation de l’ENSET, qui prépare à devenir professeur.'),
('hydrologie-quantitative-et-gestion-integree-des-ressources', 'La filière d’Hydrologie quantitative et Gestion intégrée des Ressources est une licence proposée par l’INE (Institut National de l’Eau), rattaché à l’UAC, qui forme à la mesure et au partage de l’eau. « Quantitative » veut dire que l’on s’intéresse aux quantités : combien il pleut, combien d’eau passe dans un fleuve, combien il en reste sous la terre. « Gestion intégrée » veut dire que l’on partage cette eau entre tous ceux qui en ont besoin, les familles, les agriculteurs, les usines et la nature, sans en oublier un. Tu y apprends à mesurer, à calculer et à prévoir, pour éviter une pénurie ou préparer une crue. On y fait donc plus de calcul que dans les autres filières de l’INE.')
  ) v(slug, t) where v.slug = f.slug;
  get diagnostics nd = row_count;
  if nd <> 4 then raise exception 'quatre fiches : %', nd; end if;
end $do$;
