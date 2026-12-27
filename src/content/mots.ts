// Les mots de l'orientation, expliqués à quelqu'un qui les entend pour la première fois.
export const GROUPES = ['Les études', 'Les lieux', 'Entrer', 'Payer', 'Et après'] as const;
export type Mot = { mot: string; groupe: (typeof GROUPES)[number]; sens: string; exemple?: string };

const mots = {
  filiere: { mot: 'Filière', groupe: 'Les études', sens: 'Le sujet que tu étudies après le bac, avec un programme précis et un diplôme au bout.', exemple: 'Génie civil, anglais et pharmacie sont trois filières.' },
  licence: { mot: 'Licence', groupe: 'Les études', sens: 'Le premier diplôme de l’université. Il se prépare en trois ans après le bac.', exemple: 'On écrit aussi « bac + 3 ».' },
  master: { mot: 'Master', groupe: 'Les études', sens: 'Deux années de plus après la licence, pour devenir spécialiste. Certains métiers l’exigent.', exemple: 'Psychologue et magistrat demandent un master.' },
  doctorat: { mot: 'Doctorat', groupe: 'Les études', sens: 'Le plus haut diplôme. Après le master, on mène sa propre recherche pendant trois ans ou plus.' },
  prepa: { mot: 'Classe préparatoire', groupe: 'Les études', sens: 'Deux années intenses, surtout en maths et en sciences, pour réussir l’entrée dans une école d’ingénieurs.', exemple: 'On dit souvent « la prépa ».' },
  semestre: { mot: 'Semestre', groupe: 'Les études', sens: 'Une moitié d’année d’études. Une licence compte donc six semestres.' },
  stage: { mot: 'Stage', groupe: 'Les études', sens: 'Une période passée dans une entreprise, un hôpital ou une école pour apprendre le métier sur place.' },
  serie: { mot: 'Série de bac', groupe: 'Les études', sens: 'La lettre écrite sur ton bac. Elle dit quelles matières tu as le plus travaillées, et chaque filière accepte certaines séries.', exemple: 'A : lettres. B : économie. C : maths et physique. D : sciences de la vie. E et F : technique. G : gestion.' },
  deat: { mot: 'DEAT et DT', groupe: 'Les études', sens: 'Des diplômes techniques de niveau bac. Le DEAT concerne l’agriculture, le DT un métier technique.' },

  universite: { mot: 'Université', groupe: 'Les lieux', sens: 'Un grand établissement qui réunit plusieurs facultés, écoles et instituts. C’est elle qui délivre ton diplôme.', exemple: 'L’UAC est une université, l’EPAC est une école de l’UAC.' },
  faculte: { mot: 'Faculté', groupe: 'Les lieux', sens: 'La partie d’une université qui enseigne une grande matière. On y est nombreux, et il faut apprendre à travailler seul.', exemple: 'On dit aussi « la fac ».' },
  ecole: { mot: 'École', groupe: 'Les lieux', sens: 'La partie d’une université qui prépare à un métier précis. Les groupes sont souvent plus petits et la pratique plus présente.' },
  institut: { mot: 'Institut', groupe: 'Les lieux', sens: 'Un établissement spécialisé dans un seul sujet, rattaché le plus souvent à une université.', exemple: 'L’INE ne s’occupe que de l’eau.' },
  ufr: { mot: 'UFR', groupe: 'Les lieux', sens: '« Unité de formation et de recherche ». C’est un autre nom pour une faculté, en plus petit.' },
  prive: { mot: 'École privée', groupe: 'Les lieux', sens: 'Une école qui n’appartient pas à l’État. Tu paies ta scolarité, et tu t’inscris directement auprès d’elle.', exemple: 'Demande toujours si son diplôme est reconnu.' },

  classement: { mot: 'Classement', groupe: 'Entrer', sens: 'Tous ceux qui demandent la même filière sont rangés du meilleur au moins bon, selon leurs notes du bac. Les premiers sont servis d’abord. Tu n’as pas d’épreuve à passer.' },
  concours: { mot: 'Concours', groupe: 'Entrer', sens: 'Des épreuves à passer pour entrer. Il ne suffit pas d’avoir la moyenne : il faut faire mieux que les autres, car les places sont comptées.' },
  coefficient: { mot: 'Coefficient', groupe: 'Entrer', sens: 'Le poids d’une matière dans ta moyenne. Une note en coefficient 4 compte quatre fois.' },
  quota: { mot: 'Quota', groupe: 'Entrer', sens: 'Le nombre de places prévues cette année-là. Quand il est atteint, on ne prend plus personne à ce titre.' },
  voeu: { mot: 'Vœu', groupe: 'Entrer', sens: 'Une filière que tu demandes. Tu en choisis trois, dans l’ordre de tes préférences, sur le site officiel.' },
  inscription: { mot: 'Inscription', groupe: 'Entrer', sens: 'L’étape où tu déposes tes papiers et confirmes ta place. Être retenu ne suffit pas : sans inscription, tu perds la place.' },

  bourse: { mot: 'Bourse', groupe: 'Payer', sens: 'L’État paie tes études et te verse en plus une somme d’argent, appelée allocation. Elle va aux mieux classés.' },
  fpp: { mot: 'Aide ou FPP', groupe: 'Payer', sens: 'L’État paie une partie de tes études, tu paies le reste. FPP veut dire « formation partiellement payante ».' },
  payant: { mot: 'Titre payant', groupe: 'Payer', sens: 'Tu es admis, mais ta famille paie toute la scolarité. Le prix se demande à l’école avant de s’inscrire.' },

  debouche: { mot: 'Débouché', groupe: 'Et après', sens: 'Un métier que tu peux faire après tes études. Une filière en a souvent plusieurs, et aucun n’est garanti.', exemple: 'La sociologie mène aux ONG, aux mairies ou à l’enseignement.' },
  secteur: { mot: 'Secteur', groupe: 'Et après', sens: 'Une famille d’employeurs qui font le même genre d’activité.', exemple: 'La santé, la banque, le bâtiment.' },
  fonction: { mot: 'Fonction publique', groupe: 'Et après', sens: 'L’ensemble des personnes qui travaillent pour l’État. On y entre presque toujours par un concours, même avec un diplôme.' },
  ong: { mot: 'ONG', groupe: 'Et après', sens: 'Une organisation qui agit pour aider, sans chercher à gagner de l’argent. Elle n’appartient pas à l’État, et elle embauche.' },
  independant: { mot: 'Auto-emploi', groupe: 'Et après', sens: 'Créer son propre travail au lieu de chercher un patron.', exemple: 'Ouvrir un atelier, un cabinet ou une ferme.' },
} satisfies Record<string, Mot>;

