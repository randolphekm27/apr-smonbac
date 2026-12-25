import { supabase } from './supabase';

// Ces listes sont reprises à l'identique dans supabase/migrations/004_projets.sql.
export const DOMAINES = {
  numerique: 'Numérique',
  agriculture: 'Agriculture et alimentation',
  sante: 'Santé et bien-être',
  education: 'Éducation',
  environnement: 'Énergie et environnement',
  culture: 'Culture, art et médias',
  commerce: 'Commerce et services',
  social: 'Vie locale et solidarité',
} as const;

export const ETAPES = {
  idee: 'Idée',
  en_cours: 'En cours',
  realise: 'Réalisé',
} as const;

export const BESOINS = {
  equipe: 'Des équipiers',
  mentor: 'Un mentor',
  financement: 'Un financement',
  materiel: 'Du matériel ou un local',
  avis: 'Des avis',
} as const;

export type Domaine = keyof typeof DOMAINES;
export type Etape = keyof typeof ETAPES;
export type Besoin = keyof typeof BESOINS;

export interface Project {
  id: string;
  titre: string;
  resume: string;
  description: string;
  domaine: Domaine;
  etape: Etape;
  besoins: Besoin[];
  auteur_nom: string;
  auteur_parcours: string | null;
  ville: string | null;
  lien: string | null;
  contact: string | null;
  created_at: string;
}
export type NewProject = Omit<Project, 'id' | 'created_at'>;

const COLUMNS =
  'id, titre, resume, description, domaine, etape, besoins, auteur_nom, auteur_parcours, ville, lien, contact, created_at';

export async function loadProjects(limit = 200): Promise<Project[]> {
  const { data, error } = await supabase
    .from('projets')
    .select(COLUMNS)
    .order('created_at', { ascending: false })
    .limit(limit);
  if (error) throw error;
  return (data || []) as Project[];
}

export async function loadProject(id: string): Promise<Project | null> {
  if (!/^[0-9a-f-]{36}$/i.test(id)) return null;
  const { data, error } = await supabase.from('projets').select(COLUMNS).eq('id', id).maybeSingle();
  if (error) throw error;
  return data as Project | null;
}

// Pas de .select() ici : un projet en attente de relecture n'est pas lisible publiquement.
export async function submitProject(project: NewProject) {
  const { error } = await supabase.from('projets').insert(project);
  if (error) throw error;
}
