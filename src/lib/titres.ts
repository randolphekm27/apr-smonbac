import { sigle } from './domaines';

// Le même nom de filière existe dans plusieurs écoles : le titre dit laquelle.
export const titreFiliere = (nom: string, ecole?: string | null) => (ecole ? `${nom}, ${sigle(ecole)}` : nom);
