-- ============================================================
-- PARTAGE DE PROJETS
-- Tout le monde peut proposer un projet sans compte. Il n'apparaît sur le site
-- qu'après relecture : dans Supabase > Table Editor > projets, passer « statut »
-- de « en_attente » à « publie » (ou « refuse »).
-- ============================================================

CREATE TABLE IF NOT EXISTS projets (
  id              UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  titre           TEXT NOT NULL CHECK (char_length(titre) BETWEEN 4 AND 90),
  resume          TEXT NOT NULL CHECK (char_length(resume) BETWEEN 20 AND 200),
  description     TEXT NOT NULL CHECK (char_length(description) BETWEEN 40 AND 4000),
  domaine         TEXT NOT NULL CHECK (domaine IN
                    ('numerique','agriculture','sante','education','environnement','culture','commerce','social')),
  etape           TEXT NOT NULL CHECK (etape IN ('idee','en_cours','realise')),
  besoins         TEXT[] NOT NULL DEFAULT '{}'
                    CHECK (besoins <@ ARRAY['equipe','mentor','financement','materiel','avis']),
  auteur_nom      TEXT NOT NULL CHECK (char_length(auteur_nom) BETWEEN 2 AND 60),
  auteur_parcours TEXT CHECK (char_length(auteur_parcours) <= 120),
  ville           TEXT CHECK (char_length(ville) <= 60),
  lien            TEXT CHECK (lien ~* '^https?://' AND char_length(lien) <= 300),
  contact         TEXT CHECK (char_length(contact) <= 120),
  statut          TEXT NOT NULL DEFAULT 'en_attente' CHECK (statut IN ('en_attente','publie','refuse')),
  created_at      TIMESTAMPTZ NOT NULL DEFAULT now()
);

CREATE INDEX IF NOT EXISTS idx_projets_publies ON projets (created_at DESC) WHERE statut = 'publie';

ALTER TABLE projets ENABLE ROW LEVEL SECURITY;

DROP POLICY IF EXISTS "Projets publies visibles" ON projets;
CREATE POLICY "Projets publies visibles" ON projets
  FOR SELECT TO anon, authenticated USING (statut = 'publie');

DROP POLICY IF EXISTS "Proposer un projet" ON projets;
CREATE POLICY "Proposer un projet" ON projets
  FOR INSERT TO anon, authenticated WITH CHECK (statut = 'en_attente');

-- Un visiteur ne peut ni choisir le statut, ni modifier, ni supprimer.
REVOKE ALL ON projets FROM anon, authenticated;
GRANT SELECT ON projets TO anon, authenticated;
GRANT INSERT (titre, resume, description, domaine, etape, besoins,
              auteur_nom, auteur_parcours, ville, lien, contact)
  ON projets TO anon, authenticated;
