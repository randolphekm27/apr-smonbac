import React from 'react';
import { MapPin } from 'lucide-react';
import { plural } from '../lib/data';
import { DomaineEtude, DOMAINES_ETUDE, domaineDe, sigle, sigleUniversite } from '../lib/domaines';
import { Link, urls } from '../lib/router';
import { Carte, DOMAINE_FOND, Objet, villesDe } from './Dessins';
import { DomainIcon, Go, Photo } from './ui';

type MajorCard = {
  slug: string; nom: string; accroche?: string | null; mode_entree?: string | null; duree_etudes?: string | null; bourse?: number | null;
  school?: { nom: string }; university?: { nom: string; slug: string };
};

// Une filière dans une liste : domaine en couleur, école, puis l'essentiel pour choisir.
export function MajorRow({ major: m, as: Title = 'h2' }: { major: MajorCard; as?: 'h2' | 'h3' }) {
  return (
    <li className="row flex items-start gap-4 md:items-center md:gap-6">
      <DomainIcon domaine={domaineDe(m.nom)} className="h-16 w-16 md:h-20 md:w-20" />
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

type UniversityCardData = { slug: string; nom: string; ville?: string | null; description?: string | null; stats_ecoles?: string | null; banner_url?: string | null };

// Une université : sa place sur la carte, son nom, sa ville.
export function UniversityCard({ university: u, as: Title = 'h2' }: { university: UniversityCardData; as?: 'h2' | 'h3' }) {
  return (
    <li className="card flex gap-5 overflow-hidden p-5 md:gap-7 md:p-7">
      {u.banner_url
        ? <Photo src={u.banner_url} sizes="10rem" className="h-44 w-28 shrink-0 rounded-2xl" />
        : <Carte villes={villesDe(u.ville)} sol="var(--accent)" point="#f5a800" className="h-44 w-24 shrink-0 md:h-52 md:w-28" />}
      <div className="flex min-w-0 grow flex-col">
        <p className="font-display text-3xl leading-none font-extrabold tracking-tight text-accent-text md:text-4xl" aria-hidden="true">{sigleUniversite(u.slug)}</p>
        <Title className="mt-2 text-xl leading-tight"><Link to={urls.university(u.slug)} className="cover">{u.nom}</Link></Title>
        {u.ville && <p className="mt-2 flex items-start gap-1.5"><MapPin className="mt-1 h-5 w-5 shrink-0 text-accent-text" aria-hidden="true" />{u.ville}</p>}
        <p className="mt-auto flex items-center justify-between gap-3 pt-4 font-semibold">
          {Number(u.stats_ecoles) ? plural(Number(u.stats_ecoles), 'école') : 'Voir les écoles'}<Go />
        </p>
      </div>
    </li>
  );
}

// Un domaine : sa couleur, son dessin.
export function DomainTile({ domaine, count, large }: { domaine: DomaineEtude; count: number; large?: boolean }) {
  const { fond, texte } = DOMAINE_FOND[domaine];
  return (
    <li style={{ background: fond, color: texte }} className={`relative isolate flex min-h-60 flex-col overflow-hidden rounded-[1.75rem] p-3.5 has-[.cover:focus-visible]:outline-3 has-[.cover:focus-visible]:outline-offset-3 has-[.cover:focus-visible]:outline-accent-text md:min-h-80 md:p-6 ${large ? 'col-span-2' : ''}`}>
      <h3 className="max-w-60 text-[1.125rem] leading-tight font-extrabold tracking-tight hyphens-auto md:text-2xl md:hyphens-none"><Link to={`/filieres?domaine=${domaine}`} className="cover">{DOMAINES_ETUDE[domaine].label}</Link></h3>
      <p className="mt-1">{plural(count, 'filière')}</p>
      <Objet anime domaine={domaine} className={`dessin -mr-2 -mb-3 ml-auto mt-auto h-32 w-32 md:h-48 md:w-48 ${large ? 'md:h-56 md:w-56' : ''}`} />
    </li>
  );
}
