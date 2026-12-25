import React from 'react';
import { MapPin } from 'lucide-react';
import { plural } from '../lib/data';
import { DOMAINES_ETUDE, domaineDe, sigle, sigleUniversite } from '../lib/domaines';
import { Link, urls } from '../lib/router';
import { Carreau, FORME_DOMAINE, formeDe } from './Motif';
import { DomainIcon, Go, Photo } from './ui';

type MajorCard = {
  slug: string; nom: string; mode_entree?: string | null; duree_etudes?: string | null; bourse?: number | null;
  school?: { nom: string }; university?: { nom: string; slug: string };
};

// Une filière dans une liste : domaine en couleur, école, puis l'essentiel pour choisir.
export function MajorRow({ major: m, as: Title = 'h2' }: { major: MajorCard; as?: 'h2' | 'h3' }) {
  return (
    <li className="row flex items-start gap-4 md:items-center md:gap-5 md:px-5">
      <DomainIcon domaine={domaineDe(m.nom)} className="h-12 w-12 md:h-14 md:w-14" />
      <div className="grid min-w-0 grow gap-x-6 gap-y-2.5 md:grid-cols-[1fr_auto] md:items-center">
        <div className="min-w-0">
          <Title className="text-xl leading-snug"><Link to={urls.major(m.slug)} className="cover">{m.nom}</Link></Title>
          {m.school && (
            <p className="mt-0.5 text-[0.9375rem] text-muted">
              {[sigle(m.school.nom), m.university && sigleUniversite(m.university.slug)].filter(Boolean).join(', ')}
            </p>
          )}
        </div>
        <ul className="flex flex-wrap gap-2 md:justify-end">
          {m.mode_entree && <li className="chip">{m.mode_entree}</li>}
          {!!m.bourse && <li className="chip">{plural(m.bourse, 'bourse')}</li>}
        </ul>
      </div>
      <span className="hidden md:block"><Go /></span>
    </li>
  );
}

const TONES = ['indigo', 'corail', 'emeraude', 'safran', 'nuit'];

type UniversityCardData = { slug: string; nom: string; ville?: string | null; description?: string | null; stats_ecoles?: string | null; banner_url?: string | null };

export function UniversityCard({ university: u, index, as: Title = 'h2' }: { university: UniversityCardData; index: number; as?: 'h2' | 'h3' }) {
  return (
    <li className="card flex flex-col p-2.5">
      {u.banner_url ? (
        <Photo src={u.banner_url} sizes="(min-width: 1024px) 18rem, (min-width: 640px) 50vw, 100vw" className="h-40 w-full rounded-[1.35rem]" />
      ) : (
        // Sans photo de campus : le sigle sur un carreau propre à l'université
        <div aria-hidden="true" className={`tone tone-${TONES[index % TONES.length]} relative isolate flex h-36 items-end overflow-hidden rounded-[1.35rem] p-5`}>
          <Carreau forme={formeDe(`campus-${u.slug}`)} className="absolute top-0 right-0 -z-10 h-20 opacity-40" />
          <span className="font-display text-4xl leading-none font-extrabold">{sigleUniversite(u.slug)}</span>
        </div>
      )}
      <div className="flex grow flex-col p-3.5 pt-5">
        <Title className="text-xl leading-snug"><Link to={urls.university(u.slug)} className="cover">{u.nom}</Link></Title>
        {u.ville && <p className="mt-2 flex items-start gap-1.5 text-[0.9375rem]"><MapPin className="mt-1 h-4 w-4 shrink-0 text-accent-text" aria-hidden="true" />{u.ville}</p>}
        {u.description && <p className="mt-2 mb-5 line-clamp-3 text-[0.9375rem] text-muted">{u.description}</p>}
        <div className="mt-auto flex items-center justify-between gap-3">
          <span className="font-semibold">{Number(u.stats_ecoles) ? plural(Number(u.stats_ecoles), 'école') : 'Voir les écoles'}</span>
          <Go />
        </div>
      </div>
    </li>
  );
}

export function DomainTile({ domaine, count }: { domaine: keyof typeof DOMAINES_ETUDE; count: number }) {
  return (
    <li className="card relative isolate flex items-center gap-4 overflow-hidden p-4">
      <Carreau forme={FORME_DOMAINE[domaine]} className="absolute -right-3 -bottom-4 -z-10 h-16 text-soft" />
      <DomainIcon domaine={domaine} className="h-14 w-14" />
      <div className="min-w-0">
        <h3 className="text-lg"><Link to={`/filieres?domaine=${domaine}`} className="cover">{DOMAINES_ETUDE[domaine].label}</Link></h3>
        <p className="text-[0.9375rem] text-muted">{plural(count, 'filière')}</p>
      </div>
    </li>
  );
}
