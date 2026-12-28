import { DomaineEtude } from '../lib/domaines';

// Accueil : ce qu'on apprend dans chaque domaine, et des filières avec leurs métiers.
// [filière, mot qui la retrouve dans la liste, métiers]. Tout vient des débouchés des fiches.
export const METIERS: Record<DomaineEtude, { apprend: string; exemples: [string, string, string][] }> = {
  sante: { apprend: 'Soigner, analyser, prévenir les maladies.', exemples: [
    ['Médecine', 'médecine', 'médecin généraliste, puis spécialiste'],
    ['Sciences infirmières', 'infirmi', 'infirmier ou infirmière, en hôpital ou en clinique'],
    ['Sciences obstétricales', 'obstétricales', 'sage-femme en maternité'],
    ['Pharmacie', 'pharmacie', 'pharmacien ou pharmacienne, en officine ou à l’hôpital'],
    ['Kinésithérapie', 'kinésithérapie', 'kiné en hôpital, en cabinet ou dans le sport'],
  ] },
  numerique: { apprend: 'Créer des logiciels, gérer des réseaux, protéger des données.', exemples: [
    ['Génie logiciel', 'génie logiciel', 'développeur d’applications, architecte logiciel'],
    ['Intelligence artificielle', 'intelligence artificielle', 'analyste de données, développeur de solutions intelligentes'],
    ['Sécurité informatique', 'sécurité informatique', 'spécialiste de la sécurité des systèmes'],
    ['Internet et multimédia', 'internet multimédia', 'designer d’interfaces, monteur vidéo'],
    ['Administration des réseaux', 'réseaux informatiques', 'technicien en réseaux, en maintenance'],
  ] },
  ingenierie: { apprend: 'Construire, fabriquer, réparer.', exemples: [
    ['Génie civil', 'génie civil', 'chef de chantier, conducteur de travaux'],
    ['Architecture et urbanisme', 'architecture urbanisme', 'technicien architecte, contrôleur de chantier'],
    ['Génie mécanique', 'génie mécanique', 'technicien en maintenance ou en fabrication'],
    ['Froid et climatisation', 'froid climatisation', 'installateur, technicien de maintenance'],
    ['Géomatique', 'géomatique', 'cartographe, assistant de géomètre'],
  ] },
  agriculture: { apprend: 'Cultiver, élever, transformer et vendre.', exemples: [
    ['Production végétale', 'production végétale', 'entrepreneur agricole, conseiller agricole'],
    ['Production et santé animales', 'santé animales', 'responsable d’élevage, technicien en santé animale'],
    ['Aquaculture', 'aquaculture', 'producteur de poissons, conseiller aquacole'],
    ['Technologie alimentaire', 'technologie alimentaire', 'contrôleur qualité, technicien en agroalimentaire'],
    ['Foresterie', 'foresterie', 'forestier, gestionnaire d’aires protégées'],
  ] },
  economie: { apprend: 'Compter, vendre, gérer une entreprise ou un projet.', exemples: [
    ['Gestion financière et comptable', 'financière comptable', 'comptable, auditeur, responsable financier'],
    ['Banque et finance', 'banque finance', 'chargé de clientèle, gestionnaire de patrimoine'],
    ['Marketing', 'marketing', 'community manager, chargé de clientèle'],
    ['Ressources humaines', 'ressources humaines', 'chargé de recrutement, gestionnaire du personnel'],
    ['Statistiques', 'statisti', 'statisticien, analyste économiste'],
  ] },
  droit: { apprend: 'Connaître les lois, servir l’État.', exemples: [
    ['Droit', 'droit', 'magistrat, avocat, notaire, huissier, après d’autres études ou un concours'],
    ['Administration générale', 'administration générale', 'attaché administratif, inspecteur du travail'],
    ['Sciences politiques', 'sciences politiques', 'diplomate, spécialiste des politiques publiques'],
    ['Information documentaire', 'documentaire', 'archiviste, documentaliste'],
  ] },
  langues: { apprend: 'Écrire, traduire, créer, informer.', exemples: [
    ['Anglais', 'anglais', 'enseignant, traducteur, agent dans le tourisme'],
    ['Journalisme', 'journalisme', 'journaliste en presse, radio, télé ou en ligne'],
    ['Cinéma et audiovisuel', 'cinéma audiovisuel', 'scénariste, réalisateur, monteur'],
    ['Design', 'design', 'designer graphique, produit ou d’espace'],
    ['Lettres modernes', 'lettres modernes', 'enseignant, rédacteur, correcteur'],
  ] },
  humaines: { apprend: 'Comprendre les gens et la société.', exemples: [
    ['Psychologie', 'psychologie', 'accompagnateur éducatif, psychologue clinicien après un master'],
    ['Sciences de l’éducation', 'sciences éducation', 'enseignant, concepteur de formations'],
    ['Géographie', 'géographie', 'enseignant, urbaniste, chargé d’aménagement'],
    ['Histoire et archéologie', 'histoire archéologie', 'enseignant, conservateur de musée'],
    ['Socio-anthropologie', 'anthropologie', 'chargé de projet en ONG, chercheur'],
  ] },
  sciences: { apprend: 'Aller au fond des maths, de la physique ou du vivant.', exemples: [
    ['Mathématiques et informatique', 'mathématiques informatique', 'enseignant de maths, technicien en institut de recherche'],
    ['Physique-chimie', 'physique chimie', 'enseignant de PCT, technicien de laboratoire'],
    ['Sciences de la vie et de la terre', 'vie terre', 'enseignant de SVT, technicien de laboratoire'],
    ['Classes préparatoires', 'classes préparatoires', 'ingénieur, après une école d’ingénieurs'],
  ] },
  environnement: { apprend: 'Gérer l’eau, l’énergie et la nature.', exemples: [
    ['Énergies renouvelables', 'renouvelables', 'technicien en installation solaire'],
    ['Hydraulique et assainissement', 'hydraulique', 'technicien des eaux, contrôleur de travaux'],
    ['Génie de l’environnement', 'génie environnement', 'chargé d’études, technicien en assainissement'],
    ['Gestion des changements climatiques', 'changements climatiques', 'chargé de projet climat, chercheur'],
  ] },
  sport: { apprend: 'Entraîner, enseigner, animer.', exemples: [
    ['Éducation physique et sportive', 'education physique', 'professeur d’EPS'],
    ['Entraînement sportif', 'entrainement sportif', 'entraîneur, préparateur physique'],
    ['Récréologie', 'récréologie', 'coordonnateur de loisirs et de tourisme'],
  ] },
};
