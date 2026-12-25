-- Remet les quotas en accord avec le Guide d'information universitaire 2025-2026 (pages 17 à 63).
-- Dans la base, les valeurs de plusieurs lignes voisines avaient été décalées.

-- Nouvelle école : « Productions et santé animales » en dépend (page 63).
insert into public.ecoles (universite_id, slug, nom, description)
select id, 'ecole-de-gestion-et-dexploitation-des-systemes-delevage-egese', 'École de Gestion et d''Exploitation des Systèmes d''Élevage (EGESE)', 'École de l''Université Nationale d''Agriculture consacrée à l''élevage.'
from public.universites where slug = 'una' on conflict do nothing;

-- Filières du guide absentes de la base.
insert into public.filieres (ecole_id, slug, nom, description, mode_entree, bac_recommande, debouches)
select e.id, v.slug, v.nom, v.description, 'Classement', v.bac::jsonb, v.debouches
from (values
  ('%(FLASH-Adjarra)', 'anglais-adjarra', 'Anglais', 'Licence d''anglais proposée par la FLASH-Adjarra. Elle mène à l''interprétariat, au tourisme et à l''enseignement.', '["A1","A2","B","C","D","DEAT","DT/STI"]', E'### Interprétariat\n### Tourisme\n### Enseignement'),
  ('%(INE)', 'hydrologie-quantitative-et-gestion-integree-des-ressources', 'Hydrologie quantitative et Gestion intégrée des Ressources', 'Formation de l''Institut National de l''Eau sur l''hydrologie et la gestion des ressources en eau.', '["C","D"]', E'### Hydrologue\n### Chimiste des eaux\n### Contrôle de qualité de l''eau'),
  ('%(INSTI)', 'genie-energetique-energies-renouvelables', 'Génie Énergétique (Énergies Renouvelables et Systèmes Énergétiques)', 'Formation de l''INSTI en génie énergétique, option énergies renouvelables et systèmes énergétiques.', '["C","D","E","F2","F3","DT/Electrotech","DT/EAp"]', null),
  ('%(INSTI)', 'genie-energetique-froid-et-climatisation', 'Génie Énergétique (Froid et Climatisation)', 'Formation de l''INSTI en génie énergétique, option froid et climatisation.', '["C","D","E","F3","DT/Electrotech","DT/Froid et Climatisation"]', null)
) as v(ecole, slug, nom, description, bac, debouches)
join public.ecoles e on e.nom like v.ecole
on conflict do nothing;

-- Quotas, mode d'entrée et séries de bac ; les textes qui citent les places sont réécrits avec.
update public.filieres f set
  bourse = v.b, aide_fpp = v.a, mode_entree = v.m, bac_recommande = coalesce(v.bac::jsonb, f.bac_recommande),
  conditions_admission = case v.m when 'Concours' then 'L''entrée se fait par un concours d''entrée.' else 'L''entrée se fait par le classement national du bac (ta moyenne au bac, calculée avec les coefficients de ta série, détermine ton rang).' end
    || ' Cette année, ' || v.b || ' places boursières' || case when v.a > 0 then ' et ' || v.a || ' places « aide/FPP » (partiellement payantes)' else '' end
    || ' sont ouvertes sur cette filière ; au-delà, l''inscription se fait à titre payant.',
  cout_annuel_info = 'Selon ton classement : ' || v.b || ' places boursières (gratuité + allocation de l''État)' || case when v.a > 0 then ' et ' || v.a || ' places aide/FPP (scolarité partiellement prise en charge)' else '' end
    || '. Au-delà de ces quotas, l''inscription se fait à titre entièrement payant, selon le tarif fixé par l''établissement.'
from (values
  ('dynamique-de-population-et-planification-regionale', 14, 0, 'Classement', null),
  ('negoce-international', 7, 0, 'Classement', null),
  ('gestion-du-patrimoine-culturel', 33, 0, 'Classement', null),
  ('gestion-financiere-et-comptable', 20, 0, 'Classement', null),
  ('administration-des-finances', 69, 0, 'Classement', null),
  ('gestion-de-logistique', 11, 0, 'Classement', '["C","D","G2","G3"]'),
  ('gestion-des-ressources-humaines', 4, 0, 'Classement', '["B","C","D","G2","G3"]'),
  ('gestion-des-transports', 7, 0, 'Classement', '["C","D","G2","G3"]'),
  ('statistique-demographique-et-sociale', 31, 0, 'Concours', '["C","D"]'),
  ('statistique-economique-et-sectorielle', 22, 0, 'Concours', null),
  ('journalisme', 16, 0, 'Concours', '["A1","A2","B","C","D","G1","G2","G3"]'),
  ('metiers-de-laudiovisuel-et-du-multimedia', 20, 0, 'Concours', '["A1","A2","B","C","D","G1","G2","G3"]'),
  ('anglais-3', 141, 424, 'Classement', null),
  ('anglais', 82, 640, 'Classement', null),
  ('lettres-modernes', 88, 60, 'Classement', null),
  ('sciences-du-langage-et-de-la-communication', 82, 311, 'Classement', null),
  ('histoire-et-archeologie', 69, 151, 'Classement', null),
  ('psychologie-du-travail-et-des-organisations', 29, 0, 'Classement', '["A1","A2","B","C","D"]'),
  ('socio-anthropologie-2', 36, 649, 'Classement', null),
  ('classes-preparatoires-mathematiques-physique-chimie-et-sciences-de-lingenieur-mp', 81, 0, 'Classement', null),
  ('ecohydrologie-et-gestion-integree-des-ressources', 12, 0, 'Classement', null),
  ('hydrogeologie-et-gestion-integree-des-ressources', 20, 0, 'Classement', null),
  ('arts-dramatiques', 7, 0, 'Classement', null),
  ('gestion-des-entreprises', 8, 0, 'Classement', null),
  ('informatique-de-gestion', 59, 0, 'Classement', null),
  ('anglais-adjarra', 134, 667, 'Classement', null),
  ('hydrologie-quantitative-et-gestion-integree-des-ressources', 34, 0, 'Classement', null),
  ('genie-energetique-energies-renouvelables', 37, 0, 'Classement', null),
  ('genie-energetique-froid-et-climatisation', 30, 0, 'Classement', null)
) as v(slug, b, a, m, bac)
where f.slug = v.slug;

-- Filières rangées dans la mauvaise école (pages 23, 41, 48 et 63).
update public.filieres f set ecole_id = e.id
from (values
  ('gestion-financiere-et-comptable', 'ecole-nationale-deconomie-appliquee-et-de-management-eneam'),
  ('gestion-des-ressources-humaines-2', 'institut-universitaire-de-technologie-iut'),
  ('sciences-politiques-et-relations-internationales', 'faculte-de-droit-et-sciences-politiques-fdsp'),
  ('productions-et-sante-animales', 'ecole-de-gestion-et-dexploitation-des-systemes-delevage-egese')
) as v(filiere, ecole)
join public.ecoles e on e.slug = v.ecole
where f.slug = v.filiere;
