import React, { useEffect, useRef, useState } from 'react';
import { Idea, IDEAS } from '../content/ideas';
import { Filters, Load, NotFound, PageHead, RichText, SaveButton, Select, ShareButton } from '../components/ui';
import { matches, plural, useAsync } from '../lib/data';
import { BESOINS, Besoin, Domaine, DOMAINES, Etape, ETAPES, loadProject, loadProjects, NewProject, Project, submitProject } from '../lib/projects';
import { Link, setQuery, urls, useLocation, useTitle } from '../lib/router';
import { readStore, writeStore } from '../lib/storage';

const entries = <K extends string>(o: Record<K, string>) => Object.entries(o) as [K, string][];

export function ProjectTile({ project: p }: { project: Project }) {
  return (
    <article className="card flex flex-col p-6">
      <p className="flex flex-wrap items-center gap-2 text-[0.9375rem]">
        <span className={`chip ${p.etape === 'realise' ? 'chip-full' : ''}`}>{ETAPES[p.etape]}</span>
        <span className="text-muted">{DOMAINES[p.domaine]}</span>
      </p>
      <h3 className="mt-4 text-xl"><Link to={urls.project(p.id)} className="cover">{p.titre}</Link></h3>
      <p className="mt-2 mb-5 text-muted">{p.resume}</p>
      <div className="mt-auto text-[0.9375rem]">
        {p.besoins.length > 0 && <p>Cherche {p.besoins.map((b) => BESOINS[b].toLowerCase()).join(', ')}</p>}
        <p className="text-muted">Par {[p.auteur_nom, p.ville].filter(Boolean).join(', ')}</p>
      </div>
    </article>
  );
}

export function IdeaTile({ idea }: { idea: Idea }) {
  return (
    <article className="card flex flex-col p-6">
      <p><span className="chip">{DOMAINES[idea.domaine]}</span></p>
      <h3 className="mt-4 text-xl"><Link to={`/projets/idees#${idea.slug}`} className="cover">{idea.titre}</Link></h3>
      <p className="mt-2 text-muted">{idea.probleme}</p>
    </article>
  );
}

function Tabs({ current }: { current: 'projets' | 'idees' }) {
  const tab = 'flex min-h-12 items-center rounded-full px-2.5 text-[0.9375rem] font-semibold whitespace-nowrap min-[23rem]:px-4 sm:px-5 sm:text-base transition-colors hover:bg-soft aria-[current=page]:bg-accent aria-[current=page]:text-white';
  return (
    <nav aria-label="Projets et idées" className="mb-6">
      <ul className="inline-flex gap-1 rounded-full bg-surface p-1.5 shadow-(--shadow)">
        <li><Link to="/projets" className={tab} aria-current={current === 'projets' ? 'page' : undefined}>Projets partagés</Link></li>
        <li><Link to="/projets/idees" className={tab} aria-current={current === 'idees' ? 'page' : undefined}>Idées à lancer</Link></li>
      </ul>
    </nav>
  );
}

