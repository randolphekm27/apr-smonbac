-- ============================================================
-- SÉCURITÉ
-- 1. La migration 001 laissait n'importe quel visiteur ajouter des universités,
--    écoles et filières (politiques « TEMPORAIRES »). On les retire.
--    Pour réimporter des données, utiliser l'éditeur SQL ou la clé service_role.
-- 2. Les tables avis et temoignages n'avaient aucune protection d'accès.
-- ============================================================

DROP POLICY IF EXISTS "Autoriser insertion universites" ON universites;
DROP POLICY IF EXISTS "Autoriser insertion ecoles" ON ecoles;
DROP POLICY IF EXISTS "Autoriser insertion filieres" ON filieres;

ALTER TABLE avis ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Avis approuves visibles" ON avis;
CREATE POLICY "Avis approuves visibles" ON avis FOR SELECT USING (statut = 'approuve');

ALTER TABLE temoignages ENABLE ROW LEVEL SECURITY;
DROP POLICY IF EXISTS "Temoignages visibles" ON temoignages;
CREATE POLICY "Temoignages visibles" ON temoignages FOR SELECT USING (true);
