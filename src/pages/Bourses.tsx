import React from 'react';
import { Check } from 'lucide-react';
import { OFFICIAL_PORTAL } from '../brand';
import { MoreLink, Notice, PageHead, Section } from '../components/ui';
import { useTitle } from '../lib/router';

const REGIMES = [
  { title: 'Bourse', who: 'Les mieux classés de la filière.', pays: 'Rien. L’État te verse aussi une allocation.' },
  { title: 'Aide / FPP', who: 'Ceux classés juste après.', pays: 'Une partie. L’État paie le reste.' },
  { title: 'Titre payant', who: 'Les suivants, s’il reste des places.', pays: 'Tous les frais de l’école.' },
];
const ETAPES = [
  'Choisis trois filières sur le portail officiel.',
  'Tu es classé dans chaque filière selon ta moyenne.',
  'Regarde ton résultat, puis inscris-toi à l’université.',
];
const PIECES = ['Certificat de nationalité béninoise', 'Extrait d’acte de naissance', 'Attestation et relevé de notes du bac', 'Photos d’identité récentes', 'Certificat médical d’aptitude', 'Justificatif de domicile des parents ou tuteurs'];
const COOPERATION = [
  ['Maroc', 'Filières scientifiques, médicales et d’ingénierie'],
  ['Algérie', 'Filières scientifiques et technologiques'],
  ['Chine (bourses CSC)', 'Toutes disciplines'],
];

export default function Bourses() {
  useTitle('Bourses');
  return (
    <>
      <PageHead title="Bourses et aides aux études" intro="Les bourses vont aux mieux classés de chaque filière. Pas de dossier à déposer." />
      <div className="wrap">
        <div className="grid gap-4 md:grid-cols-3">
          {REGIMES.map((r, i) => (
            <div key={r.title} className="card p-6 md:p-8">
              <h2 className={`tone tone-${['emeraude', 'safran', 'corail'][i]} -mx-2 -mt-2 inline-block rounded-full px-5 py-2 text-2xl md:-mx-3`}>{r.title}</h2>
              <p className="mt-4 text-muted">Qui l’obtient</p><p>{r.who}</p>
              <p className="mt-4 text-muted">Ce que tu paies</p><p>{r.pays}</p>
            </div>
          ))}
        </div>

        <Section title="Comment ça se passe" action={<MoreLink to="/filieres">Voir les quotas par filière</MoreLink>}>
          <ol className="grid gap-4 md:grid-cols-3">
            {ETAPES.map((e, i) => <li key={i} className="card p-6"><span className="mb-4 flex h-10 w-10 items-center justify-center rounded-full bg-accent font-display text-lg font-bold text-white">{i + 1}</span>{e}</li>)}
          </ol>
          <div className="mt-4">
            <Notice title="Changer de filière fait perdre la bourse">
              Après le classement, un changement de filière te fait perdre ta bourse ou ton aide. Les dates sont sur <a className="link" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>.
            </Notice>
          </div>
        </Section>

        <Section title="Papiers à préparer">
          <p className="mb-4 max-w-2xl text-muted">Demandés presque partout. Vérifie la liste avec ton université.</p>
          <ul className="grid gap-3 sm:grid-cols-2 lg:grid-cols-3">{PIECES.map((p) => <li key={p} className="card flex items-center gap-3 p-4"><Check className="h-6 w-6 shrink-0 rounded-full bg-soft p-1 text-accent-text" strokeWidth={3} aria-hidden="true" />{p}</li>)}</ul>
        </Section>

        <Section title="Étudier à l’étranger">
          <p className="mb-4 max-w-2xl text-muted">Le Bénin a des accords avec ces pays. Les places changent chaque année.</p>
          <dl className="grid gap-4 md:grid-cols-3">
            {COOPERATION.map(([pays, detail]) => <div key={pays} className="card p-6"><dt className="font-display text-xl font-bold">{pays}</dt><dd className="text-muted">{detail}</dd></div>)}
          </dl>
          <p className="mt-6 max-w-2xl">Pour t’informer, contacte la Direction des Bourses (DBAU) ou l’ambassade du pays.</p>
        </Section>
      </div>
    </>
  );
}
