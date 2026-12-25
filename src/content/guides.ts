export interface Guide { slug: string; title: string; body: string[] }

export const GUIDES: Guide[] = [
  {
    slug: 'classement-ou-concours',
    title: "Classement ou concours : comment savoir ce qui s'applique à ta filière ?",
    body: [
      "Chaque fiche filière indique son mode d'entrée : classement ou concours.",
      "Le classement se fait automatiquement à partir de ta moyenne au bac, calculée avec les coefficients de ta série, une fois tes choix faits sur le portail officiel apresmonbac.bj. Le concours est propre à l'établissement : il faut s'y inscrire séparément et passer des épreuves écrites.",
      "Vérifie le mode d'entrée de chaque filière avant de faire tes choix : la préparation n'est pas du tout la même.",
    ],
  },
  {
    slug: 'bourse-fpp-payant',
    title: 'Bourse, aide/FPP ou titre payant : ce que ça veut vraiment dire',
    body: [
      "Selon le guide officiel du MESRS, chaque filière publique a un quota de places boursières et un quota de places aide/FPP (formation partiellement payante), fixés chaque année.",
      "Le classement se fait par filière, de la moyenne la plus forte à la plus faible. Les places boursières vont aux mieux classés, puis les places aide/FPP aux suivants. Au-delà, l'inscription est entièrement payante.",
      "Ces quotas changent d'une filière à l'autre : ils sont affichés sur chaque fiche.",
    ],
  },
  {
    slug: 'perdre-sa-bourse',
    title: 'Ce qui fait perdre ta bourse une fois attribuée',
    body: [
      "D'après le guide officiel d'information universitaire, tout changement de filière après le classement national entraîne la perte de l'allocation (bourse ou aide/FPP) obtenue.",
      "Prends donc le temps de bien comparer les filières avant de valider tes trois vœux sur le portail officiel.",
    ],
  },
  {
    slug: 'bac-deat',
    title: 'Bac technique agricole (DEAT) : quelles filières te sont ouvertes ?',
    body: [
      "Le DEAT (diplôme d'études agricoles tropicales) donne accès à de nombreuses filières agricoles, agroalimentaires et environnementales, notamment à l'Université Nationale d'Agriculture (UNA), à la Faculté des Sciences Agronomiques de l'UAC et à la Faculté d'Agronomie de l'UP.",
      "Pour ces filières, les candidats DEAT sont évalués sur les trois matières écrites du diplôme plutôt que sur les matières du bac général. Cherche la mention DEAT dans les séries de bac de chaque fiche.",
    ],
  },
];
