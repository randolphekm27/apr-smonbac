-- ============================================================
-- SÉCURITÉ
-- 1. La migration 001 laissait n'importe quel visiteur ajouter des universités,
--    écoles et filières (politiques « TEMPORAIRES »). On les retire.
--    Pour réimporter des données : éditeur SQL ou clé service_role.
-- 2. Protège avis et temoignages sur une base neuve. Sur la base en ligne, ces
--    règles existent déjà : elles sont laissées telles quelles.
-- ============================================================

DROP POLICY IF EXISTS "Autoriser insertion universites" ON universites;
DROP POLICY IF EXISTS "Autoriser insertion ecoles" ON ecoles;
DROP POLICY IF EXISTS "Autoriser insertion filieres" ON filieres;

ALTER TABLE avis ENABLE ROW LEVEL SECURITY;
ALTER TABLE temoignages ENABLE ROW LEVEL SECURITY;

DO $$ BEGIN
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname = 'public' AND tablename = 'avis' AND cmd = 'SELECT') THEN
    CREATE POLICY "Lecture publique des avis approuvés" ON avis FOR SELECT USING (statut = 'approuve');
  END IF;
  IF NOT EXISTS (SELECT 1 FROM pg_policies WHERE schemaname = 'public' AND tablename = 'temoignages' AND cmd = 'SELECT') THEN
    CREATE POLICY "Lecture publique des témoignages" ON temoignages FOR SELECT USING (true);
  END IF;
END $$;
