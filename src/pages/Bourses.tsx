import React from 'react';
import { OFFICIAL_PORTAL } from '../brand';
import { MoreLink, Notice, PageHead, Section } from '../components/ui';
import { useTitle } from '../lib/router';

const REGIMES = [
  { title: 'Bourse', who: 'Les mieux classés de la filière, dans la limite du quota.', pays: 'Études gratuites, plus une allocation versée par l’État.' },
  { title: 'Aide / FPP', who: 'Les candidats classés juste après les boursiers.', pays: 'Formation partiellement payante : l’État prend en charge une partie de la scolarité.' },
  { title: 'Titre payant', who: 'Les candidats au-delà des deux quotas, s’il reste des places.', pays: 'Tu paies les frais fixés par l’établissement.' },
];
const ETAPES = [
  'Après le bac, tu choisis trois filières sur le portail officiel.',
  'Tu es classé automatiquement, filière par filière, selon ta moyenne et les coefficients de ta série.',
  'Le résultat est publié sur le portail, puis tu t’inscris à l’université concernée.',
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
      <PageHead title="Bourses et aides aux études" intro="Au Bénin, les bourses publiques sont attribuées par classement national après le bac, filière par filière. Il n’y a pas de dossier séparé à déposer." />
      <div className="wrap">
        <div className="cells mb-14 md:grid-cols-3">
          {REGIMES.map((r) => (
            <div key={r.title} className="tile p-6">
              <h2 className="text-2xl">{r.title}</h2>
              <p className="mt-4 text-muted">Qui l’obtient</p><p>{r.who}</p>
              <p className="mt-4 text-muted">Ce que tu paies</p><p>{r.pays}</p>
            </div>
          ))}
        </div>

        <Section title="Comment ça se passe" action={<MoreLink to="/filieres">Voir les quotas par filière</MoreLink>}>
          <ol className="max-w-3xl border-t">
            {ETAPES.map((e, i) => <li key={i} className="flex gap-5 border-b py-4"><span className="w-5 shrink-0 text-muted">{i + 1}</span><span>{e}</span></li>)}
          </ol>
          <div className="mt-6 max-w-3xl">
            <Notice title="Changer de filière fait perdre la bourse">
              D’après le guide officiel, tout changement de filière après le classement entraîne la perte de la bourse ou de l’aide/FPP. Les dates d’ouverture sont annoncées sur <a className="link text-fg" href={OFFICIAL_PORTAL.url} target="_blank" rel="noreferrer">{OFFICIAL_PORTAL.label}</a>.
            </Notice>
          </div>
        </Section>

        <Section title="Papiers à préparer">
          <p className="mb-4 max-w-2xl text-muted">La liste exacte est à confirmer avec l’université, mais ces pièces sont presque toujours demandées.</p>
          <ul className="grid border-t sm:grid-cols-2 sm:gap-x-10">{PIECES.map((p) => <li key={p} className="border-b py-3">{p}</li>)}</ul>
        </Section>

        <Section title="Étudier à l’étranger">
          <p className="mb-4 max-w-2xl text-muted">Le Bénin a des accords de coopération avec plusieurs pays. Les places et les conditions changent chaque année.</p>
          <dl className="max-w-3xl border-t">
            {COOPERATION.map(([pays, detail]) => <div key={pays} className="grid gap-x-6 border-b py-3 sm:grid-cols-[13rem_1fr]"><dt className="font-semibold">{pays}</dt><dd className="text-muted">{detail}</dd></div>)}
          </dl>
          <p className="mt-6 max-w-2xl">Pour les modalités à jour, contacte la Direction des Bourses et Aides Universitaires (DBAU) du MESRS ou l’ambassade du pays.</p>
        </Section>
      </div>
    </>
  );
}
