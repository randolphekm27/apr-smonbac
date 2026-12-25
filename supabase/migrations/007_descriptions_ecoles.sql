-- Les descriptions des quatre filières rattachées à une autre école (006) citaient l'ancienne.
update public.filieres f set description = replace(f.description, v.ancien, v.nouveau)
from (values
  ('gestion-des-ressources-humaines-2', 'l''ENSPD (École Nationale de Statistique, de Planification et de Démographie)', 'l''IUT (Institut Universitaire de Technologie)'),
  ('gestion-financiere-et-comptable', 'l''EPA (École du Patrimoine Africain)', 'l''ENEAM (École Nationale d''Économie Appliquée et de Management)'),
  ('productions-et-sante-animales', 'par l''EGR,', 'par l''EGESE (École de Gestion et d''Exploitation des Systèmes d''Élevage),'),
  ('sciences-politiques-et-relations-internationales', 'la FLASH (Faculté des Lettres, Arts et Sciences Humaines)', 'la FDSP (Faculté de Droit et Sciences Politiques)')
) as v(slug, ancien, nouveau)
where f.slug = v.slug;

update public.filieres set description = replace(description, 'Même si elle est portée par une école tournée vers le patrimoine culturel, cette filière forme en réalité à un métier transversal', 'Cette filière forme à un métier transversal')
where slug = 'gestion-financiere-et-comptable';
