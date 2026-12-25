import React from 'react';
import { Load, PageHead, Photo } from '../components/ui';
import { loadUniversities, useAsync } from '../lib/data';
import { Link, urls, useTitle } from '../lib/router';

export default function Universites() {
  useTitle('Universités');
  const state = useAsync(loadUniversities, []);
  return (
    <>
      <PageHead title="Universités et établissements" intro="Entre dans une université pour voir ses écoles, ses filières et ses contacts." />
      <div className="wrap">
        <Load state={state} what="les universités">
          {(list) => (
            <ul className="border-t">
              {list.map((u) => (
                <li key={u.id} className={`row grid gap-5 py-6 md:gap-8 md:px-3 ${u.banner_url || u.logo_url ? 'sm:grid-cols-[14rem_1fr]' : ''}`}>
                  <Photo src={u.banner_url || u.logo_url} sizes="(min-width: 640px) 14rem, 100vw" className="aspect-[3/2] w-full" />
                  <div>
                    <h2 className="text-2xl"><Link to={urls.university(u.slug)} className="cover">{u.nom}</Link></h2>
                    {u.description && <p className="mt-2 line-clamp-3 max-w-2xl text-muted">{u.description}</p>}
                    <p className="mt-3 text-[0.9375rem]">
                      {[u.ville, u.stats_etudiants && `Étudiants : ${u.stats_etudiants}`, u.stats_ecoles && `Écoles : ${u.stats_ecoles}`].filter(Boolean).join(' · ')}
                    </p>
                  </div>
                </li>
              ))}
            </ul>
          )}
        </Load>
      </div>
    </>
  );
}
