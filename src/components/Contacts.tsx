import React from 'react';

export function Contacts({ address, phone, email, site }: {
  address?: string | null; phone?: string | null; email?: string | null; site?: string | null;
}) {
  const rows: [string, React.ReactNode][] = [];
  if (address) rows.push(['Adresse', address]);
  if (phone) rows.push(['Téléphone', <a className="link" href={`tel:${phone.split(/[/,;]/)[0].replace(/[^\d+]/g, '')}`}>{phone}</a>]);
  if (email) rows.push(['E-mail', <a className="link break-all" href={`mailto:${email.trim()}`}>{email}</a>]);
  if (site) rows.push(['Site web', <a className="link break-all" href={/^https?:\/\//i.test(site) ? site : `https://${site}`} target="_blank" rel="noreferrer">{site}</a>]);
  if (!rows.length) return <p className="card max-w-3xl p-6 md:p-8">Aucun contact n’est donné dans le guide officiel. Adresse-toi à la scolarité de l’établissement.</p>;
  return (
    <dl className="card max-w-3xl space-y-4 p-6 md:p-8">
      {rows.map(([label, value]) => (
        <div key={label} className="grid gap-x-6 sm:grid-cols-[9rem_1fr]"><dt className="text-muted">{label}</dt><dd>{value}</dd></div>
      ))}
    </dl>
  );
}
