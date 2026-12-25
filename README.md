# PostBac Bénin

Site d'orientation et de partage de projets pour les élèves et étudiants du Bénin.
React, Vite, Tailwind CSS et Supabase.

## Lancer le site

1. `npm install`
2. Copier `.env.example` vers `.env.local` et renseigner `VITE_SUPABASE_URL` et `VITE_SUPABASE_ANON_KEY`
   (Supabase > Project Settings > API).
3. `npm run dev`, puis ouvrir http://localhost:3000

Vérifier avant de publier : `npm run lint` et `npm run build`.

## Base de données

Exécuter les fichiers de `supabase/migrations/` dans l'ordre, dans l'éditeur SQL de Supabase.

- `004_projets.sql` crée la table des projets partagés.
- `005_securite.sql` retire le droit, laissé ouvert au départ, d'ajouter des universités, écoles et filières depuis le site.

Un projet Supabase gratuit se met en pause après une période d'inactivité : le site affiche alors
« Impossible de charger… ». Il faut le réactiver depuis le tableau de bord Supabase.

## Publier un projet proposé

Chaque projet envoyé arrive avec le statut `en_attente` et reste invisible.
Dans Supabase > Table Editor > `projets`, passer `statut` à `publie` pour l'afficher, ou à `refuse`.

## Où modifier quoi

| Quoi | Où |
| --- | --- |
| Nom et slogan du site | `src/brand.ts` |
| Couleurs, traits, tailles de texte | `src/index.css` |
| Idées à lancer | `src/content/ideas.ts` |
| Guides | `src/content/guides.ts` |
| Pages | `src/pages/` |
