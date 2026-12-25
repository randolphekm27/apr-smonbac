-- Le programme de « Productions et santé animales » citait encore l'EGR.
update public.filieres set programme_resume = replace(programme_resume, 'de l''EGR et', 'de l''EGESE et') where slug = 'productions-et-sante-animales';
