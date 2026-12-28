// À la construction du site : une page HTML par adresse, avec son titre, sa description et son image,
// pour les aperçus de liens (WhatsApp, Facebook) et pour Google. Plus le plan du site (sitemap.xml).
import fs from 'node:fs';
import path from 'node:path';
import type { Plugin } from 'vite';
import { BRAND } from '../src/brand';
import { DomaineEtude, domaineDe } from '../src/lib/domaines';
import { titreFiliere } from '../src/lib/titres';

type Page = { url: string; titre: string; description: string; image?: string; plan?: boolean };

const PAGES: Page[] = [
  { url: '/filieres', titre: 'Toutes les filières du public au Bénin', description: 'Cherche une filière par mot, par domaine ou selon ta série de bac. Pour chacune : ce qu’on apprend, comment on entre et les métiers possibles.' },
  { url: '/orientation/universites', titre: 'Universités publiques du Bénin', description: 'UAC, UP, UNSTIM, UNA : leurs facultés, leurs écoles et les filières que tu peux y suivre.' },
  { url: '/ecoles-privees', titre: 'Écoles privées au Bénin', description: 'Les écoles privées et leurs filières, avec ce qu’il faut demander avant de t’inscrire.' },
  { url: '/concours', titre: 'Concours après le bac au Bénin', description: 'Les filières où l’on entre par concours, et comment t’y préparer.' },
  { url: '/bourses', titre: 'Bourses et aides après le bac au Bénin', description: 'Bourse, aide ou titre payant : qui paie tes études, et comment c’est décidé.' },
  { url: '/stages', titre: 'Stages et CV', description: 'Trouver un stage et écrire ton premier CV, étape par étape.' },
  { url: '/guides', titre: 'Les mots de l’orientation, expliqués simplement', description: 'Filière, classement, concours, licence : tous les mots à connaître avant de faire tes choix.' },
  { url: '/test', titre: 'Petit test d’orientation', description: 'Cinq questions pour trouver les domaines qui te ressemblent. Une piste pour commencer, pas une décision.' },
  { url: '/projets', titre: 'Projets partagés', description: 'Les projets d’élèves et d’étudiants du Bénin, et comment les aider.' },
  { url: '/projets/idees', titre: 'Idées de projets à lancer', description: 'Des idées concrètes à lancer au Bénin, même en étant encore élève.' },
  { url: '/projets/partager', titre: 'Partager un projet', description: 'Présente ton projet ou ton idée, sans créer de compte.' },
  { url: '/selection', titre: 'Ma sélection', description: 'Les filières et les projets que tu as enregistrés sur cet appareil.', plan: false },
];

