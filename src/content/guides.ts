export interface Guide { slug: string; title: string; body: string[] }

// Phrases courtes, une idée par ligne. « - » en début de ligne donne une puce.
export const GUIDES: Guide[] = [
  {
    slug: 'classement-ou-concours',
    title: 'Classement ou concours : quelle différence ?',
    body: [
      'Regarde le mode d’entrée sur la fiche de la filière.',
      '- Classement : c’est automatique. Ta moyenne au bac, calculée avec les coefficients de ta série, donne ton rang. Tu fais tes choix sur apresmonbac.bj.',
      '- Concours : tu t’inscris auprès de l’école, puis tu passes des épreuves écrites.',
      'Vérifie-le avant de choisir : la préparation n’est pas la même.',
    ],
  },
  {
    slug: 'bourse-fpp-payant',
    title: 'Bourse, aide/FPP ou payant : ça veut dire quoi ?',
    body: [
      'Dans chaque filière, les candidats sont classés de la meilleure moyenne à la plus faible.',
      '- Les premiers ont la bourse.',
      '- Les suivants ont l’aide/FPP : ils paient une partie de la formation.',
      '- Les autres paient tout.',
      'Le nombre de places change selon la filière et l’année. Tu le trouves sur chaque fiche.',
    ],
  },
  {
    slug: 'perdre-sa-bourse',
    title: 'Comment peut-on perdre sa bourse ?',
    body: [
      'En changeant de filière après le classement. Tu perds alors ta bourse ou ton aide/FPP.',
      'Compare bien les filières avant de valider tes trois vœux.',
    ],
  },
  {
    slug: 'bac-deat',
    title: 'Bac DEAT : quelles filières sont ouvertes ?',
    body: [
      'Le DEAT est le diplôme d’études agricoles tropicales. Il ouvre beaucoup de filières en agriculture, alimentation et environnement, surtout ici :',
      '- l’Université Nationale d’Agriculture (UNA)',
      '- la Faculté des Sciences Agronomiques de l’UAC',
      '- la Faculté d’Agronomie de l’Université de Parakou',
      'On regarde tes notes dans les trois matières écrites du DEAT. Cherche « DEAT » dans les séries de bac de chaque fiche.',
    ],
  },
];
