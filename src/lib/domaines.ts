import {
  Atom, Cpu, Dumbbell, HardHat, HeartPulse, Languages, Leaf, LucideIcon, Scale, Sprout, TrendingUp, Users,
} from 'lucide-react';
import { normalize } from './text';

export type DomaineEtude =
  | 'sante' | 'numerique' | 'ingenierie' | 'agriculture' | 'economie' | 'droit'
  | 'langues' | 'humaines' | 'sciences' | 'environnement' | 'sport';

export const DOMAINES_ETUDE: Record<DomaineEtude, { label: string; icon: LucideIcon; tone: string }> = {
  sante: { label: 'Santé', icon: HeartPulse, tone: 'corail' },
  numerique: { label: 'Informatique et numérique', icon: Cpu, tone: 'indigo' },
  ingenierie: { label: 'Génie et technique', icon: HardHat, tone: 'safran' },
  agriculture: { label: 'Agriculture et alimentation', icon: Sprout, tone: 'emeraude' },
  economie: { label: 'Économie et gestion', icon: TrendingUp, tone: 'indigo' },
  droit: { label: 'Droit et administration', icon: Scale, tone: 'nuit' },
  langues: { label: 'Langues, arts et médias', icon: Languages, tone: 'corail' },
  humaines: { label: 'Sciences humaines et éducation', icon: Users, tone: 'safran' },
  sciences: { label: 'Sciences', icon: Atom, tone: 'nuit' },
  environnement: { label: 'Eau, énergie et environnement', icon: Leaf, tone: 'emeraude' },
  sport: { label: 'Sport et animation', icon: Dumbbell, tone: 'corail' },
};

// La base n'a pas de colonne « domaine » : on le déduit du nom. La première règle qui correspond gagne.
const RULES: [DomaineEtude, RegExp][] = [
  ['economie', /micro assurance|hotellerie/],
  ['numerique', /telecom/],
  ['droit', /assistanat/],
  ['sciences', /classe preparatoire scientifique/],
  ['economie', /ingenierie financiere|marketing|commerc|ressources humaines|assurance|relations publiques/],
  ['droit', /relations? internationales?|science politique|\bjuri/],
  ['numerique', /\bweb\b|digital|infographie|chef projet|images numeriques/],
  ['ingenierie', /topograph|\bbtp\b|travaux publics|procedes|industriel/],
  ['sport', /sporti|recreolog/],
  ['langues', /allemand|anglais|espagnol|francais|lettres|langue|langage|chinois|arabe|islamique|journalis|audiovisuel|cinema|\barts\b|musi|culturel|design|theatre|litterature|musicolog|linguisti|\bcommunication|audio visuel|realisation|montage|livre|image et|presse/],
  ['agriculture', /veterinaire|animale?s?\b|vegetale|aquacultur|forest|\bforets|horticult|agric|agro|semenc|alimentaires?\b|bio-ressources|rurales|sociologie rurale/],
  ['sante', /medec|sante|infirm|obstet|pharma|kinesi|biomed|funer|funeb|thanato|dietet|assistance sociale|medicale/],
  ['environnement', /environnement|energ|\beau\b|hydro|hydraul|climatiques|au climat|cadre de vie|ressources naturelles|espaces urbains/],
  ['sciences', /classes preparatoires|mathematiques|physique|vie et de la terre|biolog|biotech/],
  ['numerique', /informatique|logiciel|reseaux|multimedia|internet|intelligence artificielle|telecom/],
  ['ingenierie', /genie|mecani|metrolog|qualite|electr|froid|architect|equipements|maintenance|ecole centrale|ingenieur|geomatique/],
  ['economie', /econom|econometr|gestion|financ|compta|banque|assurance|marketing|commerc|statisti|entrepren|planification|negoce|management|affaires|transport|tourisme|hotel|marches publics|monetique|fiscal|actuari/],
  ['droit', /droit|politique|administration|secretariat|documentaire/],
  ['humaines', /histoire|philo|psycho|socio|geograph|education|andragog|genre|population|demograph|developpement/],
];

export function domaineDe(nom: string): DomaineEtude {
  const n = normalize(nom);
  return RULES.find(([, re]) => re.test(n))?.[0] ?? 'humaines';
}

// « Institut … en Informatique (IFRI) » → « IFRI »
export function sigle(nom?: string | null): string {
  const inside = /\(([^()]+)\)\s*$/.exec(nom || '')?.[1];
  return inside && inside.length <= 16 ? inside : nom || '';
}
const SIGLES: Record<string, string> = { 'ecoles-inter-etats': 'Inter-États', 'seme-city': 'Sèmè City' };
export const sigleUniversite = (slug: string) => SIGLES[slug] ?? slug.toUpperCase();
