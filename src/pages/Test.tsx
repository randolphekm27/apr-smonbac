import React, { useEffect, useRef, useState } from 'react';
import { DomainTile } from '../components/cards';
import { DOMAINE_FOND, Objet } from '../components/Dessins';
import { PageHead } from '../components/ui';
import { loadMajors, useAsync } from '../lib/data';
import { DomaineEtude } from '../lib/domaines';
import { useTitle } from '../lib/router';

type D = DomaineEtude;
const QUESTIONS: { q: string; r: [string, D, D][] }[] = [
  { q: 'Un samedi libre, tu fais quoi ?', r: [['Je répare ou je fabrique un truc', 'ingenierie', 'numerique'], ['Je lis, je chante ou je filme', 'langues', 'humaines'], ['Je bouge, je joue, j’entraîne les petits', 'sport', 'sante'], ['Je vends ou j’organise quelque chose', 'economie', 'droit'], ['Je suis dehors, au champ ou au bord de l’eau', 'agriculture', 'environnement']] },
  { q: 'Quelle matière passe le plus vite ?', r: [['Les maths ou la physique', 'sciences', 'ingenierie'], ['La SVT', 'sante', 'agriculture'], ['Le français ou les langues', 'langues', 'droit'], ['L’histoire, la géo ou la philo', 'humaines', 'droit'], ['L’économie ou la compta', 'economie', 'numerique']] },
  { q: 'Un ami a un problème. Tu…', r: [['l’écoutes longtemps', 'humaines', 'sante'], ['cherches qui a raison', 'droit', 'langues'], ['calcules une solution', 'economie', 'sciences'], ['règles la panne toi-même', 'numerique', 'ingenierie'], ['l’emmènes prendre l’air', 'sport', 'environnement']] },
  { q: 'Où te vois-tu travailler ?', r: [['Dans un hôpital ou un labo', 'sante', 'sciences'], ['Devant un écran', 'numerique', 'economie'], ['Sur un chantier ou dans un atelier', 'ingenierie', 'environnement'], ['Dans une ferme ou en forêt', 'agriculture', 'environnement'], ['Face à un public ou à une classe', 'langues', 'humaines']] },
  { q: 'De quoi serais-tu fier plus tard ?', r: [['D’avoir soigné des gens', 'sante', 'humaines'], ['D’avoir défendu une cause juste', 'droit', 'humaines'], ['D’avoir protégé l’eau et la nature', 'environnement', 'agriculture'], ['D’avoir monté mon affaire', 'economie', 'numerique'], ['D’avoir découvert quelque chose', 'sciences', 'numerique']] },
];

export default function Test() {
  useTitle('Petit test');
  const [reponses, setReponses] = useState<number[]>([]);
  const titre = useRef<HTMLHeadingElement>(null);
  const majors = useAsync(loadMajors, []);
  useEffect(() => { if (reponses.length) titre.current?.focus(); }, [reponses.length]);

  const n = reponses.length;
  const points = new Map<D, number>();
  reponses.forEach((r, i) => {
    const [, a, b] = QUESTIONS[i].r[r];
    points.set(a, (points.get(a) || 0) + 2);
    points.set(b, (points.get(b) || 0) + 1);
  });
  const top = [...points].sort((a, b) => b[1] - a[1]).slice(0, 3).map(([d]) => d);
  const question = QUESTIONS[n];

  return (
    <>
      <PageHead domaine={top[0] ?? 'humaines'} title="Qu’est-ce qui te ressemble ?" intro="Cinq questions, aucune mauvaise réponse. C’est une piste pour commencer, pas une décision." />
      <div className="wrap pb-6">
        {question ? (
          <div className="mx-auto max-w-3xl">
            <p className="text-muted">Question {n + 1} sur {QUESTIONS.length}</p>
            <div aria-hidden="true" className="mt-2 h-3 overflow-hidden rounded-full bg-soft"><div className="h-full rounded-full bg-accent transition-[width] duration-500 ease-out-expo" style={{ width: `${((n + 1) / QUESTIONS.length) * 100}%` }} /></div>
            <h2 ref={titre} tabIndex={-1} className="mt-8 outline-none">{question.q}</h2>
            <ul className="mt-6 grid gap-3">
              {question.r.map(([texte, d], i) => (
                <li key={texte}>
                  <button type="button" onClick={() => setReponses([...reponses, i])} className="card flex w-full items-center gap-4 p-3 text-left text-xl leading-snug font-semibold transition-[background-color,transform] duration-200 hover:bg-soft active:scale-[.98]">
                    <span style={{ background: DOMAINE_FOND[d].fond }} className="block h-16 w-16 shrink-0 rounded-2xl p-1.5"><Objet domaine={d} className="h-full w-full" /></span>
                    {texte}
                  </button>
                </li>
              ))}
            </ul>
            {n > 0 && <button type="button" className="link mt-6 min-h-11" onClick={() => setReponses(reponses.slice(0, -1))}>Revenir à la question d’avant</button>}
          </div>
        ) : (
          <>
            <h2 ref={titre} tabIndex={-1} className="outline-none">Tu pourrais aimer</h2>
            <p className="mt-3 mb-7 max-w-2xl text-xl leading-snug">Ouvre un domaine et lis deux ou trois fiches. Tu sauras vite si ça te parle.</p>
            <ul className="grid gap-3 md:grid-cols-3 md:gap-4">
              {top.map((d) => <DomainTile key={d} domaine={d} count={majors.data?.filter((m) => m.domaine === d).length || 0} />)}
            </ul>
            <button type="button" className="btn mt-8" onClick={() => setReponses([])}>Refaire le test</button>
          </>
        )}
      </div>
    </>
  );
}