export function Projets() {
  useTitle('Projets partagés');
  const state = useAsync(() => loadProjects(), []);
  const { query } = useLocation();
  const [q, domaine, etape, besoin] = ['q', 'domaine', 'etape', 'besoin'].map((k) => query.get(k) || '');
  return (
    <>
      <PageHead title="Montre ce que tu construis" intro="Des élèves et des étudiants présentent leurs projets, trouvent des équipiers et reçoivent des avis.">
        <Link to="/projets/partager" className="btn btn-full mt-7">Partager un projet</Link>
      </PageHead>
      <div className="wrap">
        <Tabs current="projets" />
        <Load state={state} what="les projets">
          {(projects) => {
            if (!projects.length) {
              return (
                <div className="card p-6 md:p-10">
                  <h2 className="text-2xl">Sois le premier à te lancer</h2>
                  <p className="mt-2 mb-6 max-w-xl text-muted">Aucun projet n’est encore publié. Une simple idée suffit pour commencer.</p>
                  <div className="flex flex-wrap gap-3">
                    <Link to="/projets/partager" className="btn btn-full">Partager un projet</Link>
                    <Link to="/projets/idees" className="btn">Voir des idées</Link>
                  </div>
                </div>
              );
            }
            const found = projects.filter((p) =>
              (!q.trim() || matches(q, p.titre, p.resume, p.auteur_nom, p.auteur_parcours, p.ville)) &&
              (!domaine || p.domaine === domaine) && (!etape || p.etape === etape) && (!besoin || p.besoins.includes(besoin as Besoin)));
            return (
              <>
                <form role="search" onSubmit={(e) => e.preventDefault()} className="card space-y-4 p-4 md:p-6">
                  <label className="block">
                    <span className="mb-1.5 block text-[0.9375rem] font-semibold">Recherche</span>
                    <input type="search" className="field" value={q} onChange={(e) => setQuery({ q: e.target.value })} />
                  </label>
                  <Filters active={[domaine, etape, besoin].filter(Boolean).length} className="md:grid-cols-3">
                  <Select label="Domaine" all="Tous les domaines" value={domaine} onChange={(v) => setQuery({ domaine: v })} options={entries(DOMAINES)} />
                  <Select label="Étape" all="Toutes les étapes" value={etape} onChange={(v) => setQuery({ etape: v })} options={entries(ETAPES)} />
                  <Select label="Ils cherchent" all="Peu importe" value={besoin} onChange={(v) => setQuery({ besoin: v })} options={entries(BESOINS)} />
                  </Filters>
                </form>
                <div className="my-6 flex min-h-11 flex-wrap items-center justify-between gap-3">
                  <p role="status" className="font-display text-xl font-bold">{found.length ? plural(found.length, 'projet') : 'Aucun projet ne correspond'}</p>
                  {(q || domaine || etape || besoin) && <button type="button" className="link min-h-11" onClick={() => setQuery({ q: '', domaine: '', etape: '', besoin: '' })}>Effacer les filtres</button>}
                </div>
                <h2 className="sr-only">Liste des projets</h2>
                <div className="grid gap-4 md:grid-cols-2 lg:grid-cols-3">
                  {found.map((p) => <ProjectTile key={p.id} project={p} />)}
                </div>
              </>
            );
          }}
        </Load>
      </div>
    </>
  );
}

export function Idees() {
  useTitle('Idées à lancer');
  const { query } = useLocation();
  const domaine = query.get('domaine') || '';
  const list = IDEAS.filter((i) => !domaine || i.domaine === domaine);
  // Ouvre l'idée visée par le lien (…/idees#compost-ecole)
  useEffect(() => {
    const target = document.getElementById(window.location.hash.slice(1));
    if (target instanceof HTMLDetailsElement) {
      target.open = true;
      target.scrollIntoView({ block: 'start' });
    }
  }, []);
  return (
    <>
      <PageHead title="Des idées à lancer" intro="Elles sont libres : prends-en une, adapte-la à ton quartier, puis partage ton avancée." />
      <div className="wrap">
        <Tabs current="idees" />
        <div className="mb-8 max-w-sm">
          <Select label="Domaine" all="Tous les domaines" value={domaine} onChange={(v) => setQuery({ domaine: v })} options={entries(DOMAINES)} />
        </div>
        <div className="rows">
          {list.map((idea) => (
            <details key={idea.slug} id={idea.slug} className="card overflow-hidden">
              <summary className="grid gap-x-8 gap-y-1 p-5 md:grid-cols-[1fr_16rem_auto] md:items-center md:px-8">
                <h2 className="text-xl">{idea.titre}</h2>
                <span className="text-[0.9375rem] text-muted">{DOMAINES[idea.domaine]}</span>
                <span className="link text-[0.9375rem] md:w-14 md:text-right"><span className="when-closed">Ouvrir</span><span className="when-open">Fermer</span></span>
              </summary>
              <div className="grid gap-8 px-5 pb-7 md:px-8 md:pb-9 lg:grid-cols-2">
                <div>
                  <h3 className="mb-1">Le problème</h3><p className="text-muted">{idea.probleme}</p>
                  <h3 className="mt-5 mb-1">L’idée</h3><p className="text-muted">{idea.idee}</p>
                  <h3 className="mt-5 mb-1">Utile de savoir faire</h3><p className="text-muted">{idea.competences.join(', ')}</p>
                </div>
                <div>
                  <h3 className="mb-2">Les trois premiers pas</h3>
                  <ol className="grid gap-2">{idea.premiersPas.map((p, i) => <li key={i} className="flex items-center gap-4 rounded-2xl bg-bg p-3"><span className="flex h-9 w-9 shrink-0 items-center justify-center rounded-full bg-accent font-display font-bold text-white">{i + 1}</span>{p}</li>)}</ol>
                  <Link to={`/projets/partager?idee=${idea.slug}`} className="btn btn-full mt-6">Je me lance avec cette idée</Link>
                </div>
              </div>
            </details>
          ))}
          {!list.length && <p role="status" className="py-8 text-muted">Pas encore d’idée dans ce domaine.</p>}
        </div>
      </div>
    </>
  );
}

