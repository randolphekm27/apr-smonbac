import React, { useState } from 'react';
import { Printer } from 'lucide-react';
import { PageHead, Section } from '../components/ui';
import { useTitle } from '../lib/router';

const PISTES = [
  ['Sèmè City', 'Le pôle d’innovation de Cotonou accueille des startups et des programmes tech. Regarde les périodes d’ouverture sur leur site.'],
  ['Les entreprises de ta ville', 'Beaucoup de stages d’observation s’obtiennent par candidature spontanée. Cible des entreprises proches et dépose ton dossier.'],
  ['Ton entourage', 'Parents, enseignants, anciens élèves de ton lycée : dis-leur précisément ce que tu cherches.'],
  ['Ton université', 'Les écoles professionnelles (EPAC, ENEAM, IUT…) ont souvent des partenaires pour les stages du cursus.'],
];
const CONSEILS = [
  ['Une page suffit', 'Tu débutes : mets en avant tes projets, tes responsabilités (délégué, club) et ce que tu sais faire.'],
  ['Fais relire', 'Les fautes d’orthographe donnent une mauvaise première impression. Demande une relecture.'],
  ['Adapte ta lettre', 'Explique pourquoi cette entreprise, et ce que tu veux y apprendre.'],
  ['Relance', 'Sans réponse après 10 à 15 jours, rappelle poliment.'],
];

const CHAMPS = [
  { key: 'nom', label: 'Nom et prénoms', placeholder: 'Koffi Marc Sossou' },
  { key: 'titre', label: 'Formation ou poste visé', placeholder: 'Étudiant en informatique, stage d’observation' },
  { key: 'contact', label: 'Téléphone, e-mail, ville', placeholder: '01 00 00 00 00, nom@exemple.com, Cotonou' },
  { key: 'objectif', label: 'Ton objectif en deux phrases', long: 3 },
  { key: 'formation', label: 'Formation (une par ligne)', placeholder: 'Bac série D, 2026, CEG de…', long: 3 },
  { key: 'experience', label: 'Projets et expériences (un par ligne)', placeholder: 'Délégué de classe, 2025-2026', long: 3 },
  { key: 'competences', label: 'Compétences et langues (une par ligne)', placeholder: 'Word et Excel', long: 3 },
];
const lines = (text = '') => text.split('\n').map((l) => l.trim()).filter(Boolean);

export default function Stages() {
  useTitle('Stages et CV');
  const [cv, setCv] = useState<Record<string, string>>({});
  const ready = !!cv.nom?.trim() && !!cv.titre?.trim();
  return (
    <>
      <div className="no-print">
        <PageHead title="Stages et premier CV" intro="Où demander un stage, comment te présenter, et un CV prêt à imprimer en quelques minutes." />
        <div className="wrap">
          <Section title="Où chercher">
            <dl className="grid gap-4 md:grid-cols-2">
              {PISTES.map(([t, d]) => <div key={t} className="card p-6 md:p-8"><dt className="font-display text-xl font-bold">{t}</dt><dd className="mt-2 text-muted">{d}</dd></div>)}
            </dl>
          </Section>
          <Section title="Avant d’envoyer ton dossier">
            <div className="grid gap-4 sm:grid-cols-2 lg:grid-cols-4">
              {CONSEILS.map(([t, d]) => <div key={t} className="rounded-[1.75rem] bg-soft p-6"><h3>{t}</h3><p className="mt-2">{d}</p></div>)}
            </div>
          </Section>
        </div>
      </div>

      <section className="wrap" id="cv">
        <div className="no-print pt-8 pb-6 md:pt-12">
          <h2>Crée ton CV</h2>
          <p className="mt-3 max-w-2xl text-muted">Remplis ce que tu as : les parties vides n’apparaissent pas. Rien n’est envoyé ni enregistré.</p>
        </div>
        <div className="grid items-start gap-10 lg:grid-cols-2 print:block">
          <form className="card no-print space-y-5 p-5 md:p-8" onSubmit={(e) => { e.preventDefault(); window.print(); }}>
            {CHAMPS.map((c) => {
              const props = {
                className: 'field', value: cv[c.key] || '', placeholder: c.placeholder,
                onChange: (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) => setCv({ ...cv, [c.key]: e.target.value }),
              };
              return (
                <label key={c.key} className="block">
                  <span className="mb-1.5 block font-semibold">{c.label}</span>
                  {c.long ? <textarea rows={c.long} {...props} /> : <input type="text" {...props} />}
                </label>
              );
            })}
            <button type="submit" className="btn btn-full w-full" disabled={!ready} style={ready ? undefined : { opacity: 0.55 }}>
              <Printer className="h-5 w-5" aria-hidden="true" /> Imprimer ou enregistrer en PDF
            </button>
            {!ready && <p className="text-[0.9375rem] text-muted">Indique au moins ton nom et la formation visée.</p>}
          </form>

          <div aria-label="Aperçu du CV" role="region" className="min-h-[34rem] rounded-[1.75rem] bg-white p-7 text-black shadow-(--shadow-up) md:p-10 lg:sticky lg:top-24 print:shadow-none print:min-h-0 print:border-0 print:p-0">
            <p className="text-3xl leading-tight font-semibold">{cv.nom || 'Ton nom'}</p>
            <p className="mt-1 text-lg">{cv.titre || 'Formation ou poste visé'}</p>
            {cv.contact && <p className="mt-2 text-[0.9375rem]">{cv.contact}</p>}
            {cv.objectif && <p className="mt-5 border-t border-black pt-5 whitespace-pre-line">{cv.objectif}</p>}
            {[['Formation', cv.formation], ['Projets et expériences', cv.experience], ['Compétences et langues', cv.competences]].map(([title, text]) =>
              lines(text).length ? (
                <div key={title} className="mt-5 border-t border-black pt-4">
                  <p className="font-semibold">{title}</p>
                  <ul className="mt-2 list-disc space-y-1 pl-5">{lines(text).map((l, i) => <li key={i}>{l}</li>)}</ul>
                </div>
              ) : null,
            )}
          </div>
        </div>
      </section>
    </>
  );
}