export type CleMot = keyof typeof mots;
export const MOTS: Record<CleMot, Mot> = mots;

// Faculté, école, institut ou UFR : le nom le dit.
export function motDuLieu(nom: string): CleMot {
  if (/^facult/i.test(nom)) return 'faculte';
  if (/^ufr/i.test(nom)) return 'ufr';
  if (/^(institut|centre)/i.test(nom)) return 'institut';
  return 'ecole';
}

// Le chemin, du bac au métier
export const MARCHES = [
  { titre: 'Le bac', texte: 'Tu as ton diplôme et tes notes. Garde ton relevé : tout le monde va te le demander.' },
  { titre: 'Tes trois choix', texte: 'Sur le site officiel, tu indiques trois filières, de la préférée à la solution de secours. Pour un concours, tu t’inscris en plus auprès de l’école.' },
  { titre: 'La réponse', texte: 'Selon tes notes ou ton concours, tu obtiens une bourse, une aide ou une place payante. Ensuite, tu confirmes ton inscription à l’université.' },
  { titre: 'Les études', texte: 'Trois ans pour une licence, le plus souvent. Tu suis des cours, tu passes des examens, tu fais des stages.' },
  { titre: 'Le métier', texte: 'Tu cherches du travail, tu passes un concours de l’État, tu crées ton activité, ou tu continues en master.' },
];