// Le contact est un texte libre : on en fait un lien seulement quand c'est sûr.
function Contact({ value }: { value: string }) {
  const v = value.trim();
  if (/^[^\s@]+@[^\s@]+\.[^\s@]+$/.test(v)) return <a className="link break-all" href={`mailto:${v}`}>{v}</a>;
  if (/^\+?[\d\s.-]{8,}$/.test(v)) return <a className="link" href={`tel:${v.replace(/[^\d+]/g, '')}`}>{v}</a>;
  return <>{v}</>;
}

export function Projet({ id }: { id: string }) {
  const state = useAsync(() => loadProject(id), [id]);
  useTitle(state.data?.titre ?? 'Projet');
  if (state.status !== 'ready') return <div className="wrap py-14"><Load state={state} what="ce projet">{() => null}</Load></div>;
  const p = state.data;
  if (!p) return <NotFound what="Ce projet" to="/projets" label="Voir les projets" />;
  const facts: [string, React.ReactNode][] = [
    ['Étape', ETAPES[p.etape]],
    ['Domaine', DOMAINES[p.domaine]],
    ['Porté par', [p.auteur_nom, p.auteur_parcours].filter(Boolean).join(', ')],
    ['Ville', p.ville],
    ['Recherche', p.besoins.map((b) => BESOINS[b]).join(', ')],
    ['Lien', p.lien && /^https?:\/\//i.test(p.lien) && <a className="link break-all" href={p.lien} target="_blank" rel="noreferrer nofollow ugc">{p.lien.replace(/^https?:\/\//i, '')}</a>],
    ['Contact', p.contact && <Contact value={p.contact} />],
  ];
  return (
    <>
      <PageHead title={p.titre} intro={p.resume} crumbs={[{ label: 'Projets', to: '/projets' }]}>
        <div className="mt-7 flex flex-wrap gap-3">
          <SaveButton item={{ kind: 'projet', id: p.id, title: p.titre, detail: `Par ${p.auteur_nom}` }} />
          <ShareButton title={p.titre} />
        </div>
      </PageHead>
      <div className="wrap grid items-start gap-4 lg:grid-cols-[1fr_22rem]">
        <div className="card p-6 md:p-10">
          <h2 className="mb-5">Le projet</h2>
          <RichText text={p.description} />
        </div>
        <div className="card p-6 md:p-8">
          <dl className="space-y-4">
            {facts.filter(([, v]) => v).map(([label, v]) => <div key={label} ><dt className="text-[0.9375rem] text-muted">{label}</dt><dd className="font-semibold">{v}</dd></div>)}
          </dl>
          <p className="mt-5 text-[0.9375rem] text-muted">N’envoie jamais d’argent à quelqu’un que tu n’as pas rencontré, et choisis un lieu public pour un premier rendez-vous.</p>
        </div>
      </div>
    </>
  );
}

type Form = Record<'titre' | 'resume' | 'description' | 'auteur_nom' | 'auteur_parcours' | 'ville' | 'lien' | 'contact', string> & {
  domaine: Domaine | ''; etape: Etape | ''; besoins: Besoin[];
};
const EMPTY: Form = { titre: '', resume: '', description: '', auteur_nom: '', auteur_parcours: '', ville: '', lien: '', contact: '', domaine: '', etape: '', besoins: [] };
type Errors = Partial<Record<keyof Form, string>>;

function check(f: Form): Errors {
  const e: Errors = {};
  const len = (k: 'titre' | 'resume' | 'description' | 'auteur_nom') => f[k].trim().length;
  if (len('titre') < 4) e.titre = 'Donne un nom d’au moins 4 caractères.';
  if (len('resume') < 20) e.resume = 'Écris une phrase d’au moins 20 caractères.';
  if (!f.etape) e.etape = 'Indique où en est le projet.';
  if (!f.domaine) e.domaine = 'Choisis un domaine.';
  if (len('description') < 40) e.description = 'Explique en au moins 40 caractères.';
  if (f.lien.trim() && !/^(https?:\/\/)?[^\s/]+\.[^\s]{2,}$/i.test(f.lien.trim())) e.lien = 'Cette adresse ne semble pas valide. Exemple : exemple.com/mon-projet';
  if (len('auteur_nom') < 2) e.auteur_nom = 'Indique ton prénom ou un pseudo.';
  return e;
}

export function PartagerProjet() {
  useTitle('Partager un projet');
  const { query } = useLocation();
  const idea = IDEAS.find((i) => i.slug === query.get('idee'));
  const [form, setForm] = useState<Form>(() =>
    idea
      ? { ...EMPTY, titre: idea.titre.slice(0, 90), domaine: idea.domaine, etape: 'idee', description: `Le problème : ${idea.probleme}\n\nMon idée : ${idea.idee}\n\nChez moi, je veux commencer par : ` }
      : { ...EMPTY, ...readStore<Partial<Form>>('brouillon-projet', {}) });
  const [errors, setErrors] = useState<Errors>({});
  const [status, setStatus] = useState<'edit' | 'sending' | 'failed' | 'sent'>('edit');
  const trap = useRef<HTMLInputElement>(null);
  const done = useRef<HTMLHeadingElement>(null);

  // Brouillon gardé sur l'appareil : une coupure ou un appel n'efface pas le texte.
  useEffect(() => { if (status !== 'sent') writeStore('brouillon-projet', form); }, [form, status]);
  useEffect(() => { if (status === 'sent') { window.scrollTo(0, 0); done.current?.focus(); } }, [status]);

  const set = <K extends keyof Form>(key: K, value: Form[K]) => {
    setForm((f) => ({ ...f, [key]: value }));
    setErrors((e) => ({ ...e, [key]: undefined }));
  };

  const submit = async (event: React.FormEvent) => {
    event.preventDefault();
    if (status === 'sending') return;
    const found = check(form);
    setErrors(found);
    const first = Object.keys(found)[0];
    if (first) { document.getElementById(`champ-${first}`)?.focus(); return; }
    setStatus('sending');
    const opt = (v: string) => v.trim() || null;
    const link = form.lien.trim();
    const project: NewProject = {
      titre: form.titre.trim(), resume: form.resume.trim(), description: form.description.trim(),
      domaine: form.domaine as Domaine, etape: form.etape as Etape, besoins: form.besoins,
      auteur_nom: form.auteur_nom.trim(), auteur_parcours: opt(form.auteur_parcours), ville: opt(form.ville),
      lien: link ? (/^https?:\/\//i.test(link) ? link : `https://${link}`) : null, contact: opt(form.contact),
    };
    try {
      if (!trap.current?.value) await submitProject(project); // champ piège rempli = robot
      writeStore('brouillon-projet', undefined);
      setStatus('sent');
    } catch (err) {
      console.error(err);
      setStatus('failed');
    }
  };

  if (status === 'sent') {
    return (
      <div className="wrap py-16">
        <h1 ref={done} tabIndex={-1} className="outline-none">C’est envoyé</h1>
        <p className="mt-5 max-w-xl text-lg text-muted">Ton projet sera relu avant d’apparaître dans la liste. Tu n’as rien d’autre à faire.</p>
        <div className="mt-8 flex flex-wrap gap-3">
          <Link to="/projets" className="btn btn-full">Voir les projets</Link>
          <button type="button" className="btn" onClick={() => { setForm(EMPTY); setStatus('edit'); }}>Partager un autre projet</button>
        </div>
      </div>
    );
  }

  const text = (key: Exclude<keyof Form, 'domaine' | 'etape' | 'besoins'>, label: string, o: { hint?: string; max: number; rows?: number; optional?: boolean; type?: string; count?: boolean; autoComplete?: string }) => {
    const describedBy = [o.hint && `aide-${key}`, errors[key] && `erreur-${key}`].filter(Boolean).join(' ') || undefined;
    const props = {
      id: `champ-${key}`, className: 'field', value: form[key], maxLength: o.max, autoComplete: o.autoComplete,
      'aria-invalid': !!errors[key], 'aria-describedby': describedBy, 'aria-required': !o.optional,
      onChange: (e: React.ChangeEvent<HTMLInputElement | HTMLTextAreaElement>) => set(key, e.target.value),
    };
    return (
      <div>
        <label htmlFor={`champ-${key}`} className="block font-semibold">{label}{o.optional && <span className="font-normal text-muted"> (facultatif)</span>}</label>
        {o.hint && <p id={`aide-${key}`} className="text-[0.9375rem] text-muted">{o.hint}</p>}
        <div className="mt-1.5">{o.rows ? <textarea rows={o.rows} {...props} /> : <input type={o.type || 'text'} {...props} />}</div>
        <FieldError id={`erreur-${key}`} text={errors[key]} />
        {o.count && <p className="mt-1 text-right text-[0.9375rem] text-muted">{form[key].length} / {o.max}</p>}
      </div>
    );
  };

  return (
    <>
      <PageHead title="Partage ton projet" intro="Une idée, un prototype ou un projet terminé : tout compte. Pas de compte à créer." crumbs={[{ label: 'Projets', to: '/projets' }]} />
      <form className="wrap" noValidate onSubmit={submit}>
        <div className="mx-auto max-w-3xl">
          <fieldset className="card space-y-6 p-5 md:p-10">
            <legend className="sr-only">Le projet</legend>
            <h2>Le projet</h2>
            {text('titre', 'Nom du projet', { max: 90 })}
            {text('resume', 'En une phrase', { max: 200, rows: 2, count: true, hint: 'Pour qui, et pour résoudre quoi ?' })}
            <Choices legend="Étape" name="etape" id="champ-etape" error={errors.etape} options={entries(ETAPES)} selected={form.etape ? [form.etape] : []} onPick={(v) => set('etape', v)} />
            <div>
              <label htmlFor="champ-domaine" className="mb-1.5 block font-semibold">Domaine</label>
              <select id="champ-domaine" className="field" value={form.domaine} aria-required aria-invalid={!!errors.domaine} aria-describedby={errors.domaine && 'erreur-domaine'} onChange={(e) => set('domaine', e.target.value as Domaine)}>
                <option value="">Choisir…</option>
                {entries(DOMAINES).map(([v, l]) => <option key={v} value={v}>{l}</option>)}
              </select>
              <FieldError id="erreur-domaine" text={errors.domaine} />
            </div>
            {text('description', 'Description', { max: 4000, rows: 9, hint: 'Le problème, ta solution, ce qui est déjà fait et la prochaine étape.' })}
            {text('lien', 'Lien', { max: 290, optional: true, type: 'url', hint: 'Site, vidéo, photos ou dossier partagé.' })}
            <Choices legend="Ce que tu cherches" optional multiple name="besoins" id="champ-besoins" options={entries(BESOINS)} selected={form.besoins}
              onPick={(v) => set('besoins', form.besoins.includes(v) ? form.besoins.filter((b) => b !== v) : [...form.besoins, v])} />
          </fieldset>

          <fieldset className="card mt-4 space-y-6 p-5 md:p-10">
            <legend className="sr-only">Toi</legend>
            <h2>Toi</h2>
            {text('auteur_nom', 'Prénom ou pseudo', { max: 60, autoComplete: 'given-name' })}
            {text('auteur_parcours', 'Classe ou filière', { max: 120, optional: true })}
            {text('ville', 'Ville', { max: 60, optional: true })}
            {text('contact', 'Contact public', { max: 120, optional: true, hint: 'Visible par tout le monde. Préfère une adresse e-mail dédiée au projet. Si tu es mineur, demande l’accord d’un parent.' })}
            <div className="hidden" aria-hidden="true"><label>Ne pas remplir<input ref={trap} name="site_web" tabIndex={-1} autoComplete="off" /></label></div>
          </fieldset>

          {status === 'failed' && (
            <div role="alert" className="mt-6 rounded-3xl border-2 border-corail bg-surface p-5">
              <p className="font-semibold">L’envoi n’a pas marché.</p>
              <p className="text-muted">Ton texte est gardé sur cet appareil. Vérifie ta connexion et réessaie.</p>
            </div>
          )}
          <button type="submit" className="btn btn-full mt-8 w-full" aria-disabled={status === 'sending'}>{status === 'sending' ? 'Envoi…' : 'Envoyer mon projet'}</button>
          <p className="mt-3 text-[0.9375rem] text-muted">Chaque projet est relu avant publication.</p>
        </div>
      </form>
    </>
  );
}

function FieldError({ id, text }: { id: string; text?: string }) {
  return text ? <p id={id} className="mt-1.5 font-semibold"><span aria-hidden="true">⚠ </span>{text}</p> : null;
}

function Choices<K extends string>({ legend, name, id, options, selected, onPick, multiple, optional, error }: {
  legend: string; name: string; id: string; options: [K, string][]; selected: K[]; onPick: (v: K) => void; multiple?: boolean; optional?: boolean; error?: string;
}) {
  return (
    <fieldset aria-describedby={error && `erreur-${name}`}>
      <legend className="mb-2 font-semibold">{legend}{optional && <span className="font-normal text-muted"> (facultatif)</span>}</legend>
      <div className="flex flex-wrap gap-2.5">
        {options.map(([v, label], i) => (
          <label key={v} className="btn cursor-pointer font-normal has-checked:bg-accent has-checked:font-semibold has-checked:text-white has-focus-visible:outline-3 has-focus-visible:outline-offset-3 has-focus-visible:outline-accent-text">
            <input id={i === 0 ? id : undefined} type={multiple ? 'checkbox' : 'radio'} name={name} className="sr-only" checked={selected.includes(v)} onChange={() => onPick(v)} />
            {label}
          </label>
        ))}
      </div>
      <FieldError id={`erreur-${name}`} text={error} />
    </fieldset>
  );
}
