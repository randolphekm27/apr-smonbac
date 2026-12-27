import { useEffect, useState } from 'react';
import { supabase } from './supabase';
import { Major, School, University } from '../types';
import { DomaineEtude, domaineDe } from './domaines';
import { normalize } from './text';

export type Async<T> = { status: 'loading' | 'error' | 'ready'; data?: T; retry: () => void };

export function useAsync<T>(load: () => Promise<T>, deps: unknown[]): Async<T> {
  const [attempt, setAttempt] = useState(0);
  const [state, setState] = useState<{ status: Async<T>['status']; data?: T }>({ status: 'loading' });
  useEffect(() => {
    let active = true;
    setState({ status: 'loading' });
    load().then(
      (data) => active && setState({ status: 'ready', data }),
      (err) => {
        console.error(err);
        if (active) setState({ status: 'error' });
      },
    );
    return () => { active = false; };
    // eslint-disable-next-line react-hooks/exhaustive-deps
  }, [...deps, attempt]);
  return { ...state, retry: () => setAttempt((n) => n + 1) };
}

// Garde le résultat pour la visite ; un échec n'est pas gardé, pour pouvoir réessayer.
function once<T>(load: () => Promise<T>) {
  let pending: Promise<T> | undefined;
  return () => {
    pending ??= load().catch((e) => { pending = undefined; throw e; });
    return pending;
  };
}

const one = <T,>(rel: T | T[] | null | undefined): T | undefined => (Array.isArray(rel) ? rel[0] : rel ?? undefined);

export type MajorSummary = Pick<Major, 'slug' | 'nom' | 'mode_entree' | 'duree_etudes' | 'bourse' | 'aide_fpp' | 'accroche'> & {
  bacs: string[];
  domaine: DomaineEtude;
  school?: Pick<School, 'slug' | 'nom'>;
  university?: Pick<University, 'slug' | 'nom'>;
};

// ~220 lignes légères : chargées une fois, puis filtrées sur l'appareil.
export const loadMajors = once(async (): Promise<MajorSummary[]> => {
  const { data, error } = await supabase
    .from('filieres')
    .select('slug, nom, accroche, mode_entree, duree_etudes, bourse, aide_fpp, bac_recommande, ecoles(slug, nom, universites(slug, nom))')
    .order('nom');
  if (error) throw error;
  return (data || []).map((row: any) => {
    const school = one<any>(row.ecoles);
    return {
      slug: row.slug,
      nom: row.nom,
      accroche: row.accroche,
      mode_entree: row.mode_entree,
      duree_etudes: row.duree_etudes,
      bourse: row.bourse,
      aide_fpp: row.aide_fpp,
      domaine: domaineDe(row.nom),
      bacs: bacGroups(Array.isArray(row.bac_recommande) ? row.bac_recommande : []),
      school: school && { slug: school.slug, nom: school.nom },
      university: one<any>(school?.universites),
    };
  });
});

const SERIES = ['A1', 'A2', 'B', 'C', 'D', 'E', 'EA', 'F1', 'F2', 'F3', 'F4', 'G1', 'G2', 'G3'];
export const BACS = [...SERIES, 'DEAT (agricole)', 'DT et autres bacs techniques'];

// Le guide écrit les séries de dizaines de façons (« DEAT/PV », « G(1) », « toutes séries confondues »…).
// On les ramène à une liste courte pour le filtre ; la fiche garde le texte d'origine.
export function bacGroups(raw: string[]): string[] {
  const groups = raw.flatMap((value) => {
    const v = normalize(value).toUpperCase().replace(/[()]/g, '');
    if (v.includes('TOUTES SERIES')) return BACS;
    if (SERIES.includes(v)) return [v];
    if (/^[AFG]$/.test(v)) return SERIES.filter((s) => s.startsWith(v) && s.length === 2);
    if (/DEAT|AQUACULTURE|EQUIPEMENT RURAL|^AER$/.test(v)) return [BACS[SERIES.length]];
    return [BACS[SERIES.length + 1]];
  });
  return [...new Set(groups)];
}

export const loadUniversities = once(async (): Promise<University[]> => {
  const { data, error } = await supabase.from('universites').select('*').order('nom');
  if (error) throw error;
  return data || [];
});

type SchoolMajor = Pick<Major, 'slug' | 'nom' | 'duree_etudes' | 'mode_entree' | 'bourse' | 'accroche'>;
export type SchoolRow = School & { filieres: SchoolMajor[] };

export async function loadUniversity(slug: string): Promise<{ university: University; schools: SchoolRow[] } | null> {
  const { data: university, error } = await supabase.from('universites').select('*').eq('slug', slug).maybeSingle();
  if (error) throw error;
  if (!university) return null;
  const { data: schools, error: schoolsError } = await supabase
    .from('ecoles')
    .select('*, filieres(slug, nom, accroche, duree_etudes, mode_entree, bourse)')
    .eq('universite_id', university.id)
    .order('nom');
  if (schoolsError) throw schoolsError;
  return { university, schools: schools || [] };
}

export async function loadSchool(slug: string) {
  const { data, error } = await supabase
    .from('ecoles')
    .select('*, filieres(slug, nom, accroche, duree_etudes, mode_entree, bourse), universites(nom, slug, ville)')
    .eq('slug', slug)
    .maybeSingle();
  if (error) throw error;
  if (!data) return null;
  return { school: data as SchoolRow, university: one<{ nom: string; slug: string; ville?: string | null }>(data.universites) };
}

export async function loadMajor(slug: string) {
  const { data, error } = await supabase
    .from('filieres')
    .select('*, ecoles(slug, nom, theme_color, ville, universites(nom, slug, ville))')
    .eq('slug', slug)
    .maybeSingle();
  if (error) throw error;
  if (!data) return null;
  const school = one<any>(data.ecoles);
  return {
    major: data as Major,
    school: school as Pick<School, 'slug' | 'nom' | 'theme_color'> & { ville?: string | null } | undefined,
    university: one<{ nom: string; slug: string; ville?: string | null }>(school?.universites),
  };
}

export function matches(query: string, ...fields: (string | null | undefined)[]) {
  const haystack = normalize(fields.filter(Boolean).join(' '));
  return normalize(query).split(/\s+/).every((word) => haystack.includes(word));
}

export const plural = (n: number, word: string) => `${n.toLocaleString('fr-FR')} ${word}${n > 1 ? 's' : ''}`;
