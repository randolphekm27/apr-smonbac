import { Domaine } from '../lib/projects';

export interface Idea {
  slug: string;
  titre: string;
  probleme: string;
  idee: string;
  domaine: Domaine;
  competences: string[];
  premiersPas: [string, string, string];
}

// Idées rédigées par l'équipe du site, à reprendre librement.
export const IDEAS: Idea[] = [
  {
    slug: 'annales-hors-ligne',
    titre: 'Annales du bac consultables hors connexion',
    probleme: "Beaucoup d'élèves révisent sur un téléphone, avec peu de forfait internet.",
    idee: 'Une application légère où l’on télécharge une fois les épreuves et corrigés de sa série, puis on révise sans connexion.',
    domaine: 'education',
    competences: ['Développement web', 'Pédagogie'],
    premiersPas: ['Rassemble 10 épreuves d’une seule série', 'Fais une page web qui s’ouvre sans connexion', 'Fais-la tester par une classe de terminale'],
  },
  {
    slug: 'tutorat-quartier',
    titre: 'Tutorat entre étudiants et lycéens du quartier',
    probleme: 'Les cours particuliers coûtent cher, alors que des étudiants du quartier maîtrisent les matières.',
    idee: 'Des séances de groupe le samedi, animées par des étudiants, à petit prix ou contre un service.',
    domaine: 'education',
    competences: ['Organisation', 'Matière à enseigner'],
    premiersPas: ['Trouve deux étudiants et une salle', 'Lance quatre séances sur une seule matière', 'Demande aux élèves ce qui les a aidés'],
  },
  {
    slug: 'prix-marches',
    titre: 'Les prix des marchés par SMS ou WhatsApp',
    probleme: "Les producteurs vendent souvent sans connaître le prix pratiqué au marché voisin.",
    idee: 'Un relevé hebdomadaire des prix de quelques produits, envoyé dans un groupe de producteurs.',
    domaine: 'agriculture',
    competences: ['Enquête de terrain', 'Tableur'],
    premiersPas: ['Choisis trois produits et deux marchés', 'Relève les prix chaque semaine pendant un mois', 'Partage-les à dix producteurs et note leurs retours'],
  },
  {
    slug: 'sechoir-solaire',
    titre: 'Séchoir solaire pour fruits et légumes',
    probleme: 'En pleine saison, une partie des mangues, tomates et ananas se perd faute de conservation.',
    idee: 'Un séchoir simple en bois et film transparent, partagé par plusieurs familles ou un groupement.',
    domaine: 'agriculture',
    competences: ['Menuiserie', 'Transformation alimentaire'],
    premiersPas: ['Construis un petit modèle d’un plateau', 'Compare la durée de séchage avec le plein air', 'Renseigne-toi sur les règles d’hygiène avant de vendre'],
  },
  {
    slug: 'compost-ecole',
    titre: 'Compost et jardin dans une école',
    probleme: 'Les déchets de cantine sont jetés alors qu’ils peuvent nourrir un potager.',
    idee: 'Un bac à compost et un petit potager tenus par un club d’élèves.',
    domaine: 'environnement',
    competences: ['Jardinage', 'Animation de groupe'],
    premiersPas: ['Obtiens l’accord de la direction', 'Installe un seul bac et un planning', 'Mesure la quantité de déchets évitée chaque mois'],
  },
  {
    slug: 'recharge-solaire',
    titre: 'Point de recharge solaire de quartier',
    probleme: 'Les coupures laissent des téléphones et des lampes déchargés.',
    idee: 'Une petite station solaire où l’on recharge ses appareils pour une somme modeste.',
    domaine: 'environnement',
    competences: ['Électricité', 'Gestion'],
    premiersPas: ['Compte combien de voisins paieraient, et combien', 'Fais valider le montage par un électricien', 'Calcule le temps nécessaire pour rembourser le matériel'],
  },
  {
    slug: 'rappel-vaccins',
    titre: 'Rappels de rendez-vous pour un centre de santé',
    probleme: 'Des rendez-vous de suivi ou de vaccination sont oubliés.',
    idee: 'Des rappels par SMS ou message vocal, en français et en langues nationales.',
    domaine: 'sante',
    competences: ['Développement', 'Santé publique'],
    premiersPas: ['Parle à un centre de santé de ses vrais besoins', 'Définis avec lui la protection des données des patients', 'Teste avec un petit groupe volontaire'],
  },
  {
    slug: 'contes-audio',
    titre: 'Contes et histoires en langues nationales',
    probleme: 'Des récits transmis à l’oral ne sont enregistrés nulle part.',
    idee: 'Un podcast qui enregistre des conteurs en fon, yoruba, bariba, dendi ou d’autres langues, avec un résumé en français.',
    domaine: 'culture',
    competences: ['Prise de son', 'Langues'],
    premiersPas: ['Enregistre une personne au téléphone, dans une pièce calme', 'Demande-lui son accord pour la diffusion', 'Publie trois épisodes avant d’acheter du matériel'],
  },
  {
    slug: 'artisans-en-ligne',
    titre: 'Vitrine en ligne pour les artisans d’un marché',
    probleme: 'De bons artisans restent invisibles hors de leur quartier.',
    idee: 'Un site ou un catalogue partagé avec photos, prix de départ et numéro à appeler.',
    domaine: 'commerce',
    competences: ['Photo', 'Création de site'],
    premiersPas: ['Photographie le travail de cinq artisans', 'Mets leur catalogue sur une seule page', 'Compte les appels reçus pendant un mois'],
  },
  {
    slug: 'reparation-electronique',
    titre: 'Atelier de réparation et de récupération',
    probleme: 'Des téléphones et ordinateurs réparables finissent dans les déchets.',
    idee: 'Un atelier mensuel où l’on apprend à réparer, et où les pièces utiles sont triées.',
    domaine: 'numerique',
    competences: ['Électronique', 'Animation'],
    premiersPas: ['Associe-toi à un réparateur du quartier', 'Organise un premier atelier gratuit', 'Tiens une liste des appareils sauvés'],
  },
  {
    slug: 'covoiturage-campus',
    titre: 'Covoiturage entre étudiants d’un campus',
    probleme: 'Le transport pèse lourd dans le budget d’un étudiant.',
    idee: 'Un tableau partagé des trajets réguliers entre un campus et les quartiers, réservé aux étudiants.',
    domaine: 'numerique',
    competences: ['Tableur ou développement', 'Communication'],
    premiersPas: ['Interroge vingt étudiants sur leurs trajets', 'Commence par un seul trajet dans un groupe', 'Fixe des règles de sécurité claires'],
  },
  {
    slug: 'carte-entraide',
    titre: 'Annuaire des services utiles du quartier',
    probleme: 'Un nouvel arrivant ne sait pas où trouver une bibliothèque, un centre de santé ou une salle d’étude.',
    idee: 'Une carte tenue à jour par les habitants, avec horaires et contacts vérifiés.',
    domaine: 'social',
    competences: ['Enquête de terrain', 'Cartographie'],
    premiersPas: ['Recense quinze lieux à pied', 'Place-les sur une carte en ligne gratuite', 'Trouve une personne par rue pour les mises à jour'],
  },
];