const echappe = (t: string) => t.replace(/&/g, '&amp;').replace(/"/g, '&quot;').replace(/</g, '&lt;').replace(/>/g, '&gt;');
const court = (t: string, max = 160) => (t.length <= max ? t : `${t.slice(0, max - 1).replace(/\s+\S*$/, '').replace(/[\s,;:]+$/, '')}…`);
const seul = <T,>(r: T | T[] | null): T | null => (Array.isArray(r) ? r[0] ?? null : r);

export function appliquer(html: string, p: Page) {
  const titre = echappe(`${p.titre} — ${BRAND.name}`), description = echappe(court(p.description.replace(/\s+/g, ' ').trim()));
  const url = BRAND.url + p.url;
  const pose = (h: string, re: RegExp, valeur: string) => {
    if (!re.test(h)) throw new Error(`index.html : balise introuvable (${re})`);
    return h.replace(re, (_, avant, apres) => avant + valeur + apres);
  };
  let h = pose(html, /(<title>)[^<]*(<\/title>)/, titre);
  h = pose(h, /(<meta name="description" content=")[^"]*(")/, description);
  h = pose(h, /(<meta property="og:title" content=")[^"]*(")/, titre);
  h = pose(h, /(<meta property="og:description" content=")[^"]*(")/, description);
  if (p.image) h = pose(h, /(<meta property="og:image" content=")[^"]*(")/, `${BRAND.url}/partage/${p.image}.jpg`);
  return h.replace('</title>', () => `</title>\n    <link rel="canonical" href="${url}" />\n    <meta property="og:url" content="${url}" />`);
}

async function lire(base: string, cle: string, table: string, select: string) {
  const r = await fetch(`${base}/rest/v1/${table}?select=${encodeURIComponent(select)}&order=slug`, { headers: { apikey: cle }, signal: AbortSignal.timeout(20000) });
  if (!r.ok) throw new Error(`${table} : ${r.status}`);
  return ((await r.json()) as any[]).filter((l) => /^[\w-]+$/.test(l.slug));
}

export function pagesDeLaBase(filieres: any[], ecoles: any[], universites: any[]): Page[] {
  const parEcole = new Map<string, DomaineEtude[]>();
  const pages: Page[] = filieres.map((f) => {
    const ecole = seul<any>(f.ecoles), domaine = domaineDe(f.nom);
    if (ecole) parEcole.set(ecole.slug, [...(parEcole.get(ecole.slug) || []), domaine]);
    return { url: `/orientation/filiere/${f.slug}`, titre: titreFiliere(f.nom, ecole?.nom), image: domaine, description: `${f.accroche || ''} Ce qu’on y apprend, comment on entre et les métiers possibles.` };
  });
  for (const e of ecoles) {
    const d = parEcole.get(e.slug) || [];
    const image = [...d].sort((a, b) => d.filter((x) => x === b).length - d.filter((x) => x === a).length)[0];
    pages.push({ url: `/orientation/universites/${seul<any>(e.universites)?.slug || '-'}/ecoles/${e.slug}`, titre: e.nom, image, description: e.description || `Les filières de cette école, expliquées simplement.` });
  }
  for (const u of universites) pages.push({ url: `/orientation/universites/${u.slug}`, titre: u.nom, description: u.description || 'Ses écoles, ses facultés et leurs filières, expliquées simplement.' });
  return pages;
}

export function partage(env: Record<string, string>): Plugin {
  let sortie = 'dist';
  return {
    name: 'partage',
    apply: 'build',
    configResolved(c) { sortie = path.resolve(c.root, c.build.outDir); },
    async closeBundle() {
      const html = fs.readFileSync(path.join(sortie, 'index.html'), 'utf8');
      let base: Page[] = [];
      const { VITE_SUPABASE_URL: url, VITE_SUPABASE_ANON_KEY: cle } = env;
      if (url && cle) {
        try {
          base = pagesDeLaBase(...await Promise.all([
            lire(url, cle, 'filieres', 'slug,nom,accroche,ecoles(slug,nom)'),
            lire(url, cle, 'ecoles', 'slug,nom,description,universites(slug)'),
            lire(url, cle, 'universites', 'slug,nom,description'),
          ]));
        } catch (e) {
          // Le site marche quand même : seules les fiches gardent l'aperçu général.
          console.warn(`partage : base injoignable, fiches sans aperçu propre (${e})`);
        }
      }
      const pages = [...PAGES, ...base];
      for (const p of pages) {
        const dossier = path.join(sortie, p.url);
        fs.mkdirSync(dossier, { recursive: true });
        fs.writeFileSync(path.join(dossier, 'index.html'), appliquer(html, p));
      }
      const adresses = ['/', ...pages.filter((p) => p.plan !== false).map((p) => p.url)];
      fs.writeFileSync(path.join(sortie, 'sitemap.xml'), `<?xml version="1.0" encoding="UTF-8"?>\n<urlset xmlns="http://www.sitemaps.org/schemas/sitemap/0.9">\n${adresses.map((a) => `<url><loc>${echappe(BRAND.url + a)}</loc></url>`).join('\n')}\n</urlset>\n`);
      console.log(`partage : ${pages.length} pages, ${adresses.length} adresses dans le plan du site`);
    },
  };
}
