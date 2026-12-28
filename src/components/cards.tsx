import React from 'react';
import { MapPin } from 'lucide-react';
import { plural } from '../lib/data';
import { DomaineEtude, DOMAINES_ETUDE, domaineDe, sigle, sigleUniversite } from '../lib/domaines';
import { photoDomaine, photoUniversite } from '../lib/photos';
import { Link, urls } from '../lib/router';
import { Carte, villesDe } from './Carte';
import { DomainIcon, Go } from './ui';

type MajorCard = {
  slug: string; nom: string; accroche?: string | null; mode_entree?: string | null; duree_etudes?: string | null; bourse?: number | null;
  school?: { nom: string }; university?: { nom: string; slug: string };
};

// Une filière dans une liste : domaine en couleur, école, puis l'essentiel pour choisir.
export function MajorRow({ major: m, as: Title = 'h2' }: { major: MajorCard; as?: 'h2' | 'h3' }) {
  return (
    <li className="row flex items-start gap-4 md:items-center md:gap-6">
      <DomainIcon domaine={domaineDe(m.nom)} className="h-12 w-12 md:h-14 md:w-14" />
      <div className="grid min-w-0 grow gap-x-6 gap-y-2.5 md:grid-cols-[1fr_auto] md:items-center">
        <div className="min-w-0">
          <Title className="text-xl leading-tight md:text-2xl"><Link to={urls.major(m.slug)} className="cover">{m.nom}</Link></Title>
          {m.accroche && <p className="mt-1 max-w-2xl">{m.accroche}</p>}
          {m.school && (
            <p className="mt-1 text-muted">
              {[sigle(m.school.nom), m.university && sigleUniversite(m.university.slug)].filter(Boolean).join(', ')}
            </p>
          )}
        </div>
        <p className="flex flex-wrap items-center gap-x-4 gap-y-1 md:justify-end">
          {m.mode_entree === 'Concours' && <span className="chip">Concours</span>}
          {!!m.bourse && <span className="font-semibold whitespace-nowrap">{plural(m.bourse, 'bourse')}</span>}
        </p>
      </div>
      <span className="hidden md:block"><Go /></span>
    </li>
  );
}

// Le haut d'une carte : la photo, et une étiquette posée dessus
function Couverture({ src, className = 'aspect-[16/9]', children }: { src: string; className?: string; children?: React.ReactNode }) {
  return (
    <div className={`relative shrink-0 overflow-hidden ${className}`}>
      <img src={src} alt="" width="900" height="640" loading="lazy" decoding="async" className="zoom h-full w-full object-cover" />
      {children && <div className="absolute bottom-3 left-3 max-w-[calc(100%-1.5rem)]">{children}</div>}
    </div>
  );
}
const Etiquette = ({ children }: { children: React.ReactNode }) => (
  <p className="rounded-xl bg-accent px-3.5 py-1.5 font-display text-lg leading-tight font-bold tracking-tight text-white" aria-hidden="true">{children}</p>
);

type UniversityCardData = { slug: string; nom: string; ville?: string | null; stats_ecoles?: string | null; banner_url?: string | null };

// Une université : une photo, son sigle, son nom et sa place sur la carte.
export function UniversityCard({ university: u, as: Title = 'h2' }: { university: UniversityCardData; as?: 'h2' | 'h3' }) {
  const villes = villesDe(u.ville);
  return (
    <li className="card flex flex-col overflow-hidden">
      <Couverture src={u.banner_url || photoUniversite(u.slug)}><Etiquette>{sigleUniversite(u.slug)}</Etiquette></Couverture>
      <div className="flex grow gap-4 p-5 md:p-6">
        <div className="flex min-w-0 grow flex-col">
          <Title className="text-xl leading-tight md:text-2xl"><Link to={urls.university(u.slug)} className="cover">{u.nom}</Link></Title>
          {u.ville && <p className="mt-2 flex items-start gap-1.5 text-muted"><MapPin className="mt-1 h-5 w-5 shrink-0 text-accent-text" aria-hidden="true" />{u.ville.replace(/ \/ /g, ', ')}</p>}
          <p className="mt-auto flex items-center gap-2 pt-4 font-semibold text-accent-text">
            {Number(u.stats_ecoles) ? plural(Number(u.stats_ecoles), 'école') : 'Voir les écoles'}<Go />
          </p>
        </div>
        {!!villes.length && <Carte villes={villes} rayon={26} className="h-32 shrink-0 self-center" />}
      </div>
    </li>
  );
}

type SchoolCardData = { slug: string; nom: string; description?: string | null; photo_couverture_url?: string | null; filieres?: { nom: string }[] | null };

// Une école : une photo de ce qu'on y étudie, son sigle, une phrase et quelques filières.
export function SchoolCard({ school: s, universite, photo }: { school: SchoolCardData; universite: string; photo: string }) {
  const court = sigle(s.nom);
  const n = s.filieres?.length || 0;
  return (
    <li className="card flex flex-col overflow-hidden">
      <Couverture src={s.photo_couverture_url || photo}>{court !== s.nom && <Etiquette>{court}</Etiquette>}</Couverture>
      <div className="flex grow flex-col p-5 md:p-6">
        <h3 className="text-xl leading-tight"><Link to={urls.school(universite, s.slug)} className="cover">{court !== s.nom ? s.nom.replace(/\s*\([^()]+\)\s*$/, '') : s.nom}</Link></h3>
        {s.description && <p className="mt-2 line-clamp-3 text-muted">{s.description}</p>}
        <p className="mt-auto flex items-center justify-between gap-3 pt-4 font-semibold text-accent-text">{n ? plural(n, 'filière') : 'Voir l’école'}<Go /></p>
      </div>
    </li>
  );
}

// Un domaine : une photo, son nom et ce qu'on y apprend.
export function DomainTile({ domaine, count, children }: { domaine: DomaineEtude; count?: number; children?: React.ReactNode }) {
  return (
    <li className="card flex flex-col overflow-hidden">
      <Couverture src={photoDomaine(domaine)} className="aspect-[4/3] sm:aspect-[16/9]"><DomainIcon domaine={domaine} className="h-11 w-11 bg-accent! text-white!" /></Couverture>
      <div className="flex grow flex-col p-3.5 sm:p-5">
        <h3 className="text-lg leading-tight hyphens-auto sm:text-xl"><Link to={`/filieres?domaine=${domaine}`} className="cover">{DOMAINES_ETUDE[domaine].label}</Link></h3>
        {children && <p className="mt-1 hidden text-muted sm:block">{children}</p>}
        {!!count && <p className="mt-auto pt-2 font-semibold text-accent-text">{plural(count, 'filière')}</p>}
      </div>
    </li>
  );
}
