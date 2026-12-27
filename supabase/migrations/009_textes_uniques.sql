-- Un texte propre à chaque filière et à chaque école, écrit pour être compris sans vocabulaire spécialisé.
-- Deux colonnes : la phrase d'accroche des listes et le conseil personnel de la fiche.
begin;
alter table public.filieres add column if not exists accroche text;
alter table public.filieres add column if not exists conseil text;

-- Ces deux textes étaient les mêmes partout : la page affiche désormais les chiffres de chaque filière.
update public.filieres set conditions_admission = null where conditions_admission like 'L''entrée se fait par %';
update public.filieres set cout_annuel_info = null where cout_annuel_info like 'Selon ton classement%';

-- Trois ans ne suffisent pas pour exercer : la page le dit clairement.
update public.filieres set duree_etudes = '3 ans, puis plusieurs années de plus' where slug in ('medecine-generale', 'medecine-humaine', 'pharmacie');

update public.filieres set accroche='Créer les logiciels et les applis que les entreprises utilisent tous les jours.', description='Derrière chaque caisse de supermarché, chaque appli bancaire, il y a une équipe qui a écrit du code. Ici, tu rejoins cette équipe : tu apprends à comprendre un besoin, à dessiner la solution, puis à la programmer et à la tester. Parmi les licences de l’IFRI, c’est la plus généraliste.', programme_resume='Deux ans pour les bases : algorithmique, programmation orientée objet, bases de données, réseaux. Puis tu passes à l’architecture logicielle et au travail en équipe agile, avec une vraie application à construire du début à la fin.', competences_visees='- Écrire un programme propre et le tester
- Organiser les données d’une entreprise dans une base
- Découper un gros projet pour avancer à plusieurs', conseil='Essaie de coder un petit programme avant de t’inscrire. Si chercher une erreur pendant une heure t’amuse, c’est bon signe.', debouches='Pour qui ? Tu aimes résoudre des problèmes étape par étape, et tu ne veux pas t’enfermer tout de suite dans une spécialité.
Le secteur qui recrute le plus : les entreprises de services informatiques et les directions informatiques d’entreprises de tous secteurs.
### Analyste et concepteur
Écouter le client, puis dessiner le logiciel avant que l’équipe le programme.
### Architecte logiciel
Décider comment les morceaux d’un gros logiciel s’emboîtent. On y vient avec de l’expérience.
### Administrateur de bases de données
Garder les données d’une banque ou d’un hôpital bien rangées, à jour et à l’abri.
### Développeur d’applications métiers
Écrire un logiciel fait exprès pour une entreprise : paie, stock, facturation.
### Auto-entreprenariat
Créer des logiciels pour tes propres clients. Beaucoup commencent avec une boutique ou une école du quartier.
### Évoluer dans sa carrière
Chef de projet informatique, architecte logiciel senior, ou fondateur d’une entreprise de services numériques.
### Poursuivre ses études
Master en Génie Logiciel, en Informatique, ou en Ingénierie des Systèmes d’Information.' where slug='genie-logiciel';
update public.filieres set accroche='Fabriquer des sites, des applis mobiles et des vidéos.', description='Un site beau mais lent, personne n’y revient. Une appli rapide mais moche non plus. Cette licence t’apprend à soigner les deux côtés : le code qui fait marcher la page et l’image qui donne envie d’y rester. Tu touches au web, au mobile, au montage vidéo et à la retouche d’image.', programme_resume='Après un tronc commun d’informatique, tu découvres le développement web et le design d’interfaces. La dernière année est consacrée aux applis mobiles, au montage et à la production multimédia, avec un stage en agence ou dans un média en ligne.', competences_visees='- Monter un site complet
- Dessiner un écran facile à utiliser au pouce
- Tourner et monter une courte vidéo', conseil='Commence à garder tes créations : affiches, vidéos, pages web. Un dossier de réalisations parle mieux qu’un long CV.', debouches='Pour qui ? Tu as un pied dans la technique et un pied dans la création, et tu refuses de choisir.
Le secteur qui recrute le plus : les agences de communication digitale et les médias qui se digitalisent au Bénin.
### Concepteur d’applications mobiles
Fabriquer l’appli que les gens garderont sur leur téléphone.
### Designer d’interfaces
Dessiner des écrans si clairs que personne n’a besoin de mode d’emploi.
### Monteur vidéo et multimédia
Monter des vidéos courtes ou longues pour un média, une marque ou un artiste.
### Technicien de web TV et web radio
Gérer le direct d’une radio ou d’une télé qui ne diffuse que sur internet.
### Évoluer dans sa carrière
Directeur artistique numérique, ou fondateur d’une agence de création digitale.
### Poursuivre ses études
Master en Multimédia, en Développement Web, ou en Communication Digitale.' where slug='internet-et-multimedia';
update public.filieres set accroche='Apprendre aux machines à repérer, prédire et décider à partir de données.', description='Comment une banque repère-t-elle un paiement suspect parmi des milliers ? Elle entraîne un modèle sur des exemples passés. C’est ce travail que tu apprends : préparer les données, entraîner la machine, vérifier qu’elle ne se trompe pas trop. Les maths y tiennent une grande place.', programme_resume='Le début est le même que pour les autres licences de l’IFRI : algorithmique, structures de données, réseaux. Tu glisses ensuite vers l’apprentissage automatique et les données massives, avec des projets qui vont de la collecte jusqu’à la présentation des résultats.', competences_visees='- Nettoyer un gros fichier de données
- Entraîner un modèle et mesurer ses erreurs
- Expliquer un résultat à quelqu’un qui n’est pas du métier', conseil='Ne lâche ni les probabilités ni l’algèbre en terminale : tu les retrouveras partout.', debouches='Pour qui ? Tu es à l’aise en maths, et les données t’attirent plus que les boutons et les menus.
Le secteur qui recrute le plus : les entreprises technologiques et les grandes structures (banques, télécoms, assurances) qui investissent dans l’analyse de données pour piloter leurs décisions.
### Développeur de solutions intelligentes
Créer une appli qui reconnaît une image, une voix ou une habitude d’achat.
### Analyste de données décisionnelles
Faire parler des milliers de chiffres pour aider un dirigeant à choisir.
### Architecte de données massives
Construire les grands entrepôts numériques où dorment des millions de données. Un métier d’expérience.
### Auto-entreprenariat
Monter ton propre service, par exemple un outil qui prévoit les ventes d’un commerçant.
### Évoluer dans sa carrière
Data scientist confirmé, ou responsable d’une équipe d’intelligence artificielle.
### Poursuivre ses études
Master en Intelligence Artificielle, en Sciences des Données, ou en Informatique, au Bénin ou à l’international.' where slug='intelligence-artificielle-ia';
update public.filieres set accroche='Donner un cerveau et une connexion aux objets du quotidien.', description='Imagine un capteur planté dans un champ, qui prévient par téléphone quand la terre est trop sèche. Pour le fabriquer, il faut souder, programmer et faire voyager l’information sans fil. Cette licence mélange donc l’électronique et l’informatique, un duo encore peu enseigné au Bénin.', programme_resume='Informatique générale et électronique appliquée d’abord. Viennent ensuite les microcontrôleurs, les protocoles sans fil et la domotique, jusqu’à la fabrication d’un objet connecté qui marche vraiment.', competences_visees='- Programmer un microcontrôleur
- Brancher un capteur et lire ses mesures
- Faire communiquer deux appareils sans fil', conseil='Une petite carte Arduino et quelques composants suffisent pour tester si ce monde te plaît.', debouches='Pour qui ? Tu démontes les appareils pour voir dedans, et tu aimerais aussi les programmer.
Le secteur qui recrute le plus : les entreprises technologiques et industrielles qui développent des solutions connectées (agriculture de précision, domotique, smart city).
### Concepteur de solutions embarquées
Dessiner le circuit et choisir les composants, avant même que quelqu’un écrive le programme.
### Développeur de solutions domotiques
Créer une maison qui allume, ferme ou prévient toute seule. On appelle cela la domotique.
### Concepteur de solutions électroniques
Dessiner le circuit et choisir les composants, avant même que quelqu’un écrive le programme.
### Auto-entreprenariat
Fabriquer et vendre tes propres objets connectés : alarme, arrosage automatique, suivi de température.
### Évoluer dans sa carrière
Ingénieur systèmes embarqués senior, ou fondateur d’une startup spécialisée en objets connectés.
### Poursuivre ses études
Master en Systèmes Embarqués, en Électronique, ou en Internet des Objets.' where slug='systemes-embarques-et-internet-des-objets-seiot';
update public.filieres set accroche='Protéger les données et les réseaux contre les pirates.', description='Pour bien fermer une porte, il faut savoir comment on la force. Tu étudies donc les attaques autant que les défenses : failles, intrusions, chiffrement des échanges. Banques et opérateurs télécoms cherchent ce profil, encore rare au Bénin.', programme_resume='Réseaux, systèmes et bases de données pour commencer. En dernière année : cryptographie, recherche de vulnérabilités, détection d’intrusions, avec des exercices d’audit et un stage en entreprise.', competences_visees='- Trouver les points faibles d’un réseau
- Chiffrer des échanges sensibles
- Réagir vite quand un système est attaqué', conseil='La règle d’or du métier : ne jamais tester un système sans l’accord de son propriétaire. Prends cette habitude dès maintenant.', debouches='Pour qui ? Tu remarques le détail qui cloche, et on peut te confier un secret.
Le secteur qui recrute le plus : les banques, les opérateurs de télécommunications, et les grandes entreprises soucieuses de protéger leurs données.
### Réseaux et systèmes informatiques
Garder un réseau d’entreprise en marche et fermer les portes aux intrus.
### Sécurité informatique
Attaquer un système pour de faux, afin de le réparer avant qu’un pirate ne l’attaque pour de vrai.
### Contrôle des systèmes d’information
Contrôler que les données d’une organisation sont exactes, protégées et bien utilisées.
### Évoluer dans sa carrière
Responsable de la sécurité des systèmes d’information (RSSI), ou consultant indépendant en cybersécurité.
### Poursuivre ses études
Master en Sécurité Informatique, en Cybersécurité, ou certifications professionnelles internationales (CEH, CISSP).' where slug='securite-informatique';
update public.filieres set accroche='Soigner toute une commune plutôt qu’un seul patient.', description='Vacciner un village avant l’épidémie, c’est éviter des centaines de consultations. La santé publique travaille ainsi, en amont. Tu apprends à lire les chiffres d’une maladie, à préparer une campagne de prévention et à organiser les équipes sur le terrain.', programme_resume='Tu croises sciences de la vie, sciences physiques et statistique sanitaire. S’y ajoutent l’épidémiologie, l’hygiène du milieu et la conduite de programmes de prévention.', competences_visees='- Lire une courbe d’épidémie
- Préparer une campagne de vaccination
- Parler d’hygiène sans faire la leçon', conseil='Ce n’est pas une formation de soignant. Si tu rêves d’être au chevet des malades, regarde plutôt du côté des soins infirmiers.', debouches='Pour qui ? La santé t’intéresse, mais tu préfères empêcher la maladie que faire des piqûres.
Le secteur qui recrute le plus aujourd’hui au Bénin : la surveillance épidémiologique et la santé communautaire, portées par les besoins croissants de prévention (paludisme, choléra, épidémies saisonnières) et de couverture sanitaire universelle.
### Santé communautaire et prévention
Aller de quartier en quartier vacciner, expliquer et prévenir.
### Surveillance épidémiologique
Suivre une maladie sur la carte, semaine après semaine, et donner l’alerte.
### Recherche en santé publique
Étudier la santé d’une population dans un institut, comme l’IRSP de Ouidah.
### Planification, suivi et évaluation de programmes
Vérifier qu’une campagne de vaccination a touché tous ceux qu’elle visait.
### Hygiène et assainissement du milieu
Contrôler la propreté des marchés, des écoles et des lieux publics.
### Évoluer dans sa carrière
Coordinateur de programme de santé, responsable d’une zone sanitaire, ou consultant pour des organisations internationales.
### Poursuivre ses études
Master en Santé Publique, en Épidémiologie, ou spécialisation en gestion de programmes de santé — souvent proposés par l’IRSP lui-même ou des écoles partenaires de la sous-région (EISMV Dakar, universités françaises).' where slug='sante-publique-polyvalente';
update public.filieres set accroche='Décider où passent les routes, les écoles et les quartiers de demain.', description='Pourquoi ce quartier est-il inondé chaque année alors que celui d’à côté reste sec ? La réponse est souvent sur une carte. À Adjarra, la géographie se vit comme un outil : tu enquêtes, tu cartographies, puis tu proposes comment mieux organiser la ville et la campagne, climat compris.', programme_resume='Géographie physique et humaine, cartographie et premiers pas en SIG, ces cartes numériques qu’on interroge. Tu avances ensuite vers l’aménagement, les risques naturels et l’assainissement urbain.', competences_visees='- Lire et construire une carte
- Mener une enquête de quartier
- Repérer une zone à risque', conseil='Promène-toi dans un quartier en construction et note ce qui manque : c’est déjà le métier.', debouches='Pour qui ? Tu regardes ta ville en te demandant pourquoi elle a grandi dans ce sens.
Le secteur qui recrute le plus aujourd’hui : l’enseignement (via les concours de l’éducation nationale), suivi de près par l’aménagement urbain, un domaine en pleine expansion avec l’urbanisation rapide des villes béninoises.
### Enseignement
Enseigner la géographie, après un concours ou une formation de professeur.
### Aménagement du territoire et urbanisme
Prévoir où la ville va s’étendre et réserver la place des routes et des écoles.
### Gestion des risques environnementaux et climatiques
Repérer sur une carte les quartiers que l’eau ou la mer menace.
### Recherche et institutions de recherche
Étudier la côte, la pluie ou les villes dans un laboratoire.
### Assainissement et gestion de l’eau
Aider une commune à placer ses caniveaux et ses points d’eau au bon endroit.
### Évoluer dans sa carrière
Chef de projet d’aménagement, responsable d’un service technique communal, ou consultant en urbanisme.
### Poursuivre ses études
Master en Géographie, en Aménagement du Territoire, ou en Urbanisme, au Bénin ou dans des écoles spécialisées de la sous-région et d’Europe francophone.' where slug='geographie-et-amenagement-du-territoire';
update public.filieres set accroche='Comprendre comment vivent les gens, en allant les écouter chez eux.', description='Un puits tout neuf que personne n’utilise : l’ingénieur s’étonne, le socio-anthropologue avait posé la question avant. Il a parlé aux familles et compris les habitudes. À la FLASH-Adjarra, tu apprends cette enquête de l’intérieur, avec un regard sur la culture et le patrimoine.', programme_resume='Les grands auteurs de la sociologie et de l’anthropologie, puis l’entretien et l’observation sur le terrain. La fin du parcours s’intéresse à la société béninoise et à la médiation du patrimoine.', competences_visees='- Conduire un entretien sans influencer
- Observer et prendre des notes utiles
- Expliquer une coutume à une équipe de projet', conseil='Il y a beaucoup à lire. Si tu aimes les récits de vie, tu ne verras pas le temps passer.', debouches='Pour qui ? Tu poses beaucoup de questions, et tu sais surtout te taire pour entendre la réponse.
Le secteur qui recrute le plus aujourd’hui : le développement communautaire et les ONG, qui ont constamment besoin de personnes capables de comprendre le contexte social avant de lancer un projet.
### Développement communautaire et ONG
Expliquer à une ONG comment vit vraiment la communauté qu’elle veut aider.
### Tourisme et médiation culturelle
Faire comprendre le vodoun, les royaumes et l’artisanat aux visiteurs, sans clichés.
### Enseignement
Enseigner au collège ou au lycée, après une formation complémentaire.
### Recherche en sciences sociales
Passer des mois à observer et à écouter un groupe pour le comprendre.
### Institutions publiques et administration
Apporter ton regard sur la société dans un ministère ou une mairie.
### Évoluer dans sa carrière
Chargé de projet dans une ONG internationale, consultant en anthropologie appliquée, ou responsable d’études sociales pour des bailleurs de fonds.
### Poursuivre ses études
Master en Sociologie, en Anthropologie, ou en Développement communautaire — au Bénin ou dans des universités partenaires en Afrique francophone et en Europe.' where slug='socio-anthropologie';
update public.filieres set accroche='L’anglais pour traduire, accueillir ou enseigner, côté Porto-Novo.', description='À quelques kilomètres d’Adjarra, le Nigeria parle anglais. Cette licence te donne une langue que tu peux utiliser presque aussitôt : traduire une conversation, guider des visiteurs, préparer un cours.', programme_resume='La langue écrite et parlée, la culture des pays anglophones et la traduction. Demande à la FLASH-Adjarra la liste exacte des cours de l’année.', competences_visees='- Tenir une vraie conversation
- Traduire dans les deux sens
- Présenter un lieu à des visiteurs', conseil='C’est l’une des filières qui offre le plus de places boursières au pays. Vérifie quand même le nombre de l’année avant de choisir.', debouches='Pour qui ? Tu passes déjà de l’anglais au français sans y penser quand tu regardes une série.
### Interprétariat
Traduire à l’oral pendant une réunion, une visite ou une vente, notamment avec des Nigérians tout proches.
### Tourisme
Guider des visiteurs anglophones à Porto-Novo, entre musées, marchés et lagune.
### Enseignement
Devenir professeur d’anglais, après une formation complémentaire ou un concours.' where slug='anglais-adjarra';
update public.filieres set accroche='Deux ans très intenses pour entrer en école d’ingénieurs.', description='La prépa ressemble à un entraînement de haut niveau : des maths, de la physique, un devoir, et on recommence. Tu n’en sors pas avec un métier, mais avec le niveau pour réussir un concours d’ingénieur ou rejoindre un master scientifique.', programme_resume='Première année : maths, physique-chimie et sciences de l’ingénieur à grande vitesse, avec des devoirs surveillés comme au concours. Seconde année : le niveau monte encore et les concours blancs s’enchaînent.', competences_visees='- Tenir un rythme de travail élevé
- Résoudre un problème long sans aide
- Garder son calme pendant une épreuve', conseil='Demande-toi où tu travailleras le soir. Un coin calme et une bonne organisation comptent autant que tes notes.', debouches='Pour qui ? Un problème de maths difficile te donne envie de rester assis, pas de fuir.
Contrairement aux autres filières, il n’y a pas de métier direct à la sortie : l’essentiel des étudiants poursuivent immédiatement vers un cycle ingénieur ou un master.
### Entrée dans les grandes écoles d’ingénieurs
Entrer pour trois ans dans une école de l’UNSTIM, comme l’INSTI ou l’ENSGEP, ou ailleurs dans la région.
### Master en Mathématiques, Physique ou Informatique
Rejoindre plutôt l’université, si la théorie te plaît plus que les machines.
### Poursuites à l’international
Présenter ton dossier à des écoles hors du Bénin. Le niveau acquis ici aide beaucoup.
### Ce que tu deviens au final
Tout se joue après l’école d’ingénieurs ou le master : ingénieur en bâtiment, en électromécanique, en informatique, ou chercheur. Tu choisiras à ce moment-là.
### Le vrai enjeu de cette filière
Tu y gagnes surtout une façon de travailler : vite, juste et sans paniquer. Elle te servira partout.' where slug='classes-preparatoires-mathematiques-physique-chimie-et-sciences-de-lingenieur-mp';
update public.filieres set accroche='Un milieu propre pour des gens en bonne santé.', description='L’eau stagnante attire les moustiques, les moustiques apportent le paludisme. Tout se tient, et le CIFRED t’apprend à suivre ce fil : d’où vient la pollution, qui elle rend malade, comment y remédier. Tu passes du laboratoire au caniveau.', programme_resume='Sciences de la vie, sciences physiques et géographie humaine se répondent. Tu travailles l’assainissement, la gestion des déchets et l’évaluation de l’impact d’une activité sur la nature.', competences_visees='- Mesurer l’effet d’une activité sur son milieu
- Organiser la collecte des déchets d’une zone
- Relier une maladie à sa cause dans l’environnement', conseil='Attends-toi à sortir : une partie du travail se fait près des décharges et des eaux usées.', debouches='Pour qui ? Les tas d’ordures au bord de la route te mettent en colère, et tu veux faire plus que râler.
Le secteur qui recrute le plus : l’assainissement urbain et la gestion des risques environnementaux, portés par la croissance rapide des villes béninoises et les projets internationaux de développement durable.
### Assainissement et gestion des déchets
Organiser le ramassage des ordures et le traitement des eaux sales d’une ville.
### Aménagement et sauvegarde environnementale
Reboiser une zone abîmée, ou étudier l’effet d’un chantier sur la nature.
### Gestion et restauration de l’environnement
Veiller sur la côte et les marais, qui nous protègent des inondations.
### Laboratoires et institutions de recherche
Analyser l’eau, l’air ou le sol dans un laboratoire de recherche.
### Évoluer dans sa carrière
Chef de projet environnemental, responsable hygiène-sécurité-environnement (HSE) en entreprise, ou consultant en évaluation environnementale.
### Poursuivre ses études
Master en Sciences de l’Environnement, en Santé Publique, ou en Gestion des Risques Environnementaux, au CIFRED lui-même ou dans des universités partenaires.' where slug='environnement-hygiene-et-sante-publique';
update public.filieres set accroche='Être près des malades, de la première prise de sang aux urgences.', description='À l’hôpital, le médecin passe, l’infirmier reste. C’est lui qui surveille, soulage, rassure et donne l’alerte. À l’INMeS, tu mets la blouse tôt : les stages commencent dès la première année.', programme_resume='Soins de base et maladies courantes au départ. Tu passes ensuite aux urgences, au bloc opératoire, à la pédiatrie et à la santé communautaire, avec un long stage pour finir.', competences_visees='- Faire un soin en respectant l’hygiène
- Repérer qu’un état s’aggrave
- Agir vite en urgence', conseil='Parle avec un infirmier de ses gardes de nuit avant le concours. Mieux vaut connaître ce rythme avant de s’engager.', debouches='Pour qui ? Tu gardes ton calme quand quelqu’un souffre, et tu tiens debout longtemps.
Le secteur qui recrute le plus, sans concurrence : les soins infirmiers en milieu hospitalier, avec une demande qui dépasse largement l’offre de diplômés au Bénin.
### Soins infirmiers en hôpitaux et centres de santé
Soigner, surveiller et rassurer les malades, à l’hôpital ou au centre de santé.
### Soins spécialisés
Choisir plus tard un service précis : urgences, bloc opératoire, soins aux enfants.
### Santé communautaire
Quitter l’hôpital pour les villages, avec vaccins, dépistages et conseils.
### Secteur privé et cliniques
Travailler dans une clinique privée, souvent en plus petite équipe.
### Évoluer dans sa carrière
Avec l’ancienneté, tu peux évoluer vers infirmier major (responsable d’un service), formateur en école d’infirmiers, ou poursuivre vers des fonctions de cadre de santé.
### Poursuivre ses études
Master en Sciences Infirmières, spécialisation en anesthésie-réanimation ou en santé publique, notamment via des passerelles avec des écoles de la sous-région.' where slug='sciences-infirmieres';
update public.filieres set accroche='Devenir sage-femme et accompagner les naissances.', description='Pendant neuf mois, une femme a besoin d’une personne de confiance. Tu apprends à suivre sa grossesse, à l’aider pendant l’accouchement, puis à veiller sur elle et son bébé. Une partie du métier consiste à voir venir le problème avant qu’il soit grave.', programme_resume='Suivi de grossesse et techniques d’accouchement, puis gestion des complications et planification familiale. Une grande part se passe en maternité, à côté de professionnelles expérimentées.', competences_visees='- Suivre une grossesse mois après mois
- Accompagner un accouchement
- Reconnaître les signes de danger chez la mère ou l’enfant', conseil='L’entrée passe par un concours : renseigne-toi tôt sur les épreuves auprès de l’INMeS.', debouches='Pour qui ? Tu sais rassurer d’une voix posée, même quand tout s’accélère autour de toi.
Le secteur qui recrute le plus, sans équivalent : les soins obstétricaux en maternité, un besoin critique et constant dans le système de santé béninois.
### Sage-femme en maternité (public ou privé)
Suivre les grossesses et mettre des bébés au monde, à l’hôpital, en clinique ou au centre de santé.
### Santé maternelle et infantile en zone rurale
Être là où la maternité est loin, pour qu’aucune femme n’accouche seule.
### Planification familiale
Parler de contraception simplement, sans juger, et aider chacune à choisir.
### Formation et supervision
Après des années de métier, former les futures sages-femmes ou superviser une maternité.
### Évoluer dans sa carrière
Vers des postes de sage-femme major, responsable d’une unité de maternité, ou coordinatrice de programmes de santé maternelle pour des organisations internationales.
### Poursuivre ses études
Master en Sciences Obstétricales ou en Santé de la Reproduction, souvent en lien avec des écoles partenaires de la sous-région ouest-africaine.' where slug='sciences-obstetricales';
update public.filieres set accroche='Rendre les rues, les places et les quartiers agréables à vivre.', description='Une rue éclairée, un marché propre, un arbre pour l’ombre : quelqu’un a dû y penser et l’organiser. Le gestionnaire du cadre de vie, c’est cette personne. Tu apprends un peu d’économie, un peu de droit, et surtout comment mener un projet avec une mairie.', programme_resume='Droit de l’environnement, bases d’économie, propreté urbaine et organisation des espaces publics. Le tout tourné vers des projets que peuvent porter les communes.', competences_visees='- Faire le diagnostic d’un quartier
- Monter un petit projet pour une mairie
- Sensibiliser des habitants', conseil='La filière est peu connue. Prépare-toi à expliquer souvent ce que tu étudies, y compris à tes futurs employeurs.', debouches='Pour qui ? Tu as mille idées pour ton quartier et tu veux enfin les faire avancer.
Le secteur qui recrute le plus : les services techniques des mairies et communes, en pleine structuration avec la décentralisation au Bénin.
### Gestion du cadre de vie en mairie et commune
Organiser à la mairie la propreté, les places publiques et les espaces verts.
### Cadre de vie et environnement en entreprise
Veiller aux déchets et à la propreté d’une usine ou d’une zone industrielle.
### Projets de développement urbain
Suivre la remise en état d’un quartier, financée par une banque de développement.
### Sensibilisation et éducation environnementale
Aller dans les écoles et les marchés parler déchets, plastique et hygiène, avec le sourire.
### Évoluer dans sa carrière
Responsable des services techniques d’une mairie, chef de projet cadre de vie, ou consultant en gestion environnementale urbaine.
### Poursuivre ses études
Master en Gestion de l’Environnement, en Urbanisme, ou en Politiques Publiques Locales.' where slug='gestion-du-cadre-de-vie';
update public.filieres set accroche='Aider les villages et les côtes à s’adapter au climat qui change.', description='Les pluies arrivent plus tard, la mer grignote la plage. Que fait-on ? Tu étudies ce qui se passe, puis les réponses possibles : cultures plus résistantes, eau mieux partagée, littoral protégé.', programme_resume='Fonctionnement du climat, vie des écosystèmes, gestion des ressources naturelles et stratégies d’adaptation. Tu apprends à passer de la mesure scientifique au projet de terrain.', competences_visees='- Lire des données climatiques
- Repérer un milieu fragile
- Proposer une adaptation réaliste à une communauté', conseil='Demande aux anciens de chez toi comment étaient les saisons avant. Leur mémoire vaut un premier cours.', debouches='Pour qui ? L’avenir de la planète te préoccupe, et tu veux des solutions plutôt que des slogans.
Le secteur qui recrute le plus aujourd’hui : les projets d’adaptation au changement climatique financés par des bailleurs internationaux, en forte expansion au Bénin.
### Adaptation au changement climatique
Aider une région à vivre avec des pluies qui changent : autres semences, réserves d’eau, arbres.
### Aménagement et gestion des ressources naturelles
Protéger forêts, marais et sols avec ceux qui en vivent.
### Recherche sur le climat et les écosystèmes
Observer le climat et la nature sur de longues années pour comprendre ce qui bouge.
### Bureaux d’études environnementales
Mesurer ce qu’un projet émet, détruit ou protège, avant qu’il soit autorisé.
### Évoluer dans sa carrière
Chargé de programme climat pour une organisation internationale, expert en résilience climatique, ou consultant indépendant.
### Poursuivre ses études
Master en Sciences du Climat, en Gestion des Ressources Naturelles, ou en Développement Durable, au Bénin ou dans des universités partenaires africaines et européennes.' where slug='gestion-des-changements-climatiques-et-des-ecosystemes';
update public.filieres set accroche='Lire la Terre depuis le ciel et en faire des cartes utiles.', description='Une image satellite montre une forêt qui recule d’année en année. Encore faut-il savoir la lire. Avec le GPS, la télédétection et les cartes numériques, tu transformes ces images en informations claires pour ceux qui décident.', programme_resume='SIG, GPS, images satellites et cartographie. Tu t’exerces sur des sujets environnementaux : déforestation, érosion, extension des villes.', competences_visees='- Produire une carte juste et lisible
- Comparer deux images satellites
- Relever des positions au GPS', conseil='Le travail se fait beaucoup sur ordinateur. Si tu peux t’équiper, choisis une machine solide.', debouches='Pour qui ? Tu t’es déjà perdu une heure dans une carte en ligne, juste pour le plaisir de zoomer.
Le secteur qui recrute le plus : les bureaux d’études et projets d’aménagement, qui ont systématiquement besoin de spécialistes en systèmes d’information géographique (SIG).
### Spécialiste en géomatique / SIG
Transformer des photos prises du ciel en cartes utiles à un bureau d’études.
### Cartographie environnementale et suivi des ressources
Comparer des images d’année en année pour voir la forêt reculer ou la mer avancer.
### Projets d’infrastructures et de développement
Dire par où faire passer une route ou où placer un barrage, cartes à l’appui.
### Administrations publiques et cadastre
Tenir à jour le cadastre, ce grand registre qui dit à qui appartient chaque terrain.
### Évoluer dans sa carrière
Responsable SIG d’une structure, chef de projet cartographie, ou consultant indépendant en géomatique.
### Poursuivre ses études
Master en Géomatique, en Télédétection, ou en Systèmes d’Information Géographique, au Bénin ou à l’international.' where slug='geomatique-et-environnement';
update public.filieres set accroche='Prévoir la croissance des villes sans oublier les campagnes.', description='Avant de construire un marché, il faut savoir qui viendra, par quelle route et avec quel argent. Cette filière t’apprend à poser ces questions dans le bon ordre et à en faire un plan d’aménagement solide, pour une commune ou une région.', programme_resume='Un mélange d’économie, de droit et de méthodes de planification. Tu apprends à bâtir un plan d’aménagement et à piloter un projet de développement local.', competences_visees='- Rédiger un plan d’aménagement
- Suivre le budget d’un projet
- Concilier des besoins qui s’opposent', conseil='Assiste à une réunion publique dans ta commune : tu verras à quoi ressemble la négociation.', debouches='Pour qui ? Tu aimes organiser, prévoir et mettre tout le monde d’accord autour d’un plan.
Le secteur qui recrute le plus : les collectivités territoriales (mairies, préfectures), avec la montée en puissance de la décentralisation au Bénin.
### Planification urbaine et rurale en collectivité
Préparer le plan qui dit où l’on pourra construire dans la commune.
### Gestion de projets de développement local
Suivre la création d’une route, d’une gare ou d’un marché, du dossier au dernier jour.
### Spécialiste en planification et gestion des espaces urbains
Dessiner les plans d’une ville avant que les maisons poussent n’importe comment.
### Bureaux d’études en aménagement
Étudier un lotissement ou une zone d’activité pour une société privée.
### Évoluer dans sa carrière
Directeur des services techniques d’une mairie, chef de projet d’aménagement régional, ou consultant en planification territoriale.
### Poursuivre ses études
Master en Urbanisme, en Aménagement du Territoire, ou en Gestion des Collectivités Locales, au Bénin ou dans des écoles spécialisées à l’international.' where slug='planification-et-gestion-des-espaces-urbains-et-ruraux';
update public.filieres set accroche='Parler, lire et traduire l’allemand au niveau professionnel.', description='Peu de Béninois maîtrisent l’allemand, et c’est justement ce qui rend cette langue intéressante. À la FLLAC, tu vas loin : grammaire, littérature, civilisation des pays germanophones et traduction de textes juridiques ou techniques.', programme_resume='Deux années pour consolider la grammaire et la linguistique, avec beaucoup de traduction. La suite ouvre sur la littérature, la civilisation et la traduction spécialisée.', competences_visees='- Écrire un texte correct en allemand
- Traduire un document spécialisé
- Présenter la culture germanophone', conseil='Écoute un peu d’allemand chaque jour, même dix minutes de radio. L’oreille se forme avant l’examen.', debouches='Pour qui ? Les longues phrases avec le verbe à la fin ne te font pas peur, elles t’intriguent.
Le secteur qui recrute le plus : la coopération internationale germano-béninoise, portée notamment par la présence active de la GIZ et d’autres structures allemandes au Bénin.
### Coopération internationale et organisations allemandes
Épauler une équipe allemande au Bénin : traduire, organiser les visites, suivre un projet.
### Enseignement
Enseigner l’allemand au collège ou au lycée. Peu d’établissements le proposent, renseigne-toi sur les postes.
### Traduction et interprétariat
Traduire des contrats, des modes d’emploi ou des courriers entre le français et l’allemand.
### Tourisme et accueil
Montrer Ouidah ou Ganvié à des visiteurs allemands, suisses ou autrichiens dans leur langue.
### Évoluer dans sa carrière
Chargé de projet dans une organisation de coopération, traducteur assermenté, ou responsable pédagogique en langue allemande.
### Poursuivre ses études
Master en Langues Étrangères Appliquées, en Traduction, ou séjour d’étude en Allemagne via des bourses DAAD, très accessibles aux étudiants germanistes.' where slug='allemand';
update public.filieres set accroche='Faire de l’anglais un vrai métier, à la FLLAC.', description='On croit connaître l’anglais parce qu’on l’a appris au collège. Ici, tu découvres la suite : la mécanique de la langue, ses écrivains, ses accents, et l’art de traduire sans trahir. Le niveau demandé est élevé.', programme_resume='Grammaire, linguistique, traduction et beaucoup d’oral pendant les deux premières années. Ensuite viennent la littérature, la civilisation et la traduction spécialisée.', competences_visees='- T’exprimer avec aisance à l’oral
- Traduire en gardant le ton du texte
- Analyser une œuvre en anglais', conseil='Lis un livre court en anglais avant la rentrée. Si tu le finis avec plaisir, tu es à ta place.', debouches='Pour qui ? Tu corriges les sous-titres dans ta tête, et ça t’amuse.
Le secteur qui recrute le plus : l’enseignement, largement en tête compte tenu du nombre d’élèves apprenant l’anglais dans le système scolaire béninois.
### Enseignement
Donner cours d’anglais au collège ou au lycée, et y trouver sa place après une formation de professeur.
### Traduction et interprétariat
Passer d’une langue à l’autre pour une conférence, un contrat ou un film.
### Tourisme et hôtellerie internationale
Accueillir des clients du monde entier dans un hôtel, une agence ou un aéroport.
### Édition et correction
Relire et corriger des textes écrits en anglais avant qu’ils soient publiés.
### Commerce et échanges avec le Nigeria
Acheter, vendre et négocier avec des partenaires nigérians. Le voisin est immense, et il parle anglais.
### Évoluer dans sa carrière
Responsable pédagogique, traducteur assermenté, ou chargé de communication internationale dans une organisation.
### Poursuivre ses études
Master en Langues Étrangères Appliquées, en Traduction, ou en Communication Interculturelle, au Bénin ou dans des pays anglophones.' where slug='anglais';
update public.filieres set accroche='Une langue parlée sur deux continents, de Madrid à Buenos Aires.', description='Cervantes, García Márquez, les telenovelas : l’espagnol ouvre plusieurs mondes à la fois. Tu travailles la langue en profondeur, puis tu explores l’Espagne et l’Amérique latine à travers leurs livres et leur histoire.', programme_resume='La grammaire et la linguistique d’abord, avec un entraînement serré à la traduction. Puis les littératures d’Espagne et d’Amérique latine et des textes plus techniques.', competences_visees='- Rédiger en espagnol sans calquer le français
- Traduire un texte long
- Comparer deux cultures hispanophones', conseil='Les étudiants sont moins nombreux qu’en anglais. Demande si c’est aussi le cas des postes d’enseignant dans ta région.', debouches='Pour qui ? Tu roules déjà les « r » et tu veux aller plus loin que les chansons.
Le secteur qui recrute le plus : l’enseignement, dans les collèges et lycées qui proposent l’espagnol comme deuxième ou troisième langue.
### Enseignement
Faire découvrir l’espagnol à des collégiens et à des lycéens, du premier « hola » jusqu’au bac.
### Traduction et interprétariat
Traduire pour des partenaires d’Espagne, d’Amérique latine ou de Guinée équatoriale.
### Tourisme
Accueillir des voyageurs espagnols et latino-américains, peu nombreux mais curieux de notre histoire.
### Relations internationales et coopération
Travailler dans une ambassade ou un projet de coopération. Les postes sont rares, surveille les annonces.
### Évoluer dans sa carrière
Responsable pédagogique en langue espagnole, traducteur spécialisé, ou chargé de mission dans une structure de coopération hispano-béninoise.
### Poursuivre ses études
Master en Langues Étrangères Appliquées, en Traduction, ou séjour d’études en Espagne ou en Amérique latine via des programmes d’échange.' where slug='espagnol';
update public.filieres set accroche='Lire, écrire et faire vivre les mots, d’ici et d’ailleurs.', description='Un roman béninois et un poème français peuvent parler de la même chose. Tu apprends à le montrer, à écrire avec précision et à penser la place du français parmi nos langues nationales. L’enseignement est une voie ; la rédaction et l’édition en sont d’autres.', programme_resume='Analyse littéraire et linguistique pour poser l’œil et l’oreille. La dernière année élargit aux littératures francophones et béninoises, et à l’éducation en deux langues.', competences_visees='- Commenter un texte finement
- Rédiger sans faute et sans lourdeur
- Relire et corriger le travail d’un autre', conseil='Garde un carnet de lecture. Il te servira du premier exposé au mémoire.', debouches='Pour qui ? Tu soulignes des phrases dans tes livres, juste parce qu’elles sont belles.
Le secteur qui recrute le plus : l’enseignement du français, socle du système scolaire béninois.
### Enseignement
Transmettre le goût de lire et d’écrire à des collégiens et à des lycéens.
### Rédaction et édition
Écrire pour un journal, un éditeur ou le service communication d’une entreprise.
### Éducation bi-plurilingue et interculturelle
Créer des leçons qui passent du fon, du yoruba ou du bariba au français.
### Correction et relecture
Traquer la faute et la phrase bancale dans les textes des autres.
### Évoluer dans sa carrière
Responsable éditorial, formateur en pédagogie du français, ou chargé de programme en éducation bilingue.
### Poursuivre ses études
Master en Lettres Modernes, en Sciences du Langage, ou en Édition, au Bénin ou dans des universités francophones.' where slug='lettres-modernes';
update public.filieres set accroche='Comprendre comment on se parle, puis organiser la parole.', description='Pourquoi dit-on la même chose autrement au marché et au bureau ? Cette licence part de ces petites différences pour étudier le langage. Elle va ensuite vers la pratique : communiquer pour une entreprise, monter un événement culturel.', programme_resume='Linguistique, analyse du discours et sociolinguistique, puis gestion de projets culturels, événementiel et communication d’entreprise.', competences_visees='- Décortiquer un discours
- Écrire un message adapté à son public
- Animer un événement', conseil='Deux univers cohabitent ici, la théorie et le terrain. Regarde le programme de chaque année pour savoir lequel t’attend en premier.', debouches='Pour qui ? Tu écoutes la manière dont les gens parlent autant que ce qu’ils disent.
Le secteur qui recrute le plus : la production et diffusion culturelle et événementielle, un domaine dynamique porté par la scène artistique béninoise.
### Production et diffusion culturelle
Organiser un concert ou un salon du livre, avec peu de temps et beaucoup d’imprévus.
### Management d’artistes et diffusion
Gérer la carrière d’un artiste : dates, contrats, image, chansons à placer.
### Communication d’entreprise
Écrire ce qu’une entreprise dit à ses employés et au public.
### Recherche en linguistique
Étudier comment se mélangent et changent les dizaines de langues parlées au Bénin.
### Évoluer dans sa carrière
Directeur artistique, responsable de la communication d’une institution culturelle, ou consultant en stratégie de communication.
### Poursuivre ses études
Master en Sciences du Langage, en Communication, ou en Management Culturel, au Bénin ou à l’international.' where slug='sciences-du-langage-et-de-la-communication';
update public.filieres set accroche='Faire tourner un festival, un musée ou une troupe, depuis les coulisses.', description='Quand le rideau se lève, quelqu’un a déjà trouvé la salle, signé les contrats et payé les musiciens. Ce quelqu’un, ce sera toi. Tu apprends à gérer, financer et protéger la création des autres.', programme_resume='Gestion administrative et droit de la culture, puis montage de projets culturels et événementiels.', competences_visees='- Établir le budget d’un spectacle
- Rédiger un contrat simple avec un artiste
- Chercher un financement', conseil='Propose ton aide à un festival près de chez toi. Une semaine de coulisses t’en apprendra beaucoup.', debouches='Pour qui ? L’art te fait vibrer, mais ta scène à toi, c’est l’organisation.
Le secteur qui recrute le plus : les institutions culturelles publiques et privées (musées, centres culturels, festivals), en développement au Bénin avec la valorisation croissante du patrimoine.
### Gérance et régie de structures culturelles
Faire vivre un centre culturel ou un musée : horaires, budget, salles, équipe.
### Production audiovisuelle et culturelle (doublage, vox off)
Prêter sa voix à un film ou à une publicité, ou organiser l’enregistrement.
### Institutions publiques de la culture
Travailler au ministère de la Culture ou dans une direction départementale, là où l’on protège et finance les artistes.
### Événementiel culturel
Monter un festival ou une exposition, du choix des artistes jusqu’au démontage de la scène.
### Évoluer dans sa carrière
Directeur d’une institution culturelle, chargé de mission au Ministère de la Culture, ou consultant en ingénierie culturelle.
### Poursuivre ses études
Master en Management des Institutions Culturelles, en Droit de la Culture, ou en Gestion de Projets Artistiques.' where slug='administration-culturelle';
update public.filieres set accroche='Jouer, mettre en scène et écrire pour le théâtre.', description='Ta voix, ton corps, ton souffle : voilà tes outils. Tu répètes, tu montes sur scène, tu recommences. À côté de la pratique, tu découvres l’histoire du spectacle et ce qui fait qu’une pièce tient debout.', programme_resume='Jeu et travail de la voix en premier. Mise en scène et régie ensuite, avec des créations tout au long du parcours.', competences_visees='- Construire un personnage
- Diriger une courte scène
- Régler la technique d’un spectacle', conseil='Vivre du théâtre demande de la patience. Garde un second savoir-faire, comme la voix off ou l’animation d’ateliers.', debouches='Pour qui ? Le trac te secoue, et pourtant tu y retournes.
Le secteur qui recrute le plus : le milieu associatif et culturel local (compagnies, centres culturels), plus que des postes salariés stables — beaucoup de diplômés combinent plusieurs activités.
### Comédien et régie de spectacle
Jouer sur scène, ou rester dans l’ombre à régler le son et les lumières.
### Gérance de structures culturelles
Diriger une troupe ou une salle de spectacle : contrats, programmation, billets.
### Doublage et voix off
Donner sa voix à un personnage, une publicité ou un documentaire.
### Enseignement artistique
Faire découvrir le théâtre à des enfants dans une école ou un centre culturel.
### Évoluer dans sa carrière
Metteur en scène, directeur artistique d’une compagnie, ou fondateur de ta propre structure théâtrale.
### Poursuivre ses études
Master en Arts du Spectacle, formations spécialisées en mise en scène ou en écriture dramatique, au Bénin ou dans des écoles de théâtre à l’international.' where slug='arts-dramatiques';
update public.filieres set accroche='Dessiner, peindre, sculpter, et trouver son propre style.', description='Au début, tu apprends à regarder : la lumière sur un visage, le poids d’une forme. La technique vient avec les heures de pratique. Puis tu choisis ta route, de l’illustration à la sculpture en passant par le design.', programme_resume='Dessin, peinture, volume et histoire de l’art, puis une spécialité que tu choisis, avec des projets personnels réguliers.', competences_visees='- Dessiner d’après modèle
- Mener une œuvre de l’esquisse à la fin
- Parler de ton travail à un client ou à un public', conseil='Des profils très variés sont acceptés. Prépare quelques travaux à montrer, même simples.', debouches='Pour qui ? Tes cahiers de cours ont toujours eu des dessins dans les marges.
Le secteur qui recrute le plus : le design et l’illustration, plus stables financièrement que la pratique artistique pure, notamment pour l’industrie publicitaire et éditoriale.
### Dessinateur, illustrateur, designer
Illustrer des livres, dessiner des affiches ou créer des personnages.
### Artiste plasticien indépendant
Vivre de ses tableaux ou de ses sculptures. C’est possible, mais souvent long : prévois un second revenu au début.
### Maquettiste et production visuelle
Mettre en page un magazine, un livre ou un catalogue.
### Critique d’art et médiation
Expliquer une œuvre au public, dans un journal ou au milieu d’une exposition.
### Évoluer dans sa carrière
Directeur artistique, galeriste, ou artiste reconnu internationalement.
### Poursuivre ses études
Master en Arts Plastiques, en Design, ou spécialisation dans une école d’art à l’étranger (souvent un passage obligé pour une reconnaissance internationale).' where slug='arts-plastiques';
update public.filieres set accroche='Chanter, jouer, composer, et comprendre ce qu’on joue.', description='Tu joues à l’oreille depuis toujours ? Ici, tu mets des mots et des notes sur ce que tu sens déjà. Solfège, harmonie, histoire des musiques d’Afrique et d’Occident : la théorie vient nourrir l’instrument.', programme_resume='Solfège, harmonie et pratique vocale ou instrumentale, puis composition et direction, avec des concerts et des créations à préparer.', competences_visees='- Lire et écrire une partition
- Arranger une chanson
- Diriger un chœur', conseil='Travaille ton instrument tous les jours, même peu. La régularité s’entend.', debouches='Pour qui ? Tu bats la mesure sur la table sans t’en rendre compte.
Le secteur qui recrute le plus : la production musicale et le spectacle vivant, portés par une scène musicale béninoise particulièrement dynamique.
### Chanteur, musicien, compositeur
Vivre de ta voix ou de ton instrument. Les débuts demandent souvent un second travail.
### Chef de chœur et direction musicale
Diriger une chorale ou un orchestre et faire de vingt voix une seule.
### Composition de musique et paroles
Écrire des chansons que d’autres chanteront, ou la musique d’une publicité.
### Enseignement musical
Donner des cours de musique dans une école ou chez les élèves. Un revenu régulier entre deux concerts.
### Évoluer dans sa carrière
Directeur artistique, producteur musical, ou fondateur d’un label ou d’une structure de formation musicale.
### Poursuivre ses études
Master en Musicologie, spécialisation en composition ou en direction musicale, au Bénin ou dans des conservatoires internationaux.' where slug='musique-et-musicologie';
update public.filieres set accroche='Raconter une histoire avec une caméra.', description='Un bon film commence sur une feuille. Tu apprends à écrire un scénario, à choisir un cadre, à diriger un tournage, puis à tout remettre en ordre au montage. La formation se termine par un vrai projet : court-métrage ou série de vidéos.', programme_resume='Scénario, réalisation et tournage pour commencer. Montage, post-production et contenus numériques pour finir, jusqu’au film de fin d’études.', competences_visees='- Écrire un scénario court
- Préparer une journée de tournage
- Monter l’image et le son', conseil='Ton téléphone suffit pour débuter. Tourne une histoire de deux minutes avec des amis et montre-la.', debouches='Pour qui ? Tu regardes un film en te demandant où était posée la caméra.
Le secteur qui recrute le plus aujourd’hui : la production de contenus vidéo pour les plateformes numériques et les réseaux sociaux, en plus du cinéma et de la télévision classiques.
### Scénariste et storyboarder
Écrire l’histoire, puis la dessiner image par image avant le tournage.
### Réalisation et régie de tournage
Diriger les acteurs et l’équipe, ou veiller à ce que tout soit prêt à l’heure sur le plateau.
### Montage image et post-production
Assembler les images et les sons jusqu’à ce que l’histoire tienne debout.
### Création, gestion et diffusion de contenus
Tourner et publier des vidéos pour une marque, un média ou un créateur.
### Évoluer dans sa carrière
Réalisateur reconnu, producteur indépendant, ou fondateur d’un studio de production audiovisuelle.
### Poursuivre ses études
Master en Cinéma et Audiovisuel, spécialisation en réalisation ou en production, au Bénin ou dans des écoles de cinéma reconnues (Afrique, France, Canada).' where slug='cinema-et-audiovisuel';
update public.filieres set accroche='Garder les ordinateurs d’une entreprise connectés et en marche.', description='Le lundi matin, plus d’internet au bureau : tout le monde se tourne vers toi. Câbles, serveurs, adresses, pannes, tu sauras où regarder. À l’ENEAM, on ne cherche pas à faire de toi un développeur, mais la personne qui fait tenir l’ensemble.', programme_resume='Réseaux, systèmes d’exploitation et maintenance du matériel, puis administration d’un réseau complet et bases de la sécurité.', competences_visees='- Installer un réseau de bureau
- Configurer un serveur
- Trouver l’origine d’une panne', conseil='Récupère un vieil ordinateur et réinstalle-le toi-même. C’est le meilleur entraînement qui soit.', debouches='Pour qui ? Quand la connexion coupe chez toi, c’est toi qu’on appelle.
Le secteur qui recrute le plus : les PME et administrations publiques, qui ont toutes besoin d’un technicien réseau, souvent en interne ou via des prestataires.
### Technicien en réseaux informatiques
Relier les ordinateurs d’un bâtiment entre eux et à internet, puis trouver la panne quand tout s’arrête.
### Technicien en maintenance informatique
Réparer les ordinateurs et les imprimantes, faire les mises à jour, éviter les pannes avant qu’elles arrivent.
### Développeur d’applications (Desktop, Web, Mobile)
Passer des câbles au code, en créant des applis pour téléphone ou ordinateur. Il faut s’entraîner en plus des cours.
### Prestation informatique indépendante
Dépanner à ton compte des boutiques, des écoles ou des cabinets qui n’ont pas d’informaticien.
### Évoluer dans sa carrière
Administrateur systèmes et réseaux senior, responsable informatique d’une entreprise, ou te spécialiser en cybersécurité.
### Poursuivre ses études
Master en Réseaux et Télécommunications, ou certifications professionnelles reconnues (Cisco CCNA, Microsoft) pour renforcer l’employabilité technique.' where slug='administration-des-reseaux-informatiques';
update public.filieres set accroche='L’informatique pratique, au service des bureaux et des petites entreprises.', description='Une pharmacie note encore ses stocks dans un cahier. Tu observes comment elle travaille, puis tu lui crées un petit logiciel sur mesure. Cette licence vise ce genre de besoins, simples et très répandus.', programme_resume='Programmation et analyse d’un système d’information, puis création d’applications de gestion et aide aux utilisateurs.', competences_visees='- Traduire un besoin en cahier des charges
- Coder une application de gestion
- Dépanner un utilisateur avec patience', conseil='Tu hésites avec le Génie Logiciel ? Là-bas on creuse davantage la conception ; ici on reste proche des usages de l’entreprise.', debouches='Pour qui ? Tu veux être utile vite, avec une informatique qui touche à tout.
Le secteur qui recrute le plus : les PME et administrations ayant besoin de compétences informatiques polyvalentes, sans nécessairement un poste de développeur spécialisé.
### Technicien en réseaux informatiques et support
Installer les postes, réparer les pannes et dépanner les collègues bloqués devant leur écran.
### Développeur d’applications de gestion
Créer un petit logiciel pour gérer les stocks, les ventes ou les élèves.
### Analyste des besoins informatiques
Écouter ce dont les employés ont besoin, puis l’expliquer clairement à ceux qui programment.
### Auto-entrepreneuriat informatique
Vendre des sites et de petits logiciels aux commerces de ton quartier.
### Évoluer dans sa carrière
Chef de projet informatique, développeur senior, ou responsable des systèmes d’information d’une PME.
### Poursuivre ses études
Master en Informatique de Gestion ou en Systèmes d’Information, avec possibilité de se spécialiser davantage en développement ou en analyse de données.' where slug='analyse-informatique-et-programmation';
update public.filieres set accroche='Protéger les gens contre les coups durs.', description='Une moto volée, une boutique qui brûle : l’assurance sert à ne pas tout perdre. Tu apprends à mesurer un risque, à fixer un prix juste et à traiter un dossier quand l’accident arrive.', programme_resume='Techniques d’assurance et gestion des risques, puis tarification et gestion de patrimoine, avec un stage dans une compagnie.', competences_visees='- Proposer un contrat adapté
- Calculer le prix d’un risque
- Suivre un sinistre de la déclaration au règlement', conseil='Beaucoup de gens se méfient encore de l’assurance. Il te faudra de la clarté et de l’honnêteté pour les convaincre.', debouches='Pour qui ? Tu sais expliquer simplement une chose compliquée, et les chiffres ne t’ennuient pas.
Le secteur qui recrute le plus : les compagnies d’assurance elles-mêmes, encore en développement mais de plus en plus structurées au Bénin.
### Chargé de clientèle en assurance
Expliquer un contrat auto, santé ou maison, et aider le client à choisir sans se tromper.
### Conseiller en marché et gestion des risques
Calculer ce qu’un accident ou un incendie pourrait coûter, pour fixer le juste prix du contrat.
### Gestionnaire de patrimoine
Aider une famille à placer ses économies pour les études des enfants ou la retraite.
### Micro-assurance
Imaginer des assurances à petit prix pour un zémidjan, une vendeuse ou un paysan.
### Évoluer dans sa carrière
Responsable d’agence, actuaire junior (avec une spécialisation complémentaire), ou directeur commercial d’une compagnie d’assurance.
### Poursuivre ses études
Master en Assurance, en Actuariat, ou en Gestion des Risques, au Bénin ou dans des écoles spécialisées de la sous-région (IIA Dakar notamment).' where slug='assurance';
update public.filieres set accroche='Le crédit, l’épargne et la bourse, vus de l’intérieur.', description='Au guichet, on voit les billets. Derrière, il y a des prêts à étudier, des placements à suivre et des marchés qui bougent. Tu découvres ces deux faces de la banque.', programme_resume='Techniques bancaires et premières notions de marchés financiers. Tu continues avec la gestion de portefeuille et les opérations spécialisées.', competences_visees='- Étudier une demande de crédit
- Conseiller un épargnant
- Lire l’évolution d’un placement', conseil='La présentation et la ponctualité comptent beaucoup dans ce milieu. Commence à t’y habituer.', debouches='Pour qui ? L’argent t’intéresse comme un mécanisme à comprendre, et tu es quelqu’un de fiable.
Le secteur qui recrute le plus : les banques commerciales, qui constituent l’essentiel des débouchés directs de cette filière.
### Chargé de clientèle en banque
Recevoir les clients de la banque, ouvrir leurs comptes et étudier leurs demandes de prêt.
### Conseiller en marché et gestion de portefeuille
Suivre des placements en bourse et dire quand acheter, garder ou vendre.
### Gestionnaire de patrimoine
Conseiller des clients aisés sur leurs maisons, leurs placements et leur succession.
### Opérations bancaires et back-office
Traiter en coulisses virements, chèques et cartes. On ne te voit pas, mais rien ne marche sans toi.
### Évoluer dans sa carrière
Chef d’agence bancaire, responsable clientèle entreprise, ou analyste crédit senior.
### Poursuivre ses études
Master en Banque et Finance, en Finance de Marché, ou certifications professionnelles bancaires (AMF, formations internes des groupes bancaires).' where slug='banque-et-finance-de-marche';
update public.filieres set accroche='Le long chemin pour devenir médecin.', description='Avant de soigner, il faut connaître le corps par cœur : ses os, ses organes, ce qui se dérègle. Tu commences par l’anatomie et la physiologie, puis tu t’approches peu à peu des patients. Les trois premières années ne sont que le début.', programme_resume='Anatomie, physiologie, maladies et bases cliniques. Après ce premier cycle, il reste plusieurs années d’études et de stages avant d’exercer.', competences_visees='- Mémoriser beaucoup et bien
- Relier un symptôme à un organe
- Écouter un patient avec méthode', conseil='Parles-en avec tes proches : c’est un projet long, où leur soutien compte vraiment.', debouches='Pour qui ? Tu es prêt à étudier longtemps, parce qu’aucun autre métier ne te tente autant.
Le secteur qui recrute le plus, avec une pénurie chronique au Bénin : la médecine générale dans les hôpitaux et centres de santé publics et privés.
### Médecin généraliste
Recevoir des patients de tous âges, comprendre ce qu’ils ont et les soigner ou les orienter.
### Spécialisations médicales
Se spécialiser ensuite en chirurgie, en pédiatrie ou en cardiologie. Il faut compter plusieurs années de plus.
### Médecine communautaire et rurale
Être le médecin de toute une commune rurale. On t’y attend, parfois depuis longtemps.
### Santé publique et administration sanitaire
Organiser les soins d’un département : hôpitaux, vaccins, équipes.
### Recherche médicale
Tester de nouveaux traitements ou étudier une maladie avec des chercheurs.
### Évoluer dans sa carrière
Chef de service hospitalier, professeur de médecine, ou praticien reconnu dans une spécialité.
### Poursuivre ses études
Poursuite obligatoire au-delà de la licence : cycle clinique complet, puis internat pour se spécialiser, sur plusieurs années supplémentaires.' where slug='medecine-generale';
update public.filieres set accroche='Prêter de petites sommes qui changent une vie.', description='Une vendeuse a besoin de peu pour agrandir son étal, mais la banque classique ne la reçoit pas. La microfinance, si. À l’ENEAM, tu apprends ce métier de proximité : écouter, évaluer, prêter sans mettre la personne en difficulté.', programme_resume='Techniques de microfinance et relation client en milieu rural, puis évaluation des petits crédits et micro-assurance.', competences_visees='- Estimer si un petit commerce peut rembourser
- Expliquer un prêt sans jargon
- Suivre un groupe d’emprunteurs', conseil='Demande autour de toi qui a déjà pris un microcrédit. Leurs réussites et leurs galères sont une vraie leçon.', debouches='Pour qui ? Tu te sens aussi à l’aise au marché que dans un bureau.
Le secteur qui recrute le plus : les institutions de microfinance (IMF), très nombreuses et actives dans tout le pays, en particulier hors des grandes villes.
### Chargé de clientèle en microfinance
Accorder un petit prêt à une commerçante ou à un artisan, puis suivre son remboursement.
### Conseiller en marché pour populations non bancarisées
Proposer un premier compte à des personnes qui gardent encore leur argent sous le matelas.
### Gestion de patrimoine à petite échelle
Aider des familles modestes à mettre de côté un peu chaque semaine.
### Développement de produits de micro-assurance
Associer un petit crédit à une petite assurance, pour qu’une maladie ne ruine pas tout.
### Évoluer dans sa carrière
Responsable d’agence de microfinance, chargé de programme pour une ONG financière, ou directeur régional d’une IMF.
### Poursuivre ses études
Master en Microfinance, en Développement Économique, ou en Gestion des Institutions Financières.' where slug='banque-et-institutions-des-micro-finances';
update public.filieres set accroche='Comprendre ce que les gens veulent et le leur faire savoir.', description='Pourquoi achète-t-on toujours la même marque de savon ? Le marketing cherche la réponse, puis s’en sert. Tu étudies le client, le prix, la publicité et, de plus en plus, les réseaux sociaux.', programme_resume='Marketing général et communication commerciale, puis marketing digital et analyse des données clients.', competences_visees='- Mener une petite étude de marché
- Bâtir une campagne
- Lire les chiffres d’une page en ligne', conseil='Entraîne-toi en vrai : aide un commerçant du quartier à mieux présenter ses produits.', debouches='Pour qui ? Tu remarques les affiches, tu retiens les slogans et tu as souvent une meilleure idée.
Le secteur qui recrute le plus aujourd’hui : le marketing digital, en forte croissance avec la digitalisation des entreprises et l’essor des réseaux sociaux comme canal commercial.
### Marketing digital et community management
Faire connaître une marque sur les réseaux : publications, publicités, réponses aux abonnés.
### Marketing et communication commerciale classique
Étudier les clients, préparer une campagne d’affiches ou de radio, et développer les ventes.
### Analyse de données marketing
Fouiller les chiffres de vente pour comprendre qui achète, quand et pourquoi.
### E-commerce et gestion de projets digitaux
Faire tourner une boutique en ligne, de la photo du produit à la livraison.
### Relation client et chargé de clientèle
Écouter un client mécontent et trouver une solution qui le fait revenir.
### Évoluer dans sa carrière
Responsable marketing, directeur commercial, ou consultant en stratégie digitale.
### Poursuivre ses études
Master en Marketing, en Marketing Digital, ou en Communication d’Entreprise, au Bénin ou à l’international.' where slug='marketing';
update public.filieres set accroche='Vendre et faire connaître une marque, surtout en ligne.', description='Aujourd’hui, une boutique peut vivre grâce à une seule page bien tenue. Cette mention pousse le numérique plus loin : être trouvé sur un moteur de recherche, animer une communauté, faire évoluer une appli.', programme_resume='Bases du marketing et de la communication digitale, avant le référencement, la gestion de produits web et mobiles et l’animation de communautés.', competences_visees='- Faire remonter un site dans les recherches
- Planifier un mois de publications
- Répondre à un client mécontent en public', conseil='Le guide officiel liste deux mentions de marketing à l’ENEAM. Demande à l’école ce qui les sépare exactement cette année.', debouches='Pour qui ? Tu sais ce qui fait réagir sur les réseaux, et tu veux comprendre pourquoi.
Le secteur qui recrute le plus : les entreprises en pleine digitalisation, à la recherche de profils capables de gérer leur présence en ligne et leurs ventes digitales.
### Consultant en référencement (SEO/SEM) et marketing digital
Faire apparaître une entreprise parmi les premiers résultats quand on cherche sur Google.
### Community management et réseaux sociaux
Donner un ton à une marque sur Facebook, TikTok ou Instagram, et créer ses contenus.
### Chef de produit Web/Mobile
Suivre une appli ou un site de l’idée au lancement, avec ceux qui dessinent et ceux qui codent.
### Chargé de clientèle en entreprises privées et publiques
Être la personne que le client appelle, et celle dont il se souvient en bien.
### Chef de rayon et conseil clientèle
Tenir un rayon de supermarché : commander, ranger, afficher les prix et renseigner les clients.
### Évoluer dans sa carrière
Responsable marketing digital, social media manager senior, ou consultant indépendant en stratégie digitale.
### Poursuivre ses études
Master en Marketing Digital, en Communication Digitale, ou en Management de Produits Numériques.' where slug='marketing-2e-mention';
update public.filieres set accroche='Recruter, former et payer juste : s’occuper des gens au travail.', description='Dans une entreprise, quelqu’un choisit les nouveaux, prépare les salaires et désamorce les conflits. Tu apprends ce rôle discret mais central, avec le droit du travail comme boussole.', programme_resume='Droit du travail et administration du personnel, puis recrutement et gestion des carrières.', competences_visees='- Mener un entretien d’embauche
- Préparer une fiche de paie
- Appliquer le code du travail', conseil='Aimer les gens ne suffit pas : il faut aussi savoir dire non et garder une confidence.', debouches='Pour qui ? On vient te voir quand il y a un malaise dans le groupe.
Le secteur qui recrute le plus : les grandes entreprises et administrations (maritimes, industrielles, publiques), qui disposent de services RH structurés.
### Gestion du personnel en entreprise
Préparer contrats, salaires et congés, sans erreur ni retard.
### Recrutement et gestion des carrières
Choisir la bonne personne pour un poste, puis l’aider à progresser.
### Logistique et approvisionnement
Faire en sorte que chaque équipe ait le matériel et les bras qu’il lui faut.
### Agences de voyage et secteur des services
Gérer les plannings d’une agence de voyages ou d’une société de services.
### Administrations publiques
Suivre la carrière des agents de l’État : affectations, avancements, retraites.
### Évoluer dans sa carrière
Responsable RH, directeur des ressources humaines, ou consultant en recrutement.
### Poursuivre ses études
Master en Gestion des Ressources Humaines, en Droit Social, ou en Management des Organisations.' where slug='gestion-des-ressources-humaines';
update public.filieres set accroche='Faire circuler les marchandises autour du port de Cotonou.', description='Un conteneur débarque à Cotonou, direction Niamey. Qui prépare les papiers, trouve le camion, prévient le client ? Tu apprends à tenir cette chaîne, où chaque jour de retard coûte cher.', programme_resume='Logistique et transport maritime et portuaire, puis chaîne d’approvisionnement et gestion des équipes du secteur.', competences_visees='- Organiser un transport de bout en bout
- Comprendre un dossier de douane
- Réduire les coûts et les délais', conseil='L’anglais est très utile avec les compagnies maritimes. Ne le laisse pas de côté.', debouches='Pour qui ? Tu gères bien plusieurs urgences à la fois, et tu détestes être en retard.
Le secteur qui recrute le plus : le secteur portuaire et logistique, moteur économique majeur du Bénin de par sa position régionale.
### Gestion logistique en entreprise maritime et portuaire
Organiser l’arrivée, le déchargement et le départ des marchandises au port de Cotonou.
### Agences de voyage et transport de personnes
Gérer lignes, billets et chauffeurs d’une compagnie de bus ou d’une agence.
### Approvisionnement et supply chain
Faire arriver la marchandise au bon endroit, ni trop tôt ni trop tard.
### Gestion du personnel dans le secteur des transports
S’occuper des chauffeurs, des dockers ou des mécaniciens : embauche, paie, plannings.
### Évoluer dans sa carrière
Responsable logistique, directeur d’exploitation transport, ou consultant en chaîne d’approvisionnement.
### Poursuivre ses études
Master en Logistique et Transport, en Supply Chain Management, ou spécialisation portuaire et maritime.' where slug='gestion-des-transports';
update public.filieres set accroche='La logistique par les chiffres.', description='Combien de camions prévoir pour les fêtes ? Plutôt que deviner, tu calcules. Malgré son nom, cette filière penche vers les statistiques et l’analyse, plus que vers l’entrepôt.', programme_resume='Statistiques appliquées et bases de la logistique, puis analyse économique et optimisation des circuits.', competences_visees='- Prévoir une demande à partir de données
- Repérer un gaspillage dans un circuit
- Présenter une analyse claire', conseil='Tu veux plutôt du terrain et du port ? La Gestion des Transports, dans la même école, te conviendra mieux.', debouches='Pour qui ? Tu préfères un tableau de données bien rempli à un chariot élévateur.
Le secteur qui recrute le plus : les cabinets d’études et de conseil, qui valorisent fortement cette double compétence chiffres/analyse.
### Statisticien en entreprise ou administration
Calculer ce qu’il faut commander, stocker et livrer, et à quel moment.
### Cabinets d’études et de conseil
Étudier pour un client comment il achète, transporte et vend.
### Gestion et optimisation des chaînes logistiques
Trouver le trajet le plus court et le stock le plus juste pour qu’une livraison coûte moins.
### Administrations publiques et institutions
Produire des chiffres fiables pour un service de l’État.
### Évoluer dans sa carrière
Consultant senior, responsable d’études logistiques, ou statisticien référent dans une grande organisation.
### Poursuivre ses études
Master en Statistique Appliquée, en Logistique, ou en Économie Quantitative.' where slug='gestion-de-logistique';
update public.filieres set accroche='Mettre l’économie en chiffres fiables.', description='Quand on annonce que les prix ont monté, quelqu’un a relevé des centaines d’étiquettes. Tu apprends à produire ces chiffres et à les faire parler, pour l’agriculture, l’industrie ou les services.', programme_resume='Mathématiques appliquées et statistique descriptive, puis analyse par secteur et logiciels professionnels.', competences_visees='- Construire un indicateur
- Traiter une enquête d’entreprise
- Rédiger une note économique courte', conseil='On y entre sur concours. Les maths se préparent des mois à l’avance, pas la dernière semaine.', debouches='Pour qui ? Tu ne crois un chiffre que si on te dit d’où il vient.
Le secteur qui recrute le plus : les cabinets d’études économiques, ainsi que les institutions publiques en charge des statistiques nationales.
### Statisticien sectoriel
Suivre de près les chiffres d’un seul domaine, comme l’agriculture ou le commerce.
### Cabinets d’études et de conseils économiques
Écrire des études économiques pour une entreprise ou une banque de développement.
### Institutions nationales de statistique
Calculer la hausse des prix ou la croissance, des chiffres que tout le pays utilisera.
### Analyse économique sectorielle en entreprise
Aider une grande entreprise à connaître son marché et ses concurrents.
### Évoluer dans sa carrière
Économiste sectoriel, responsable d’études statistiques, ou consultant senior en analyse économique.
### Poursuivre ses études
Master en Statistique Économique, en Économétrie, ou en Analyse de Données, notamment dans des écoles régionales spécialisées comme l’ENSEA (Abidjan) ou l’ISSEA (Yaoundé).' where slug='statistique-economique-et-sectorielle';
update public.filieres set accroche='Compter les gens pour mieux les servir.', description='Combien d’écoles faudra-t-il dans dix ans ? Tout dépend du nombre d’enfants qui naissent aujourd’hui. Recensements, migrations, santé, éducation : tu étudies les populations pour aider le pays à prévoir.', programme_resume='Mathématiques appliquées et méthodes d’enquête démographique, puis analyse des données sociales sur logiciel.', competences_visees='- Préparer un questionnaire de recensement
- Projeter une population dans le futur
- Présenter un résultat sans le déformer', conseil='Concours à l’entrée. Travaille aussi la culture générale : l’actualité du pays y aide.', debouches='Pour qui ? Derrière chaque nombre, tu vois des familles.
Le secteur qui recrute le plus : les institutions publiques de planification et les organisations internationales travaillant sur les questions démographiques.
### Institutions nationales de statistique et de démographie
Compter la population avec l’INStaD, l’institut qui organise le recensement.
### Organisations internationales et agences des Nations Unies
Travailler sur la population ou l’enfance pour l’UNFPA ou l’UNICEF, deux agences des Nations unies.
### Planification des politiques publiques
Donner aux ministères les chiffres pour décider où ouvrir une école ou un hôpital.
### ONG et bureaux d’études sociaux
Préparer un questionnaire, l’essayer, puis interroger des centaines de familles.
### Évoluer dans sa carrière
Démographe senior, responsable d’études de population, ou expert consultant pour des organisations internationales.
### Poursuivre ses études
Master en Démographie, en Statistique Sociale, ou en Population et Développement — l’IFORD à Yaoundé étant une référence régionale pour cette spécialisation.' where slug='statistique-demographique-et-sociale';
update public.filieres set accroche='Transformer une bonne idée de commune en projet réalisé.', description='Un village veut un centre de santé. Entre l’envie et l’inauguration, il y a un budget, un calendrier, des partenaires. Tu apprends à conduire ce trajet sans perdre personne en route.', programme_resume='Planification locale et gestion de projet, puis montage et suivi de projets financés par des partenaires.', competences_visees='- Écrire un projet qui tient la route
- Tenir un calendrier
- Rendre compte à un bailleur', conseil='Lance un petit projet dans ton association ou ton quartier : c’est une expérience à raconter partout.', debouches='Pour qui ? Tu fais des listes, tu les suis, et les choses finissent par se faire.
Le secteur qui recrute le plus : les projets de développement financés par des bailleurs internationaux, en forte activité au Bénin.
### Planificateur en collectivité locale
Aider la mairie à écrire son plan de développement, puis à le respecter.
### Gestionnaire de projets de développement
Gérer un projet financé par la Banque mondiale ou l’Union européenne, avec leurs règles précises.
### Cabinets d’études et de conseil en développement local
Conseiller plusieurs communes depuis un cabinet privé.
### Coordination de programmes pour ONG
Faire travailler dans le même sens les équipes d’une ONG présentes dans plusieurs communes.
### Évoluer dans sa carrière
Chef de projet senior, responsable de programme pour une organisation internationale, ou consultant indépendant en développement local.
### Poursuivre ses études
Master en Gestion de Projets, en Développement Local, ou en Politiques Publiques Territoriales.' where slug='planification-local-et-gestion-des-projets';
update public.filieres set accroche='Réduire les écarts entre les régions du pays.', description='Deux départements voisins peuvent avoir des chances très différentes. Pourquoi, et comment rééquilibrer ? Tu regardes plus large que la commune : départements, zones frontalières, routes et marchés qui les relient.', programme_resume='Économie du développement et planification du territoire, puis diagnostic régional et coopération entre pays voisins.', competences_visees='- Faire le diagnostic économique d’une région
- Comparer des territoires
- Proposer des priorités', conseil='Compare cette filière avec la Planification locale : l’une pense à l’échelle de la région, l’autre au village et à la commune.', debouches='Pour qui ? Les inégalités entre régions te choquent, et tu veux les comprendre avant d’agir.
Le secteur qui recrute le plus : les structures publiques de planification régionale et les projets de développement territorial financés par des bailleurs internationaux.
### Planificateur régional
Aider un département à répartir ses investissements entre routes, écoles et marchés.
### Gestionnaire de projets de développement territorial
Mener un projet qui rapproche une région oubliée du reste du pays.
### Cabinets d’études économiques régionales
Décrire l’économie d’une zone : qui y travaille, dans quoi, et ce qui lui manque.
### Institutions de coopération régionale et transfrontalière
Travailler sur des projets menés avec les pays voisins, à l’UEMOA ou à la CEDEAO.
### Évoluer dans sa carrière
Économiste régional senior, responsable de programme de développement territorial, ou consultant pour des organisations sous-régionales.
### Poursuivre ses études
Master en Économie du Développement, en Planification Régionale, ou en Politiques Territoriales.' where slug='planification-et-economie-du-developpement-regional';
update public.filieres set accroche='Une vue d’ensemble du développement, du village à la région.', description='Tu ne sais pas encore si tu veux travailler pour une petite commune ou un grand programme ? Cette licence garde les deux portes ouvertes. Tu apprends à comprendre un territoire et à travailler avec ses partenaires, parfois jusque dans d’autres pays.', programme_resume='Économie des territoires et gestion de projet, puis coopération décentralisée et montage de programmes.', competences_visees='- Présenter les atouts d’un territoire
- Travailler avec plusieurs partenaires
- Préparer un programme local', conseil='Choisis déjà, en deuxième année, un stage qui t’aidera à trancher.', debouches='Pour qui ? Tu veux voir large avant de te spécialiser.
Le secteur qui recrute le plus : les structures de développement territorial, qu’elles soient publiques, associatives ou liées à la coopération internationale.
### Chargé de développement local
Aider des habitants à transformer une richesse locale en emplois.
### Gestion de projets de coopération décentralisée
Faire vivre l’amitié entre une commune béninoise et une ville étrangère, avec des projets concrets.
### ONG et structures associatives de développement
Organiser le travail d’une ONG dans plusieurs villages à la fois.
### Institutions publiques de développement territorial
Travailler pour l’État à réduire l’écart entre les régions riches et les autres.
### Évoluer dans sa carrière
Responsable de programme de développement territorial, consultant en développement local, ou coordinateur régional pour une ONG internationale.
### Poursuivre ses études
Master en Développement Local, en Économie Territoriale, ou en Gestion de la Coopération Décentralisée.' where slug='developpement-local-et-regional';
update public.filieres set accroche='Tenir les comptes et dire si une maison va bien ou mal.', description='Les chiffres racontent une histoire : une entreprise qui vend beaucoup peut quand même couler. Tu apprends à lire ces signes, à payer les bons impôts et à préparer un budget. Tous les secteurs ont besoin de ce savoir-faire.', programme_resume='Comptabilité générale et analytique, fiscalité, analyse financière et gestion du budget.', competences_visees='- Établir un bilan
- Calculer un impôt
- Alerter à temps quand l’argent manque', conseil='Apprends à bien te servir d’un tableur. Tu l’ouvriras presque tous les jours.', debouches='Pour qui ? Un compte qui ne tombe pas juste te démange jusqu’à ce que tu trouves l’erreur.
Le secteur qui recrute le plus : les entreprises et institutions de toute nature, puisque la comptabilité est un besoin universel — c’est l’un des profils les plus recherchés sur le marché de l’emploi béninois.
### Comptable en entreprise
Enregistrer chaque dépense et chaque recette, puis préparer les déclarations d’impôts.
### Responsable financier
Décider où va l’argent de l’entreprise et prévenir quand il commence à manquer.
### Auditeur financier
Contrôler les comptes d’une entreprise pour le compte d’un cabinet extérieur, sans se laisser influencer.
### Auditeur interne
Vérifier de l’intérieur que personne ne contourne les règles de la maison.
### Gestion financière du secteur culturel
Tenir le budget d’un festival ou d’un musée, où l’argent est souvent compté.
### Évoluer dans sa carrière
Directeur financier, expert-comptable (avec une certification complémentaire), ou consultant en audit et gestion.
### Poursuivre ses études
Master en Comptabilité, Contrôle, Audit (CCA), ou préparation au diplôme d’expertise comptable (DECOFI, DSCG) pour les plus ambitieux.' where slug='gestion-financiere-et-comptable';
update public.filieres set accroche='Garder vivants les palais, les objets et les traditions du Bénin.', description='Les palais royaux d’Abomey, la route de l’esclave à Ouidah, les masques Guèlèdè : ce trésor a besoin de gardiens. Tu apprends à le protéger, à le raconter aux visiteurs et à en faire vivre ceux qui habitent autour.', programme_resume='Droit du patrimoine, histoire et géographie culturelles, gestion des musées et des sites, bases du tourisme.', competences_visees='- Décrire et classer un objet ancien
- Concevoir une visite guidée
- Protéger un site fragile', conseil='Visite un site avec l’œil du professionnel : qu’est-ce qui est bien montré, qu’est-ce qui se perd ?', debouches='Pour qui ? Au musée, tu lis toutes les étiquettes et tu voudrais en écrire de meilleures.
Le secteur qui recrute le plus : le tourisme culturel et patrimonial, en développement au Bénin avec la valorisation croissante de sites comme Ouidah, Abomey ou Ganvié.
### Droit et gestion administrative du patrimoine
Empêcher qu’un objet ancien soit volé, vendu ou détruit, avec la loi comme outil.
### Conservation et gestion de musées
Prendre soin des objets d’un musée et imaginer comment les montrer au public.
### Gestion et médiation de sites patrimoniaux
Accueillir le public sur un site historique et le protéger, comme les palais royaux d’Abomey.
### Tourisme culturel
Créer un circuit de visite qui raconte nos royaumes, nos danses et nos marchés.
### Recherche et documentation patrimoniale
Recueillir la mémoire des anciens et des objets avant qu’elle ne se perde.
### Évoluer dans sa carrière
Directeur de musée, chef de projet patrimoine pour une organisation internationale (UNESCO, ICCROM), ou consultant en valorisation touristique et culturelle.
### Poursuivre ses études
Master en Gestion du Patrimoine, en Muséologie, ou en Tourisme Culturel, au Bénin ou dans des institutions internationales spécialisées.' where slug='gestion-du-patrimoine-culturel';
update public.filieres set accroche='La géographie des gens : où ils vivent, bougent et travaillent.', description='Pourquoi tant de monde à Cotonou et si peu ailleurs ? À la FASHS, on entre dans la géographie par les populations et l’économie. Tu enquêtes, tu compares, tu apprends aussi à enseigner la matière.', programme_resume='Géographie humaine et économique, puis enquête de territoire et initiation à l’enseignement de la géographie.', competences_visees='- Étudier les déplacements d’une population
- Lire des données de territoire
- Préparer une leçon de géographie', conseil='Les titulaires d’un DEAT peuvent aussi y prétendre. Vérifie que ta série figure bien dans la liste.', debouches='Pour qui ? Dans un pays, ce sont d’abord les habitants qui t’intéressent, ensuite le relief.
Le secteur qui recrute le plus aujourd’hui : l’enseignement, débouché le plus direct pour les diplômés de cette filière.
### Enseignement
Faire lire des cartes et comprendre le monde à des collégiens.
### Recherche en géographie humaine
Chercher pourquoi les gens quittent un village ou s’installent dans un autre.
### Assainissement et gestion territoriale
Travailler avec une mairie sur la propreté des quartiers et l’usage des terrains.
### Bureaux d’études territoriaux
Aller interroger les habitants, puis écrire l’étude qui guidera un projet.
### Évoluer dans sa carrière
Responsable pédagogique, chercheur en géographie, ou consultant en études territoriales.
### Poursuivre ses études
Master en Géographie Humaine, en Population et Développement, ou en Aménagement du Territoire.' where slug='geographie-et-amenagement-du-territoire-2';
update public.filieres set accroche='Comprendre pourquoi on pense, on ressent et on agit ainsi.', description='Un enfant ne parle plus à l’école. Est-il timide, triste, malentendant ? Le psychologue observe avant de conclure. Tu étudies le développement humain, les émotions et les méthodes pour écouter sans juger.', programme_resume='Psychologie générale, développement humain et grands courants. En fin de parcours, tu approches la psychologie de l’enfant et la clinique, avec un stage en structure spécialisée.', competences_visees='- Mener un entretien d’écoute
- Observer un comportement
- Reconnaître quand il faut passer le relais', conseil='La licence ne suffit pas pour ouvrir un cabinet : il faut un master. Prévois ces années en plus.', debouches='Pour qui ? Tes amis se confient à toi, et tu te demandes souvent ce qui se cache derrière leurs mots.
Le secteur qui recrute le plus dès la licence : l’éducation spécialisée et l’accompagnement de publics à besoins particuliers.
### Accompagnement éducatif spécialisé
Aider des enfants sourds ou aveugles à apprendre, avec d’autres moyens que la parole ou le tableau.
### Centres d’accueil en santé mentale
Accompagner des adultes en souffrance psychique, aux côtés des soignants.
### Enseignement
Aider les enseignants à comprendre pourquoi un élève décroche.
### Ressources humaines et accompagnement en entreprise
Participer aux recrutements d’une entreprise et écouter ce qui se passe dans ses équipes.
### Psychologue clinicien (après master)
Recevoir des personnes en détresse et les aider à aller mieux. Le master est obligatoire.
### Évoluer dans sa carrière
Psychologue clinicien, psychologue du travail, ou responsable d’un centre d’accompagnement spécialisé.
### Poursuivre ses études
Master en Psychologie Clinique, en Psychologie du Développement, ou en Psychologie du Travail — une poursuite quasi indispensable pour exercer pleinement ce métier.' where slug='psychologie';
update public.filieres set accroche='Réfléchir à la meilleure façon d’apprendre et de faire apprendre.', description='Pourquoi certains élèves décrochent-ils alors que leur professeur est excellent ? La question dépasse la salle de classe. Tu étudies comment on apprend, comment un système scolaire fonctionne et comment bâtir une formation qui marche.', programme_resume='Psychologie de l’apprentissage et systèmes éducatifs, puis ingénierie de la formation et évaluation des dispositifs.', competences_visees='- Construire une séance de formation
- Évaluer si un cours atteint son but
- Adapter une méthode à des adultes', conseil='Si ton but unique est d’enseigner une matière au collège, regarde d’abord les filières de l’ENS.', debouches='Pour qui ? Tu as souvent pensé que tel cours aurait pu être mieux expliqué, et tu sais comment.
Le secteur qui recrute le plus : l’enseignement, en particulier dans les collèges et lycées.
### Enseignement en collège et lycée
Enseigner en sachant comment on apprend, ce qui change beaucoup de choses en classe.
### Conception de programmes de formation
Construire une formation de A à Z pour une ONG ou un centre professionnel.
### Politiques éducatives et administration scolaire
Travailler au ministère sur les programmes, les examens ou la carte des écoles.
### Formation d’adultes
Former des adultes qui ont déjà un métier, et parfois plus d’expérience que toi.
### Recherche en sciences de l’éducation
Étudier pourquoi certaines écoles réussissent mieux que d’autres.
### Évoluer dans sa carrière
Conseiller pédagogique, responsable de programme de formation, ou inspecteur de l’éducation.
### Poursuivre ses études
Master en Sciences de l’Éducation, en Ingénierie de la Formation, ou en Politiques Éducatives.' where slug='sciences-de-leducation-et-de-la-formation';
update public.filieres set accroche='Apprendre à penser par soi-même, et à le défendre.', description='Qu’est-ce qu’une loi juste ? Peut-on être libre et obéir ? À la FASHS, tu prends le temps de creuser, avec les philosophes d’hier et ceux d’Afrique aujourd’hui. On y écrit beaucoup, on y discute encore plus.', programme_resume='Histoire de la philosophie, métaphysique, éthique et politique, puis pensée contemporaine, philosophie africaine et initiation à l’enseignement.', competences_visees='- Construire un raisonnement
- Démonter un argument faible
- Écrire une dissertation claire', conseil='L’enseignement est la première porte de sortie. Assure-toi que cette idée te plaît aussi.', debouches='Pour qui ? Tu réponds souvent à une question par une autre question.
Le secteur qui recrute le plus, quasiment sans alternative directe : l’enseignement de la philosophie dans le secondaire.
### Enseignement en collège et lycée
Apprendre à des élèves de terminale à douter, à questionner et à répondre avec des arguments.
### Rédaction et médias
Écrire des articles d’opinion ou des discours, là où il faut une pensée claire.
### Administration publique et conseil
Rédiger des notes et éclairer des décisions dans un ministère ou un cabinet.
### Recherche académique
Poursuivre jusqu’au doctorat, par exemple sur les pensées africaines.
### Évoluer dans sa carrière
Responsable pédagogique, inspecteur de philosophie, ou chercheur universitaire.
### Poursuivre ses études
Master en Philosophie, avec des spécialisations possibles en éthique appliquée, philosophie politique, ou philosophie africaine.' where slug='philosophie';
update public.filieres set accroche='Étudier la société pour mieux intervenir auprès des familles.', description='À la FASHS, la socio-anthropologie regarde du côté de l’action sociale : pauvreté, entraide, politiques d’aide. Tu vas à la rencontre des gens, tu analyses ce qu’ils vivent, et tes conclusions servent à mieux les accompagner.', programme_resume='Sociologie et anthropologie générales, puis intervention sociale et étude des politiques sociales.', competences_visees='- Enquêter auprès de familles
- Analyser une aide sociale
- Écrire un rapport utile à une ONG', conseil='Les séries de gestion sont admises aussi. Un bac G peut donc mener ici.', debouches='Pour qui ? Tu veux comprendre les problèmes sociaux avant de proposer une réponse.
Le secteur qui recrute le plus : les centres sociaux, ministères et projets sociaux, où la compréhension fine du contexte local est indispensable.
### Intervention dans les centres sociaux
Accompagner dans un centre social des personnes que la vie a bousculées.
### Ministères et administrations sociales
Aider à concevoir une aide publique qui tienne compte des habitudes des gens.
### ONG et projets de développement
Écouter un village avant de lancer un projet, pour ne pas construire ce dont personne ne veut.
### Recherche en sciences sociales
Mener des enquêtes sur nos sociétés, au Bénin et chez nos voisins.
### Évoluer dans sa carrière
Responsable de projets sociaux, consultant en anthropologie appliquée, ou chargé d’études pour une institution publique.
### Poursuivre ses études
Master en Sociologie, en Anthropologie, ou en Travail Social et Développement Communautaire.' where slug='socio-anthropologie-2';
update public.filieres set accroche='Fouiller les archives et la terre pour retrouver notre passé.', description='Un morceau de poterie peut dater un village entier. Tu apprends à faire parler les objets, les archives et la mémoire des anciens, du temps des royaumes jusqu’au Bénin d’aujourd’hui.', programme_resume='Histoire générale, recherche documentaire et archéologie, puis passé ouest-africain, techniques de fouille et conservation.', competences_visees='- Vérifier la fiabilité d’une source
- Participer à une fouille
- Raconter l’histoire d’un lieu', conseil='Enregistre un ancien de ta famille qui raconte son enfance. Tu viens de faire ta première collecte.', debouches='Pour qui ? Tu demandes toujours à tes grands-parents comment c’était avant.
Le secteur qui recrute le plus : l’enseignement, débouché le plus direct, mais avec des opportunités réelles dans la valorisation du patrimoine.
### Enseignement
Raconter le passé à des élèves, des royaumes anciens à l’indépendance.
### Conservation de musée
Classer, protéger et présenter ce que les siècles nous ont laissé.
### Recherche documentaire et archives
Retrouver, trier et conserver les vieux papiers qui prouvent notre histoire.
### Gestion du patrimoine culturel
Faire vivre un palais royal ou un lieu de mémoire, entre protection et visites.
### Recherche archéologique de terrain
Fouiller le sol avec patience et pinceau, au sein d’une équipe de chercheurs.
### Évoluer dans sa carrière
Conservateur en chef, directeur d’un site patrimonial, ou chercheur reconnu en histoire ouest-africaine.
### Poursuivre ses études
Master en Histoire, en Archéologie, ou en Gestion du Patrimoine, avec possibilité de poursuivre en doctorat pour la voie académique.' where slug='histoire-et-archeologie';
update public.filieres set accroche='Aider les équipes à travailler mieux sans s’épuiser.', description='Trop de pression, un chef qui crie, des collègues qui ne se parlent plus : le travail peut faire mal. Tu apprends à comprendre ces situations et à les améliorer, avec les outils de la psychologie.', programme_resume='Psychologie générale et vie des organisations, puis recrutement, évaluation des compétences et prévention du stress au travail.', competences_visees='- Évaluer les forces d’un candidat
- Apaiser un conflit d’équipe
- Repérer un risque d’épuisement', conseil='Interroge deux ou trois adultes sur ce qui les fatigue au travail. Leurs réponses se ressemblent plus qu’on ne croit.', debouches='Pour qui ? Dans un travail de groupe, tu vois tout de suite qui bloque et pourquoi.
Le secteur qui recrute le plus : les grandes entreprises et administrations, qui développent progressivement une approche plus structurée de la gestion humaine.
### Psychologue du travail en entreprise
Comprendre pourquoi une équipe va mal, et aider l’entreprise à y remédier.
### Postes en administration
Améliorer l’organisation et l’ambiance d’un service public.
### Recrutement et évaluation des compétences
Faire passer des entretiens et des tests pour trouver la bonne personne.
### Formation et développement des compétences
Préparer des formations qui aident les salariés à mieux parler, gérer ou diriger.
### Prévention des risques psychosociaux
Prévenir le stress et l’épuisement au travail, un sujet encore neuf au Bénin.
### Évoluer dans sa carrière
Responsable du développement des talents, consultant en psychologie organisationnelle, ou directeur des ressources humaines.
### Poursuivre ses études
Master en Psychologie du Travail, en Gestion des Ressources Humaines, ou en Comportement Organisationnel.' where slug='psychologie-du-travail-et-des-organisations';
update public.filieres set accroche='Chercher la vérité et la raconter à tous.', description='Une rumeur court sur WhatsApp. Le journaliste, lui, appelle, vérifie, recoupe, puis publie. À l’ENSTIC, tu apprends à enquêter et à parler au public par l’écrit, la radio, la télé et le web.', programme_resume='Écriture de presse et droit des médias, puis radio, télévision, journalisme en ligne et animation de communautés.', competences_visees='- Vérifier une information
- Mener une interview
- Écrire un article court et juste', conseil='Il y a un concours. Lis et écoute l’actualité tous les jours, et résume-la en cinq lignes.', debouches='Pour qui ? Tu veux savoir ce qui s’est vraiment passé, même si la version officielle arrange tout le monde.
Le secteur qui recrute le plus aujourd’hui : les médias numériques et le community management, en pleine croissance à côté des médias traditionnels.
### Journaliste presse écrite, radio, télévision
Aller voir, interroger, vérifier, puis raconter à la radio, à la télé ou dans un journal.
### Journalisme en ligne
Écrire pour un site d’information, vite mais sans publier de rumeur.
### Chargé de relations presse
Parler aux journalistes au nom d’une entreprise ou d’une personnalité.
### Community management et gestion de communauté virtuelle
Animer la page d’un média, répondre aux gens et calmer les disputes.
### Réalisation et production audiovisuelle
Tourner et monter des reportages, si tu préfères l’image au texte.
### Gestion d’entreprise ou agence de presse
Fonder ton journal, ton site ou ton agence après quelques années de métier.
### Évoluer dans sa carrière
Vers rédacteur en chef, directeur de publication, ou correspondant pour des médias internationaux.
### Poursuivre ses études
Master en Journalisme, en Communication, ou spécialisation en journalisme d’investigation ou en journalisme de données (data journalism), au Bénin ou dans des écoles de journalisme reconnues d’Afrique et d’Europe.' where slug='journalisme';
update public.filieres set accroche='Devenir professeur d’agriculture, côté cultures.', description='Les futurs agriculteurs ont besoin de quelqu’un pour leur montrer. À l’ENSET, tu apprends le sol, les plantes et leurs maladies, puis la façon de transmettre ce savoir dans un lycée agricole.', programme_resume='Sols, vie des plantes, protection des cultures et travail sur parcelles-écoles. Ensuite, maraîchage, cultures de rente et préparation au métier d’enseignant.', competences_visees='- Conduire une parcelle
- Soigner une culture malade
- Animer un cours dans un champ', conseil='Une fois en poste, tu passeras tes journées dehors avec des élèves. Vérifie que les deux te plaisent.', debouches='Pour qui ? Tu fais pousser des choses et tu aimes expliquer comment.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique en production végétale.
### Professeur adjoint des Lycées et Collèges
Apprendre à des lycéens à préparer un sol, à semer et à protéger une culture.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou technicien agricole.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou en Agronomie.' where slug='production-vegetale';
update public.filieres set accroche='Filmer, enregistrer, monter : la technique derrière l’écran.', description='Au journal télévisé, on voit le présentateur. On ne voit pas la personne qui cadre, celle qui règle le son, celle qui monte en vingt minutes. Ce sont ces métiers de l’ombre que tu apprends à l’ENSTIC.', programme_resume='Prise de vue, son et montage. Tu poursuis avec la production pour le web, la publicité et les films d’entreprise.', competences_visees='- Cadrer proprement
- Enregistrer un son net dehors
- Livrer un montage à l’heure', conseil='L’entrée se fait sur concours. Si tu hésites avec le Journalisme, pose-toi la question : l’info ou l’image ?', debouches='Pour qui ? Tu préfères tenir la caméra que passer devant.
Le secteur qui recrute le plus : la production de contenus vidéo pour le digital, en croissance constante avec l’essor des plateformes en ligne et des réseaux sociaux.
### Cadreur, monteur, technicien audiovisuel
Tenir la caméra ou le logiciel de montage, pour une télé ou un studio.
### Production de contenus pour le digital
Créer des vidéos pour les réseaux sociaux, au rythme d’internet.
### Réalisation publicitaire et institutionnelle
Réaliser la publicité de trente secondes ou le film qui présente une entreprise.
### Technicien de studio (radio, web TV)
Régler micros, lumières et direct dans un studio de radio ou de télé en ligne.
### Évoluer dans sa carrière
Réalisateur, directeur de production, ou fondateur d’un studio de production audiovisuelle indépendant.
### Poursuivre ses études
Master en Production Audiovisuelle, spécialisation en réalisation ou en production multimédia, au Bénin ou dans des écoles spécialisées d’Afrique et d’Europe.' where slug='metiers-de-laudiovisuel-et-du-multimedia';
update public.filieres set accroche='Faire fonctionner l’État au quotidien.', description='Un acte de naissance, un permis, une décision de préfet : derrière chaque papier, il y a une règle et un agent. L’ENA forme ceux qui connaissent ces règles et coordonnent les services publics.', programme_resume='Droit administratif, gestion des moyens publics et procédures de l’État.', competences_visees='- Rédiger un courrier officiel
- Suivre une procédure sans erreur
- Coordonner un service', conseil='Le diplôme n’ouvre pas tout seul la porte de la fonction publique : il faut ensuite passer un concours.', debouches='Pour qui ? Servir ton pays te parle, et l’ordre ne t’ennuie pas.
Le secteur qui recrute le plus, sans surprise : la fonction publique béninoise, qui reste la voie de sortie quasi naturelle de cette filière.
### Attaché des affaires étrangères
Travailler au ministère des Affaires étrangères ou dans une ambassade, après un concours très sélectif.
### Attaché des services administratifs
Organiser le travail d’un bureau de l’État : dossiers, réunions, réponses aux citoyens.
### Inspecteur du Travail et de la Sécurité Sociale
Visiter des entreprises pour vérifier que les employés sont bien traités, et calmer les conflits avec le patron.
### Collectivités locales
Rejoindre une mairie, où l’on manque souvent de personnes formées à l’administration.
### Organisations internationales
Travailler à la CEDEAO, à l’ONU ou dans une structure du même genre, souvent après un master.
### Évoluer dans sa carrière
Avec l’ancienneté et la réussite à des concours supérieurs, tu peux évoluer vers directeur de cabinet, secrétaire général d’une administration, ou haut fonctionnaire.
### Poursuivre ses études
Master en Administration Publique, ou concours de cycle supérieur de l’ENA pour accéder aux postes de haute administration.' where slug='administration-generale';
update public.filieres set accroche='Veiller sur l’argent public.', description='L’impôt payé par le commerçant finance l’école de son fils. Entre les deux, il faut des gens pour collecter, compter et contrôler. Voilà ton futur rôle : budget, fiscalité, marchés publics.', programme_resume='Finances publiques, droit fiscal et procédures budgétaires de l’État et des communes.', competences_visees='- Préparer un budget public
- Vérifier une dépense
- Suivre un marché public', conseil='L’honnêteté est la première compétence ici. Une erreur ou un arrangement se paie cher.', debouches='Pour qui ? On te confie la caisse du groupe parce que tout le monde te fait confiance.
Le secteur qui recrute le plus : les administrations financières de l’État (impôts, trésor, marchés publics).
### Attaché des services financiers dans les Impôts
Calculer et vérifier les impôts des entreprises et des particuliers, aux Impôts. On y entre par un concours.
### Attaché des services financiers dans les Collectivités locales
Tenir l’argent d’une mairie ou d’une préfecture : ce qui rentre, ce qui sort, ce qui reste.
### Gestion des marchés publics
Vérifier que l’État choisit ses fournisseurs honnêtement, sans favoriser un ami.
### Trésor public
Garder la caisse de l’État : encaisser, payer et noter chaque mouvement.
### Évoluer dans sa carrière
Inspecteur des finances, directeur départemental des impôts, ou conseiller financier au sein d’un ministère.
### Poursuivre ses études
Master en Finances Publiques, en Fiscalité, ou en Administration Financière, avec possibilité de concours pour des postes de haute administration financière.' where slug='administration-des-finances';
update public.filieres set accroche='Le bras droit sans qui le bureau s’arrête.', description='Le directeur a trois réunions, un dossier perdu et un avion à prendre. Tu gardes tout en ordre. Agenda, courriers, comptes rendus, classement : à l’ENA, tu apprends à tenir la maison administrative.', programme_resume='Techniques administratives, bureautique poussée et bases du droit administratif.', competences_visees='- Organiser une réunion
- Rédiger un compte rendu
- Classer pour retrouver en une minute', conseil='Apprends à taper vite et sans regarder le clavier. Ce petit avantage dure toute la carrière.', debouches='Pour qui ? Tes affaires sont rangées, et tu penses à ce que les autres oublient.
Le secteur qui recrute le plus : les services administratifs de l’État, mais aussi les entreprises privées qui ont besoin de fonctions de secrétariat qualifié.
### Attaché des services administratifs (Secrétariat et Gestion)
Faire tourner un bureau : courriers, réunions, dossiers, appels.
### Assistanat de direction
Être le bras droit d’une direction, celui ou celle qui pense à tout avant les autres.
### Gestion documentaire et archivage
Ranger, protéger et retrouver les documents, sur papier comme sur ordinateur.
### Secteur privé
Gérer l’administration d’une entreprise privée, petite ou grande.
### Évoluer dans sa carrière
Responsable administratif, chef de bureau, ou assistant de direction générale.
### Poursuivre ses études
Master en Gestion Administrative, ou spécialisation en Management des Organisations pour évoluer vers des postes de coordination plus larges.' where slug='secretariat-de-gestion';
update public.filieres set accroche='Ranger le savoir pour que chacun le retrouve.', description='Un document mal classé est un document perdu. Archiviste ou documentaliste, tu tries, tu conserves, tu numérises. Le métier passe du papier à l’écran, et on a besoin de gens qui connaissent les deux.', programme_resume='Archivage, gestion de bibliothèque et de centre de documentation, outils numériques de recherche et de stockage.', competences_visees='- Créer un plan de classement
- Numériser un fonds d’archives
- Aider quelqu’un à trouver la bonne source', conseil='Passe une matinée aux Archives nationales ou dans une bibliothèque : l’ambiance te dira si c’est pour toi.', debouches='Pour qui ? Tu ranges ta bibliothèque par thème, et tu en es fier.
Le secteur qui recrute le plus : les administrations publiques et les grandes institutions, qui ont besoin de professionnels pour structurer leurs archives et centres de documentation.
### Technicien supérieur en archivistique
Classer des kilomètres de dossiers pour que chacun puisse retrouver le sien.
### Technicien supérieur documentaliste
Tenir une bibliothèque ou un centre de documentation, et guider ceux qui cherchent.
### Gestion électronique de documents
Scanner, nommer et ranger les papiers d’une institution dans un système numérique.
### ONG et organisations internationales
Mettre de l’ordre dans les rapports d’une ONG internationale, qui en produit énormément.
### Évoluer dans sa carrière
Responsable d’un service d’archives, chef de projet de numérisation documentaire, ou consultant en gestion de l’information.
### Poursuivre ses études
Master en Sciences de l’Information et des Bibliothèques, ou en Archivistique, avec des poursuites possibles à l’international dans ce domaine spécialisé.' where slug='sciences-et-techniques-de-linformation-documentaire';
update public.filieres set accroche='Faire pousser plus, sans abîmer la terre.', description='Un champ de maïs qui jaunit pose une énigme : manque d’eau, sol fatigué, insecte ? À la FSA, tu apprends à trouver la cause et à conseiller le producteur. Les grandes cultures du pays sont ton terrain.', programme_resume='Agronomie et conduite des grandes cultures, puis contrôle de la qualité et gestion après la récolte.', competences_visees='- Diagnostiquer une plante malade
- Nourrir un sol épuisé
- Conseiller un agriculteur', conseil='Suis une saison entière dans un champ familial. Rien ne remplace le fait d’avoir semé et récolté.', debouches='Pour qui ? Tu aimes la science, à condition qu’elle ait les pieds dans la terre.
Le secteur qui recrute le plus : les projets d’appui agricole et les coopératives, qui ont besoin de techniciens capables de conseiller les producteurs sur le terrain.
### Entrepreneuriat agricole
Cultiver ta terre avec des méthodes modernes et en tirer un vrai revenu.
### Contrôle de qualité des cultures
Vérifier qu’une récolte respecte les exigences des acheteurs étrangers.
### Technicien en gestion et conservation
Aider les paysans à garder leur récolte plusieurs mois, loin des rats et de l’humidité.
### Conseil agricole et vulgarisation
Essayer une nouvelle pratique dans un champ d’école, puis la partager avec tout le village.
### Recherche agronomique
Chercher de meilleures variétés à l’INRAB, l’institut béninois de recherche agricole.
### Évoluer dans sa carrière
Responsable technique d’une coopérative agricole, chef de projet agricole pour une ONG, ou exploitant agricole reconnu.
### Poursuivre ses études
Master en Agronomie, en Production Végétale, ou en Amélioration des Plantes, au Bénin ou dans des écoles agronomiques régionales.' where slug='sciences-et-techniques-de-production-vegetale';
update public.filieres set accroche='Élever des animaux en bonne santé, pour la viande, le lait et les œufs.', description='Une poule stressée pond moins. Une vache mal nourrie donne peu de lait. L’élevage est une affaire de détails, et la FSA t’apprend à les maîtriser : alimentation, reproduction, hygiène, laboratoire.', programme_resume='Zootechnie, santé animale et laboratoire vétérinaire, puis élevages spécialisés et contrôle qualité.', competences_visees='- Composer une ration
- Suivre la reproduction d’un troupeau
- Repérer un animal malade', conseil='Ce n’est pas la filière pour devenir vétérinaire : pour cela, regarde l’EISMV de Dakar.', debouches='Pour qui ? Les animaux te font confiance, et les odeurs de ferme ne te dérangent pas.
Le secteur qui recrute le plus : les exploitations d’élevage et les laboratoires liés à la santé animale, en particulier dans les filières avicole et bovine.
### Technicien de laboratoire vétérinaire
Analyser le sang ou le lait d’un animal pour trouver ce qui le rend malade.
### Technicien en conduite et gestion des élevages
Suivre un élevage de près : ce que les bêtes mangent, quand elles naissent, comment elles grandissent.
### Technicien en zootechnie
Conseiller les éleveurs sur le choix des races et des aliments. La zootechnie, c’est la science de l’élevage.
### Industries agroalimentaires liées à l’élevage
Travailler dans une laiterie, une charcuterie ou une usine qui conditionne les œufs.
### Évoluer dans sa carrière
Responsable technique d’une exploitation d’élevage, chef de projet dans une filière animale, ou consultant en zootechnie.
### Poursuivre ses études
Master en Zootechnie, en Production Animale, ou passerelle vers les études vétérinaires via l’EISMV de Dakar.' where slug='sciences-et-techniques-de-production-animale';
update public.filieres set accroche='Protéger les forêts tout en laissant vivre ceux qui en dépendent.', description='On ne sauve pas une forêt en l’interdisant à tout le monde. Il faut compter les arbres, prévoir les coupes, s’entendre avec les éleveurs. La FSA t’apprend cet équilibre entre nature et besoins humains.', programme_resume='Foresterie et écologie des pâturages naturels, puis plans d’aménagement et gestion d’aires protégées.', competences_visees='- Faire l’inventaire d’une forêt
- Dresser un plan de gestion
- Négocier avec les riverains', conseil='Le travail peut t’emmener loin des villes pendant des semaines. À prendre en compte.', debouches='Pour qui ? Marcher des heures sous les arbres te repose plus que cela ne te fatigue.
Le secteur qui recrute le plus : les structures publiques et internationales de gestion environnementale, face à l’urgence de la préservation forestière.
### Gestionnaire des forêts et parcours naturels
Surveiller une forêt classée : qui coupe, qui chasse, qui fait paître ses bêtes, et avec quelle autorisation.
### Inventaire forestier
Compter et mesurer les arbres d’une forêt pour savoir ce que l’on peut couper sans l’épuiser.
### Plans d’aménagement forestier
Écrire le plan qui dit, sur plusieurs années, où planter, où couper et où ne rien toucher.
### ONG et projets de conservation
Participer à un projet qui sauve une forêt ou un animal menacé, avec les villages autour.
### Évoluer dans sa carrière
Responsable d’une réserve forestière, chef de projet de reboisement, ou expert en gestion durable des forêts.
### Poursuivre ses études
Master en Foresterie, en Gestion des Ressources Naturelles, ou en Écologie Appliquée, au Bénin ou dans des écoles forestières régionales.' where slug='amenagement-et-gestion-des-forets-et-parcours-naturels';
update public.filieres set accroche='Machines, irrigation et bassins de poissons : équiper la campagne.', description='Amener l’eau au champ, remplacer la houe par une machine, creuser un étang à poissons. Cette filière de la FSA touche à tout ce qui allège le travail et augmente la récolte.', programme_resume='Génie rural, hydraulique agricole et aquaculture, puis mécanisation et conception de fermes piscicoles.', competences_visees='- Tracer un petit réseau d’irrigation
- Choisir la bonne machine
- Dimensionner un étang', conseil='Le champ est large. Repère vite ce qui t’attire le plus : l’eau, le moteur ou le poisson.', debouches='Pour qui ? Tu as un côté ingénieur, et la ville ne te manque pas.
Le secteur qui recrute le plus : les projets d’aménagement de périmètres irrigués et le développement de l’aquaculture, deux domaines soutenus par l’État et les bailleurs internationaux.
### Périmètres irrigués
Faire marcher un grand champ arrosé, partagé entre beaucoup de familles.
### Aquaculture des pêches
Élever des poissons, pour soulager les lacs et les lagunes que l’on pêche trop.
### Mécanisation agricole
Aider les paysans à passer de la houe à la machine, sans se ruiner.
### Concepteur de fermes piscicoles
Dessiner bassins, arrivées d’eau et filtres d’une future ferme de poissons.
### Évoluer dans sa carrière
Responsable technique d’un grand périmètre irrigué, chef de projet aquacole, ou consultant en génie rural.
### Poursuivre ses études
Master en Génie Rural, en Aquaculture, ou en Gestion des Ressources Halieutiques, au Bénin ou dans des écoles spécialisées régionales.' where slug='genie-rural-mecanisation-agricole-peche-et-aquaculture';
update public.filieres set accroche='Du champ à l’assiette, garder le bon et le nourrissant.', description='Le manioc devient gari, le soja devient fromage. Transformer un aliment peut le sauver ou l’appauvrir. À la FSA, tu étudies ce passage délicat, avec un œil sur la santé de celui qui mange.', programme_resume='Biochimie des aliments et procédés de transformation, puis nutrition humaine et contrôle qualité.', competences_visees='- Conserver un produit sans perdre ses vitamines
- Contrôler l’hygiène d’une production
- Améliorer une recette locale', conseil='Regarde comment on prépare un produit que tu aimes, puis cherche pourquoi chaque étape existe.', debouches='Pour qui ? En cuisine, tu veux savoir ce qui se passe dans la marmite.
Le secteur qui recrute le plus : les industries agroalimentaires locales, en croissance avec la volonté nationale de transformer davantage les produits agricoles sur place plutôt que de les exporter bruts.
### Technique de diététique
Préparer des régimes pour un hôpital, une cantine ou un programme d’aide.
### Industries agroalimentaires
Participer à la fabrication de farines, de jus ou de fromages, et améliorer leurs recettes.
### Contrôle qualité alimentaire
Contrôler ce qui sort d’une usine ou d’une cuisine avant qu’on le mange.
### Nutrition dans les hôpitaux et centres de santé
Soigner la malnutrition des petits par l’alimentation, avec des repas pesés et suivis.
### Évoluer dans sa carrière
Responsable qualité d’une industrie agroalimentaire, chef de projet nutrition pour une ONG, ou consultant en technologie alimentaire.
### Poursuivre ses études
Master en Nutrition, en Technologie Alimentaire, ou en Sécurité Sanitaire des Aliments.' where slug='nutrition-et-technologie-alimentaires';
update public.filieres set accroche='Faire le lien entre la recherche agricole et les villages.', description='Une semence miracle ne sert à rien si personne n’en veut. Trop chère ? Goût différent ? Travail en plus ? Tu apprends à comprendre les choix des producteurs et à parler avec eux d’égal à égal.', programme_resume='Agroéconomie et sociologie rurale, puis vulgarisation agricole et étude des filières.', competences_visees='- Calculer si une culture rapporte
- Animer une réunion de producteurs
- Faire adopter une nouveauté', conseil='Parler une ou plusieurs langues nationales sera un vrai atout. Cultive-les.', debouches='Pour qui ? Tu sais discuter avec un chercheur le matin et un cultivateur l’après-midi.
Le secteur qui recrute le plus : les structures de vulgarisation agricole et les projets de développement rural, très présents au Bénin.
### Entreprise et ferme agricole
Aider une ferme à voir clair dans ses comptes et à choisir ce qui rapporte vraiment.
### Structures de recherche et vulgarisation
Porter au village une nouvelle semence ou une nouvelle méthode, et montrer qu’elle marche.
### Enseignement dans les lycées agricoles
Expliquer à des lycéens que cultiver ne suffit pas : il faut aussi compter, vendre et s’entendre.
### ONG de développement rural
Suivre sur le terrain un projet d’aide aux paysans, de la première réunion au bilan.
### Évoluer dans sa carrière
Responsable régional de vulgarisation agricole, chef de projet de développement rural, ou consultant en économie agricole.
### Poursuivre ses études
Master en Économie Agricole, en Sociologie Rurale, ou en Développement Rural.' where slug='agroeconomie-sociologie-et-vulgarisation-rurales';
update public.filieres set accroche='Créer sa propre entreprise agricole.', description='Beaucoup savent cultiver, peu savent en vivre bien. Ici, tu apprends les deux : produire et gérer. La formation te pousse à bâtir ton projet, à chiffrer ses besoins et à le défendre devant ceux qui peuvent le financer.', programme_resume='Agronomie et gestion d’entreprise, puis montage de projet et accès au financement. Tu présentes ton propre projet agricole devant un jury.', competences_visees='- Écrire un plan d’affaires
- Chercher un financement
- Gérer une petite ferme', conseil='Note tes idées dès maintenant, avec ce qu’elles coûteraient. Tu auras de l’avance.', debouches='Pour qui ? Tu te vois patron, avec des bottes.
Le secteur qui recrute le plus : en réalité, cette filière prépare davantage à l’auto-emploi qu’à un poste salarié classique — c’est sa spécificité et son objectif assumé.
### Gestionnaire de ferme
Avoir ta propre ferme et en être le vrai patron : cultures, bêtes, ouvriers, ventes.
### Entrepreneuriat dans la transformation agroalimentaire
Transformer l’ananas en jus ou le manioc en farine, puis trouver des clients.
### Accompagnement à l’entrepreneuriat agricole
Aider d’autres jeunes à lancer leur ferme, dans une ONG ou un centre d’appui.
### Accès au financement et montage de projets
Écrire le dossier qui convainc une banque ou un fonds de financer un projet agricole.
### Évoluer dans sa carrière
Avec la réussite de ton entreprise, tu peux évoluer vers dirigeant d’une exploitation de taille croissante, ou vers la diversification de tes activités agricoles.
### Poursuivre ses études
Master en Entrepreneuriat Agricole, ou formations spécialisées en gestion d’entreprise et financement agricole, au Bénin ou via des programmes d’incubation internationaux.' where slug='entreprenariat-agricole';
update public.filieres set accroche='Connaître les médicaments, de la molécule au comptoir.', description='Pour beaucoup de familles, la pharmacie est le premier endroit où l’on demande conseil. Mieux vaut que la réponse soit bonne. Tu apprends comment un médicament agit, avec quoi il ne faut pas le mélanger, et comment l’expliquer.', programme_resume='Chimie pharmaceutique, pharmacologie et délivrance des médicaments. Le diplôme d’État demande ensuite un cycle plus long.', competences_visees='- Repérer deux médicaments incompatibles
- Expliquer un traitement
- Travailler avec une grande précision', conseil='Compte plusieurs années après la licence avant de porter le titre de pharmacien.', debouches='Pour qui ? La chimie te plaît, et tu lis les notices jusqu’au bout.
Le secteur qui recrute le plus : les officines pharmaceutiques, présentes dans toutes les villes du pays.
### Pharmacien titulaire ou assistant d’officine
Délivrer les médicaments et conseiller les clients, avec l’espoir d’avoir un jour ta propre officine.
### Spécialisations en sciences de la santé, option pharmacie
Se spécialiser ensuite pour l’hôpital, l’industrie ou les analyses.
### Industrie pharmaceutique
Contrôler la fabrication ou la distribution des médicaments dans un laboratoire.
### Pharmacie hospitalière
Veiller à ce qu’un hôpital ne manque jamais du bon médicament.
### Santé publique et régulation pharmaceutique
Lutter contre les faux médicaments, au sein d’une agence de l’État.
### Évoluer dans sa carrière
Propriétaire de ta propre officine, responsable pharmaceutique d’un hôpital, ou cadre dans l’industrie pharmaceutique.
### Poursuivre ses études
Poursuite obligatoire vers le diplôme d’État de pharmacien, avec possibilité de spécialisation complémentaire.' where slug='pharmacie';
update public.filieres set accroche='Aider un corps blessé à bouger de nouveau.', description='Après une fracture, réapprendre à marcher prend du temps et de bonnes mains. Le kinésithérapeute masse, étire, encourage. Tu étudies les muscles et le mouvement, puis les gestes qui réparent.', programme_resume='Anatomie, physiologie du mouvement, massage et rééducation, avec une forte part de gestes pratiques.', competences_visees='- Évaluer une douleur ou un blocage
- Construire un programme d’exercices
- Masser avec la bonne pression', conseil='C’est un métier physique. Prends soin de ton propre dos avant de soigner celui des autres.', debouches='Pour qui ? Tu es patient, et tu sais encourager sans brusquer.
Le secteur qui recrute le plus : les hôpitaux et centres de rééducation, avec une demande croissante liée à l’augmentation des accidents et maladies chroniques.
### Kinésithérapeute en hôpital ou centre de santé
Aider un patient à remarcher après une opération ou un accident.
### Spécialisations en sciences de la santé, option kinésithérapie
Se former en plus aux enfants, aux sportifs ou aux problèmes de respiration.
### Cabinet privé
Ouvrir ton cabinet et recevoir tes propres patients, une fois l’expérience acquise.
### Kinésithérapie sportive
Accompagner un athlète avant l’effort, et surtout après la blessure.
### Évoluer dans sa carrière
Kinésithérapeute référent d’un service hospitalier, ou fondateur de ton propre cabinet.
### Poursuivre ses études
Spécialisations complémentaires en kinésithérapie sportive, pédiatrique, ou respiratoire, au Bénin ou à l’international.' where slug='kinesitherapie';
update public.filieres set accroche='Accompagner ceux qui traversent un moment difficile.', description='Une mère seule, un enfant sans papiers, un malade sans argent : chacun a des droits qu’il ignore souvent. Tu apprends à écouter, à orienter et à ouvrir les bonnes portes.', programme_resume='Travail social et protection sociale au Bénin, puis protection de l’enfance et accompagnement à l’hôpital.', competences_visees='- Écouter sans juger
- Monter un dossier d’aide
- Protéger un enfant en danger', conseil='On ne peut pas sauver tout le monde. Apprendre à souffler fait partie du métier.', debouches='Pour qui ? Tu ne détournes pas les yeux quand quelqu’un a besoin d’aide.
Le secteur qui recrute le plus : les hôpitaux et centres de santé, où l’accompagnement social des patients est de plus en plus reconnu comme essentiel.
### Technicien supérieur de l’action sociale
Aider une famille en difficulté à trouver un soin, un papier, un toit ou une aide.
### ONG et associations d’aide sociale
Rejoindre une association auprès d’enfants des rues, de personnes âgées ou de femmes seules.
### Protection de l’enfance
Mettre un enfant maltraité ou abandonné en sécurité, puis l’accompagner dans la durée.
### Institutions publiques de protection sociale
Travailler dans un service de l’État qui distribue les aides aux plus fragiles.
### Évoluer dans sa carrière
Responsable d’un service social hospitalier, coordinateur de programme social pour une ONG, ou cadre dans une institution de protection sociale.
### Poursuivre ses études
Master en Travail Social, en Santé Publique, ou en Politiques Sociales.' where slug='assistance-sociale';
update public.filieres set accroche='Soigner et prévenir par l’alimentation.', description='Diabète, tension, malnutrition des petits : l’assiette y est souvent pour quelque chose. À la FSS, tu apprends à composer un régime adapté à un malade, avec des aliments qu’on trouve au marché d’à côté.', programme_resume='Biochimie de la nutrition et diététique clinique, puis prise en charge de maladies précises et conduite de programmes de nutrition.', competences_visees='- Établir un régime pour un patient
- Dépister la malnutrition d’un enfant
- Donner un conseil réaliste', conseil='Côté santé et patients, tu es au bon endroit. Pour l’usine et les procédés, vois plutôt la technologie alimentaire.', debouches='Pour qui ? Tu crois qu’un bon repas peut valoir un médicament.
Le secteur qui recrute le plus : les hôpitaux et formations sanitaires, où la prise en charge nutritionnelle des patients est de plus en plus intégrée aux soins.
### Nutrition dans les hôpitaux et formations sanitaires
Suivre l’alimentation d’un malade du cœur ou des reins, au lit et après sa sortie.
### Programme de nutrition
Repérer les enfants trop maigres d’un village et aider les mères à les remettre en forme.
### Consultant en nutrition et diététique
Recevoir en cabinet ou en ligne des personnes qui veulent mieux manger.
### Industries agroalimentaires
Aider une usine à mettre moins de sucre, de sel et plus de bonnes choses.
### Évoluer dans sa carrière
Responsable d’un service de nutrition hospitalier, coordinateur de programme de nutrition pour une organisation internationale, ou consultant reconnu.
### Poursuivre ses études
Master en Nutrition Humaine, en Santé Publique, ou en Nutrition et Sécurité Alimentaire.' where slug='nutrition-et-dietetique';
update public.filieres set accroche='Trouver la maladie dans une goutte de sang.', description='Le médecin soupçonne, le laboratoire confirme. Au microscope ou avec une machine, tu cherches le parasite, la bactérie, le chiffre anormal. Personne ne te voit, mais tout le diagnostic repose sur ton résultat.', programme_resume='Biochimie, microbiologie et hématologie, avec beaucoup de paillasse, puis analyses spécialisées et contrôle qualité.', competences_visees='- Analyser un prélèvement
- Lire une lame au microscope
- Vérifier qu’un résultat est fiable', conseil='Une étiquette inversée peut changer un traitement. Si tu es du genre à vérifier deux fois, parfait.', debouches='Pour qui ? Tu es précis, et le contact permanent avec le public ne te manque pas.
Le secteur qui recrute le plus : les laboratoires d’analyses médicales, publics comme privés, présents dans tous les centres de santé du pays.
### Technicien de laboratoire des centres de santé
Prélever du sang, l’analyser et donner au médecin le résultat qui l’aidera à soigner.
### Assistant de recherche
Aider des chercheurs à comprendre une maladie, en préparant et en testant des échantillons.
### Contrôle qualité en laboratoire
Refaire des tests et vérifier les appareils, pour que chaque résultat remis au malade soit juste.
### Laboratoires privés indépendants
Travailler dans un laboratoire privé, puis peut-être ouvrir le tien après plusieurs années.
### Évoluer dans sa carrière
Responsable d’un laboratoire d’analyses, superviseur technique, ou chercheur en biologie médicale.
### Poursuivre ses études
Master en Biologie Médicale, en Sciences Biomédicales, ou spécialisation en microbiologie ou biochimie clinique.' where slug='analyse-biomedicale';
update public.filieres set accroche='Chercher l’eau cachée sous nos pieds.', description='Creuser au hasard coûte cher et ne donne souvent rien. L’hydrogéologue étudie les roches, trouve la nappe et dit où forer. À l’INE, tu apprends aussi à ne pas la vider trop vite.', programme_resume='Géologie, étude des nappes, techniques d’exploration et gestion durable de l’eau souterraine.', competences_visees='- Choisir l’emplacement d’un forage
- Suivre le niveau d’une nappe
- Contrôler la qualité d’une eau de puits', conseil='La géologie n’est pas toujours vue à fond au lycée. Un bon livre d’introduction t’aidera à démarrer.', debouches='Pour qui ? Tu te demandes d’où vient l’eau du puits, et combien de temps elle durera.
Le secteur qui recrute le plus : les projets d’accès à l’eau potable, financés par l’État et de nombreux bailleurs internationaux au Bénin.
### Hydrogéologue et hydrologue
Deviner où se cache l’eau sous la terre, avant de faire venir la foreuse.
### Chimiste des eaux et contrôle de qualité
Chercher dans l’eau ce que l’œil ne voit pas : sel, métaux, microbes.
### Ecohydrologie
Étudier comment l’eau, les arbres et les animaux dépendent les uns des autres.
### Contrôleur de qualité hygiénique
Vérifier que les forages d’un programme public donnent une eau sans danger.
### Évoluer dans sa carrière
Responsable d’un programme d’hydraulique villageoise, expert en ressources en eau, ou consultant pour des ONG spécialisées.
### Poursuivre ses études
Master en Hydrogéologie, en Gestion des Ressources en Eau, ou en Sciences de l’Environnement.' where slug='hydrogeologie-et-gestion-integree-des-ressources';
update public.filieres set accroche='Veiller sur les lacs, les lagunes et ceux qui y vivent.', description='Le lac Nokoué nourrit des milliers de familles. S’il étouffe sous les plantes et les déchets, tout le monde perd. L’écohydrologue observe ce lien entre l’eau et le vivant pour le protéger.', programme_resume='Écologie aquatique, hydrologie et gestion durable des zones humides.', competences_visees='- Évaluer la santé d’un lac
- Identifier une source de pollution
- Proposer une restauration', conseil='Tu sais nager et monter dans une pirogue ? Cela te servira plus souvent que tu ne crois.', debouches='Pour qui ? Tu pourrais regarder une lagune pendant des heures et y voir mille choses.
Le secteur qui recrute le plus : les projets de préservation des écosystèmes aquatiques, financés par des ONG environnementales et des bailleurs internationaux.
### Ecohydrologue
Protéger une lagune ou un marais en cherchant l’équilibre entre l’eau, les plantes et les pêcheurs.
### Hydrologue et hydrogéologue
Suivre une rivière ou une nappe souterraine en pensant aussi aux plantes et aux animaux qui en vivent.
### Contrôleur de qualité hygiénique des milieux aquatiques
Prélever l’eau d’un lac et repérer la pollution avant que les poissons meurent.
### ONG environnementales et projets internationaux
Restaurer une mangrove ou une berge avec une association et les villages voisins.
### Évoluer dans sa carrière
Responsable de programme de préservation des écosystèmes aquatiques, ou expert en gestion intégrée des ressources en eau.
### Poursuivre ses études
Master en Ecohydrologie, en Écologie Aquatique, ou en Gestion des Zones Humides.' where slug='ecohydrologie-et-gestion-integree-des-ressources';
update public.filieres set accroche='Prévoir l’inondation avant qu’elle n’arrive.', description='L’eau monte vite, mais elle prévient. Encore faut-il quelqu’un pour lire les signes, donner l’alerte et préparer les abris. Tu te formes à cette vigilance, face aux crues comme aux sécheresses.', programme_resume='Hydrologie appliquée aux risques, systèmes d’alerte précoce et stratégies d’adaptation au climat.', competences_visees='- Repérer les zones menacées
- Organiser une alerte
- Préparer un plan de secours', conseil='Regarde comment ta commune a géré la dernière inondation. Que ferais-tu autrement ?', debouches='Pour qui ? Quand tout le monde panique, tu réfléchis.
Le secteur qui recrute le plus : les structures publiques et internationales de gestion des risques et catastrophes, en renforcement constant au Bénin.
### Hydrologue et hydrogéologue spécialisé en gestion des risques
Annoncer la crue avant qu’elle arrive, pour que les familles aient le temps de partir.
### Contrôleur des travaux d’assainissement de base
Suivre les caniveaux et les bassins qui évitent à un quartier de finir sous l’eau.
### Auto-emploi en conseil environnemental
Conseiller à ton compte une commune ou une usine exposée aux inondations.
### Contrôleur du génie rural
Vérifier que digues, pistes et retenues d’eau résisteront à la prochaine grosse pluie.
### Évoluer dans sa carrière
Responsable de la gestion des risques pour une agence publique, ou expert en résilience climatique pour une organisation internationale.
### Poursuivre ses études
Master en Gestion des Risques et Catastrophes, en Hydrologie Appliquée, ou en Adaptation au Changement Climatique.' where slug='gestion-des-crises-et-risques-lies-a-leau-et-au-climat';
update public.filieres set accroche='Amener la bonne quantité d’eau au bon champ.', description='Trop d’eau noie la culture, pas assez la brûle. Entre les deux, il y a des canaux, des vannes et des calculs. L’INE t’apprend à dessiner ces aménagements pour que la récolte ne dépende plus seulement du ciel.', programme_resume='Génie rural, hydraulique agricole, irrigation, drainage et aménagement de périmètres cultivés.', competences_visees='- Calculer un besoin en eau
- Tracer un périmètre irrigué
- Contrôler un chantier rural', conseil='À comparer avec l’Hydraulique et Assainissement, plus tournée vers l’eau potable et la ville.', debouches='Pour qui ? Enfant, tu creusais des rigoles après la pluie pour guider l’eau.
Le secteur qui recrute le plus : les projets d’aménagement hydro-agricole, soutenus par l’État et les bailleurs internationaux pour renforcer la sécurité alimentaire.
### Hydrologue et hydrogéologue en milieu rural
Trouver l’eau pour un champ, l’amener quand il fait sec et l’évacuer quand il pleut trop.
### Contrôleur des travaux d’assainissement de base
Suivre la construction de latrines et de canaux dans les villages.
### Auto-emploi en aménagement hydro-agricole
Construire à ton compte de petits barrages ou des systèmes d’arrosage pour les fermes.
### Contrôleur du génie rural
Inspecter pour l’État pistes, puits et retenues d’eau des campagnes.
### Évoluer dans sa carrière
Responsable technique d’un grand périmètre irrigué, ou consultant en génie rural pour des projets internationaux.
### Poursuivre ses études
Master en Génie Rural, en Hydraulique Agricole, ou en Aménagement Hydro-agricole.' where slug='genie-rural-et-maitrise-de-leau';
update public.filieres set accroche='De l’eau propre au robinet, et l’eau sale traitée.', description='On ouvre le robinet sans y penser. Pourtant il a fallu capter, traiter, pomper, transporter. À l’INE, tu apprends tout ce trajet, à l’aller comme au retour, quand l’eau usée doit être nettoyée.', programme_resume='Hydraulique urbaine et rurale, traitement de l’eau et techniques d’assainissement.', competences_visees='- Dimensionner une conduite
- Suivre un chantier d’adduction
- Choisir un traitement adapté', conseil='La même spécialité existe à l’ENSTP, côté travaux publics. Compare les deux avant de classer tes vœux.', debouches='Pour qui ? Tu veux un métier dont l’utilité se voit dès le premier verre d’eau.
Le secteur qui recrute le plus : les projets d’adduction d’eau et d’assainissement, un des domaines les plus financés par les bailleurs internationaux au Bénin.
### Hydrologue et hydrogéologue
Trouver de l’eau et la conduire jusqu’aux robinets d’une ville ou d’un village.
### Contrôleur des travaux d’assainissement de base
Suivre la construction des égouts, des latrines et des stations qui évacuent l’eau sale.
### Auto-emploi dans les métiers de l’eau
Installer et réparer pompes et tuyaux à ton compte.
### Contrôleur du génie rural
Contrôler puits, barrages et canaux construits dans les campagnes pour le compte de l’État.
### Évoluer dans sa carrière
Responsable d’un programme national d’accès à l’eau, ou ingénieur hydraulicien senior pour un bureau d’études.
### Poursuivre ses études
Master en Hydraulique et Assainissement, ou spécialisation en gestion des services publics d’eau.' where slug='hydraulique-et-assainissement';
update public.filieres set accroche='Empêcher les maladies que transporte l’eau.', description='Une pompe neuve ne suffit pas si le seau est sale. L’EHA s’occupe des gestes autant que des tuyaux : se laver les mains, entretenir le point d’eau, construire des latrines qu’on utilise vraiment.', programme_resume='Hydraulique de base, liens entre eau et santé, animation communautaire autour de l’hygiène.', competences_visees='- Animer une séance d’hygiène
- Former un comité de point d’eau
- Réagir à une alerte de choléra', conseil='Les ONG recrutent souvent dans ce domaine. Un peu de bénévolat pendant tes études fera la différence.', debouches='Pour qui ? Tu sais convaincre sans gronder, et le terrain t’appelle.
Le secteur qui recrute le plus : les programmes de santé communautaire et d’hygiène publique, très actifs au Bénin via l’État et les ONG internationales.
### Contrôleur des travaux d’aménagement hydro-agricole
Surveiller canaux et retenues d’eau, pour qu’ils n’apportent pas le paludisme avec l’irrigation.
### Promotion de l’hygiène communautaire
Apprendre aux familles à garder l’eau propre, du puits jusqu’au verre.
### Gestion des points d’eau communautaires
Garder en état la pompe du quartier ou du village, et vérifier que son eau reste bonne.
### Réponse aux urgences sanitaires liées à l’eau
Partir là où le choléra ou l’inondation frappe, pour y ramener vite de l’eau potable.
### Évoluer dans sa carrière
Coordinateur de programme EHA pour une ONG internationale, ou expert en santé environnementale.
### Poursuivre ses études
Master en Santé Environnementale, en Eau Hygiène et Assainissement, ou en Santé Publique.' where slug='eau-hygiene-et-assainissement-eha';
update public.filieres set accroche='Mesurer l’eau des fleuves et des pluies pour mieux la partager.', description='Combien d’eau passe dans l’Ouémé en septembre ? Et dans dix ans ? L’hydrologue mesure, calcule et prévoit. Ses chiffres servent à construire un barrage, à répartir l’eau ou à éviter une pénurie.', programme_resume='Mesure des débits et des pluies, calcul, prévision et gestion partagée de la ressource. L’INE te donnera le détail des cours.', competences_visees='- Mesurer le débit d’une rivière
- Analyser des années de pluie
- Prévoir une ressource', conseil='Trois filières de l’INE portent presque le même nom. Celle-ci est la plus tournée vers le calcul.', debouches='Pour qui ? Les maths te plaisent davantage quand elles décrivent quelque chose qui coule.
### Hydrologue
Tu suis le niveau des cours d’eau et tu prévois les crues ou les manques, pour un service public ou un bureau d’études.
### Chimiste des eaux
Au laboratoire, tu analyses ce que l’eau contient pour savoir à quoi elle peut servir.
### Contrôle de qualité de l’eau
Tu vérifies qu’une eau distribuée ou vendue ne présente pas de danger pour ceux qui la boivent.' where slug='hydrologie-quantitative-et-gestion-integree-des-ressources';
update public.filieres set accroche='Piloter une usine qui fabrique nos aliments.', description='Un jus d’ananas doit avoir le même goût dans chaque bouteille, et rester sain des mois. Cela se joue sur la ligne de production : température, temps, propreté. L’EPAC te prépare à la conduire et à l’améliorer.', programme_resume='Génie des procédés alimentaires et contrôle qualité, puis conduite de ligne industrielle et audit.', competences_visees='- Régler une ligne de production
- Appliquer une norme d’hygiène
- Trouver pourquoi un lot est mauvais', conseil='C’est une filière d’atelier et d’usine. Pour conseiller des patients sur leur alimentation, choisis la diététique.', debouches='Pour qui ? Tu aimes voir une machine tourner rond, surtout si le résultat se mange.
Le secteur qui recrute le plus : les industries agroalimentaires béninoises, en croissance avec la volonté nationale de transformer davantage sur place les matières premières agricoles.
### Industries alimentaires
Faire tourner une usine de jus, de farine ou de biscuits en gardant la même qualité chaque jour.
### Industrie de fabrication de farines infantiles
Fabriquer des farines pour bébés, riches et sûres, qui aident à combattre la malnutrition.
### Structures chargées des normes
Vérifier qu’un produit mérite son label avant qu’il arrive au magasin.
### Audit et conseil en agroalimentaire
Visiter une usine, relever ce qui cloche et proposer comment mieux faire.
### Évoluer dans sa carrière
Responsable de production, directeur qualité d’une usine agroalimentaire, ou consultant en génie des procédés.
### Poursuivre ses études
Master en Génie des Procédés Alimentaires, en Ingénierie Agroalimentaire, ou en Qualité Industrielle.' where slug='genie-de-technologie-alimentaire';
update public.filieres set accroche='Des élevages productifs, des animaux sains, une viande sûre.', description='Avant d’arriver au marché, la viande a une histoire : une ferme, un abattoir, un contrôle. L’EPAC te fait suivre tout le parcours, avec un accent sur l’hygiène et la santé du bétail.', programme_resume='Zootechnie et santé animale, puis contrôle sanitaire des produits et gestion technique d’une exploitation.', competences_visees='- Prévenir une maladie dans un élevage
- Inspecter une viande ou un poisson
- Gérer une ferme au quotidien', conseil='Demande à visiter un abattoir contrôlé. C’est une étape du métier qu’il faut pouvoir supporter.', debouches='Pour qui ? Tu veux autant soigner l’animal que protéger celui qui le mange.
Le secteur qui recrute le plus : les cliniques vétérinaires et l’industrie agroalimentaire liée à l’élevage, en développement constant au Bénin.
### Cliniques et pharmacies vétérinaires
Assister le vétérinaire à la clinique et conseiller les propriétaires d’animaux.
### Abattoirs et contrôle des produits halieutiques
Inspecter la viande et le poisson, et écarter ce qui pourrait rendre malade.
### Industries agro-alimentaires et halieutiques
Transformer viande et poisson en produits fumés, séchés ou surgelés.
### Fermes agro-pastorales
Conseiller une ferme qui mélange cultures et bétail, pour que l’une nourrisse l’autre.
### Enseignement et recherche
Enseigner dans un lycée agricole, ou chercher comment mieux soigner les troupeaux.
### Évoluer dans sa carrière
Responsable technique d’une exploitation d’élevage de grande taille, ou expert en santé animale pour une organisation internationale.
### Poursuivre ses études
Master en Production Animale, ou passerelle vers les études vétérinaires complètes via l’EISMV de Dakar.' where slug='production-et-sante-animales';
update public.filieres set accroche='Des solutions techniques contre la pollution.', description='Une usine rejette une eau colorée dans la rivière. L’ingénieur de l’environnement ne fait pas que dénoncer : il conçoit le filtre. À l’EPAC, tu apprends à mesurer une pollution, à la traiter et à l’éviter dès le départ.', programme_resume='Sciences de l’environnement et génie des procédés, puis études d’impact et assainissement industriel.', competences_visees='- Réaliser une étude d’impact
- Choisir un procédé de dépollution
- Vérifier qu’une entreprise respecte les règles', conseil='La chimie sera ta meilleure alliée. Si elle te résiste au lycée, mets-toi à jour cet été.', debouches='Pour qui ? Tu as l’esprit technique et une conscience écologique.
Le secteur qui recrute le plus : les études d’impact environnemental, désormais exigées pour de nombreux projets d’infrastructure au Bénin.
### Aménagement et protection de l’environnement
Trouver des solutions pour qu’une usine ou une ville pollue moins.
### Assainissement industriel
Nettoyer l’eau et trier les déchets d’une usine avant qu’ils ne sortent de ses murs.
### Recherche en environnement
Chercher de nouvelles façons de dépolluer, à l’université ou dans un institut.
### Bureau d’études d’impact environnemental
Étudier ce qu’une route ou un barrage va changer pour la nature et les riverains. La loi l’exige avant les travaux.
### Cabinet QHSE (Qualité, Hygiène, Sécurité, Environnement)
Aider une entreprise à éviter accidents, gaspillage et pollution.
### Évoluer dans sa carrière
Responsable environnement d’une industrie, expert en études d’impact, ou consultant QHSE senior.
### Poursuivre ses études
Master en Génie de l’Environnement, en Gestion des Risques Industriels, ou en Ingénierie Environnementale.' where slug='genie-de-lenvironnement';
update public.filieres set accroche='Voir à l’intérieur du corps sans l’ouvrir.', description='Une ombre sur une radio, et tout le traitement change. Tu apprends à faire de bonnes images, à l’aide de rayons ou d’ultrasons, et à protéger le patient comme toi-même.', programme_resume='Physique des rayonnements et principes de l’imagerie, puis radiographie, échographie et radioprotection.', competences_visees='- Placer un patient pour un cliché
- Régler un appareil d’imagerie
- Appliquer les règles contre les rayons', conseil='Tu produis l’image, le médecin l’interprète. Si tu veux poser le diagnostic, c’est la médecine qu’il te faut.', debouches='Pour qui ? La physique t’a toujours paru plus belle quand elle sert à quelqu’un.
Le secteur qui recrute le plus : les centres hospitaliers, qui développent progressivement leurs capacités d’imagerie médicale.
### Radiologie et échographie en centres hospitaliers
Prendre la radio ou l’échographie qui permettra au médecin de voir l’intérieur du corps.
### Techniciens d’étude en entreprise
Installer et régler des appareils de radio ou d’échographie pour une société qui équipe les hôpitaux.
### Chefs de chantiers et conducteurs de travaux
Le guide officiel cite aussi les chantiers. C’est un vrai changement de métier, à voir comme une seconde option.
### Recherche en radiobiologie
Étudier ce que les rayons font au corps, pour soigner sans abîmer.
### Évoluer dans sa carrière
Responsable d’un service d’imagerie médicale, ou spécialiste en radioprotection.
### Poursuivre ses études
Master en Imagerie Médicale, en Radiophysique, ou spécialisation en radioprotection.' where slug='genie-dimagerie-medicale-et-de-radiobiologie';
update public.filieres set accroche='Concevoir et construire des bâtiments, des routes et des ponts.', description='Un pont tient parce que quelqu’un a fait le calcul avant de couler le béton. À l’EPAC, tu apprends ce calcul, puis tu suis l’ouvrage du plan jusqu’au chantier, coûts compris.', programme_resume='Résistance des matériaux, structures, technologie du bâtiment et dessin technique, puis gestion de chantier et estimation des coûts.', competences_visees='- Calculer une poutre
- Lire et dessiner un plan
- Estimer le prix d’une construction', conseil='Quatre écoles proposent le Génie civil. À l’ENSET on devient professeur ; ici on devient technicien, avec une base de conception.', debouches='Pour qui ? Devant un immeuble en travaux, tu t’arrêtes toujours pour regarder.
Le secteur qui recrute le plus : le BTP, en plein essor avec les grands projets d’infrastructures publiques et le développement immobilier privé au Bénin.
### Chefs de chantiers
Ouvrir le chantier le matin, répartir le travail et veiller à la sécurité de tous.
### Techniciens d’étude en entreprise
Calculer la bonne quantité de fer et de béton avant que le premier coup de pioche soit donné.
### Conducteurs de travaux
Faire avancer plusieurs équipes en même temps, sans dépasser le budget ni les délais.
### Laboratoires de contrôle
Écraser un cube de béton pour savoir s’il tiendra dans le bâtiment.
### Évoluer dans sa carrière
Ingénieur travaux senior, directeur de chantier, ou fondateur de ta propre entreprise de BTP.
### Poursuivre ses études
Cycle ingénieur en Génie Civil, Master en Structures ou en Génie Civil, au Bénin ou à l’international.' where slug='genie-civil';
update public.filieres set accroche='Mettre des machines au service des champs.', description='Une journée de labour à la main, une heure avec un motoculteur. Encore faut-il qu’il soit adapté au terrain et qu’il ne tombe pas en panne. L’EPAC t’apprend à le choisir, à l’améliorer et à l’entretenir.', programme_resume='Mécanique agricole et hydraulique des engins, puis conception d’équipements et gestion d’un parc de machines.', competences_visees='- Entretenir un tracteur
- Adapter un outil au sol local
- Planifier l’usage d’un parc de matériel', conseil='Traîne dans un atelier de réparation du quartier. On y apprend déjà la moitié des bons gestes.', debouches='Pour qui ? Le bruit d’un moteur qui démarre bien te fait plaisir.
Le secteur qui recrute le plus : la maintenance et la fabrication mécanique liées aux équipements agricoles, un secteur encore en développement mais stratégique.
### Fabrication mécanique et parcs machines
Fabriquer et réparer des machines dans un atelier spécialisé pour les fermes.
### Contrôle qualité des équipements
Tester une machine neuve ou réparée avant de la confier à un agriculteur.
### Maintenance des engins agricoles
Garder les tracteurs en marche pendant la courte saison où l’on en a le plus besoin.
### Mécanisation agricole
Conseiller une coopérative : quelle machine acheter, à combien, et comment la partager.
### Évoluer dans sa carrière
Responsable technique d’une société de matériel agricole, ou consultant en mécanisation agricole pour des projets de développement.
### Poursuivre ses études
Master en Machinisme Agricole, en Génie Mécanique, ou spécialisation en mécanisation agricole.' where slug='machinisme-agricole';
update public.filieres set accroche='Réparer les machines qui sauvent des vies.', description='Un appareil d’oxygène en panne, et c’est l’urgence. Le technicien biomédical est rarement remercié, pourtant l’hôpital ne tourne pas sans lui. Électronique, mécanique, sécurité : tu apprends à garder ces équipements en marche.', programme_resume='Électronique et mécanique appliquées, avec de vrais appareils médicaux, puis maintenance hospitalière et normes de sécurité.', competences_visees='- Diagnostiquer une panne d’appareil médical
- Planifier l’entretien d’un service
- Former les soignants à bien l’utiliser', conseil='Demande dans un hôpital combien d’appareils attendent d’être réparés. Tu mesureras l’utilité du métier.', debouches='Pour qui ? Réparer te plaît encore plus si quelqu’un en dépend.
Le secteur qui recrute le plus : les hôpitaux et cliniques, où la panne d’équipements médicaux est un problème récurrent faute de techniciens qualifiés.
### Technicien de laboratoire des centres de santé
Garder en état les appareils du laboratoire. S’ils tombent en panne, plus d’analyses pour les malades.
### Maintenance des équipements de laboratoires médicaux et vétérinaires
Réparer aussi des appareils électroniques hors de l’hôpital, dans une banque ou une usine.
### Maintenance des équipements électroniques
Réparer aussi des appareils électroniques hors de l’hôpital, dans une banque ou une usine.
### Distributeurs d’équipements médicaux
Vendre du matériel d’hôpital, l’installer et apprendre au personnel à s’en servir.
### Évoluer dans sa carrière
Responsable de la maintenance biomédicale d’un grand hôpital, ou consultant en équipement médical.
### Poursuivre ses études
Master en Génie Biomédical, en Ingénierie Hospitalière, ou spécialisation en maintenance d’équipements médicaux.' where slug='genie-biomedical-maintenance-biomedicale-et-hospitaliere';
update public.filieres set accroche='Suivre les mouvements de population pour bien planifier.', description='Un quartier double en quelques années : l’école est pleine, l’eau manque. Au CEFORP, tu apprends à voir venir ces changements avec la démographie, puis à les poser sur une carte pour agir au bon endroit.', programme_resume='Démographie et planification du territoire, puis SIG appliqués à la population et projets régionaux.', competences_visees='- Calculer une croissance de population
- Cartographier des besoins
- Suivre un programme de développement', conseil='Regarde un rapport de recensement du Bénin, librement consultable. S’il t’intrigue, tu es au bon endroit.', debouches='Pour qui ? Les tableaux de population et les cartes te parlent autant l’un que l’autre.
Le secteur qui recrute le plus : les institutions publiques de planification et les organismes de développement régional.
### Spécialiste en développement local
Prévoir combien d’écoles et de centres de santé il faudra quand la commune aura grandi.
### Spécialiste des questions de population
Étudier les naissances, les départs et le vieillissement pour un ministère ou une organisation internationale.
### Technicien supérieur en démographie/SIG et cartographie
Placer sur une carte où vivent les gens, pour décider où construire.
### Assistant en gestion et suivi de projets et programmes
Tenir le calendrier et les chiffres d’un projet de développement.
### Évoluer dans sa carrière
Démographe senior, responsable de planification régionale, ou consultant en population et développement.
### Poursuivre ses études
Master en Démographie, en Planification Régionale, ou en Population et Développement.' where slug='dynamique-de-population-et-planification-regionale';
update public.filieres set accroche='Acheter ici, vendre là-bas, sans se faire piéger.', description='Une cargaison de noix de cajou change plusieurs fois de mains avant d’arriver en Asie. À chaque étape, un prix, un contrat, une douane et une monnaie. Au CEFORP, tu apprends à négocier dans ce monde qui bouge vite.', programme_resume='Commerce international, économie et droit douanier, puis logistique et gestion du risque de change.', competences_visees='- Négocier un contrat
- Remplir un dossier de douane
- Se protéger d’une monnaie qui baisse', conseil='Suis pendant un mois le prix d’un produit exporté, comme le coton ou le cajou. Tu verras pourquoi le bon moment compte.', debouches='Pour qui ? Tu négocies tout, et souvent tu gagnes.
Le secteur qui recrute le plus : les sociétés d’import-export et le secteur logistique lié au commerce international.
### Technicien en négoce international
Remplir les papiers de douane et suivre les commandes venues d’ailleurs.
### Gestionnaire des relations maritimes internationales
Coordonner bateaux, conteneurs et camions autour du port de Cotonou.
### Sociétés de transit et de manutention
Accompagner la marchandise du quai jusqu’à la frontière, sans qu’elle reste bloquée.
### Cabinets de commerce international
Dire à une entreprise dans quel pays vendre, et par où commencer.
### Évoluer dans sa carrière
Responsable import-export, directeur commercial international, ou consultant en commerce international.
### Poursuivre ses études
Master en Commerce International, en Logistique Internationale, ou en Relations Économiques Internationales.' where slug='negoce-international';
update public.filieres set accroche='Travailler entre le quai, le navire et le client.', description='Le port ne dort jamais. Navires attendus, conteneurs à dédouaner, compagnies à rappeler : HERCI te forme à ce ballet entre terre et mer, au cœur de l’économie du Bénin.', programme_resume='Commerce international et logistique maritime, puis dossiers d’import-export et procédures portuaires et douanières.', competences_visees='- Suivre une cargaison jusqu’au client
- Parler avec une compagnie maritime
- Préparer des documents de transport', conseil='Les horaires d’un port ne sont pas ceux d’un bureau. Demande à quelqu’un qui y travaille de te raconter sa semaine.', debouches='Pour qui ? Les bateaux te font rêver, et la paperasse ne te fait pas fuir.
Le secteur qui recrute le plus : les entreprises liées au Port de Cotonou et au commerce import-export.
### Agent commercial import-export
Acheter ici, vendre là-bas, et suivre chaque conteneur entre les deux.
### Assistant responsable import-export
Préparer documents et rendez-vous d’un service d’import-export. C’est souvent le premier poste.
### Technicien commercial
Discuter prix et délais avec les clients, puis vérifier que tout est tenu.
### Chef de produits import-export
Suivre un seul produit de près, le riz ou les pièces auto par exemple, de l’achat à la vente.
### Achats internationaux
Chercher à l’étranger le bon fournisseur, au bon prix, et sans mauvaise surprise.
### Évoluer dans sa carrière
Responsable import-export, directeur des achats internationaux, ou consultant en commerce maritime.
### Poursuivre ses études
Master en Commerce International, en Logistique Maritime, ou en Relations Économiques Internationales.' where slug='gestion-des-relations-maritimes-internationales';
update public.filieres set accroche='Vendre un produit béninois au bout du monde.', description='Avoir un bon beurre de karité ne suffit pas : il faut trouver l’acheteur, comprendre sa culture et fixer le bon prix. À HERCI, tu travailles la stratégie et la négociation, bien au-delà du seul transport maritime.', programme_resume='Commerce international et techniques de vente, puis négociation et stratégie d’exportation.', competences_visees='- Choisir un marché étranger
- Négocier avec un acheteur d’une autre culture
- Bâtir une offre d’export', conseil='L’anglais est indispensable, une troisième langue est un cadeau. Commence tout de suite.', debouches='Pour qui ? Tu te vois signer un contrat avec quelqu’un qui vit à dix heures d’avion.
Le secteur qui recrute le plus : les entreprises exportatrices et importatrices, dans divers secteurs de l’économie béninoise.
### Chef de zone import-export
Suivre les ventes d’une entreprise dans plusieurs pays, du premier contact à la livraison.
### Responsable de force de vente international
Diriger des vendeurs répartis dans différents pays et fixer leurs objectifs.
### Chargé international
Chercher de nouveaux clients à l’étranger et négocier avec eux.
### Cabinets de conseil en commerce international
Aider une entreprise d’ici à vendre son karité ou ses noix de cajou dans un autre pays.
### Évoluer dans sa carrière
Directeur commercial international, ou fondateur de ta propre entreprise d’import-export.
### Poursuivre ses études
Master en Commerce International, en Marketing International, ou en Management des Affaires Internationales.' where slug='commerce-international';
update public.filieres set accroche='Devenir professeur de sport au collège et au lycée.', description='Faire courir quarante élèves, dont dix qui détestent ça, demande plus que des muscles. À l’INJEPS, tu pratiques plusieurs sports et tu apprends comment le corps travaille, puis comment donner envie de bouger.', programme_resume='Physiologie de l’effort, biomécanique et pratique de plusieurs disciplines, puis didactique de l’EPS et organisation de compétitions scolaires.', competences_visees='- Préparer une séance pour tous les niveaux
- Assurer la sécurité d’un groupe
- Organiser un tournoi', conseil='Il faut être en forme, même pour l’entrée. Ne commence pas l’entraînement la veille du concours.', debouches='Pour qui ? Tu encourages toujours le dernier de la course.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement de l’EPS dans les collèges et lycées.
### Professeur (PA/PCI d’EPS)
Faire courir, sauter et jouer des classes entières, au collège ou au lycée.
### Encadrement d’activités sportives scolaires
Entraîner l’équipe de l’établissement et préparer les tournois entre écoles.
### Master Éducation Physique, Sport et Développement Humain
Étudier deux ans de plus comment le sport aide à grandir et à vivre ensemble.
### Évoluer dans sa carrière
Inspecteur d’EPS, formateur de futurs enseignants, ou responsable pédagogique national du sport scolaire.
### Poursuivre ses études
Master en Éducation Physique, Sport et Développement Humain, à l’INJEPS lui-même.' where slug='education-physique-et-sportive';
update public.filieres set accroche='Faire progresser des athlètes jusqu’au haut niveau.', description='Entre deux joueurs aussi doués, c’est souvent le mieux préparé qui gagne. L’entraîneur dose l’effort, le repos et le mental. Tu étudies cette préparation, sport par sport.', programme_resume='Sciences de l’entraînement et physiologie du sport, puis préparation spécialisée et analyse de la performance.', competences_visees='- Planifier une saison
- Éviter la blessure de trop
- Analyser une performance en vidéo', conseil='Propose-toi comme assistant dans un club de jeunes. On apprend beaucoup au bord d’un terrain.', debouches='Pour qui ? Pendant un match, tu regardes le banc et la tactique autant que le ballon.
Le secteur qui recrute le plus : les clubs sportifs et fédérations, en développement au Bénin avec la professionnalisation progressive du sport local.
### Certificat d’Aptitude au Professorat Adjoint de Sport (CAPAS)
Obtenir le diplôme qui permet d’enseigner le sport comme professeur adjoint.
### Entraîneur / Préparateur physique
Préparer le corps d’un sportif : force, souffle, repos, retour après blessure.
### Master Éducation Physique, Sport et Développement Humain
Aller plus loin en deux ans sur la science de l’effort et de l’entraînement.
### Clubs sportifs et fédérations
Prendre en main une équipe, des poussins aux seniors, dans un club ou une fédération.
### Évoluer dans sa carrière
Entraîneur d’une équipe nationale, ou préparateur physique de renom pour des sportifs de haut niveau.
### Poursuivre ses études
Master en Éducation Physique, Sport et Développement Humain, ou formations spécialisées en préparation physique.' where slug='entrainement-sportif';
update public.filieres set accroche='Le sport et l’animation pour rapprocher les gens.', description='Un ballon, et deux quartiers qui ne se parlaient plus jouent ensemble. À l’INJEPS, tu apprends à te servir de ces moments pour construire des projets qui durent.', programme_resume='Développement communautaire et activités physiques à visée sociale, puis gestion de projets locaux.', competences_visees='- Animer un groupe mélangé
- Monter un projet de quartier
- Mesurer ce qu’il a changé', conseil='Raconte dans ta tête un moment où tu as réuni des gens. C’est le genre d’expérience qui parle pour toi.', debouches='Pour qui ? Tu es celui ou celle qui organise le match du dimanche.
Le secteur qui recrute le plus : les projets de développement local intégrant une dimension sportive et socio-éducative, souvent financés par des ONG ou des collectivités.
### Technicien Supérieur d’Action Socio-Educative
Réunir les jeunes d’un quartier autour du sport, de la santé ou de l’alphabétisation.
### Administrateur de programmes et projets de développement local
Coordonner les activités sportives et sociales d’une commune.
### Chef de projets
Conduire un projet décidé avec les habitants, pas à leur place.
### Spécialiste en planification et développement local
Aider une commune à choisir ses priorités pour les cinq prochaines années.
### Évoluer dans sa carrière
Coordinateur régional de programmes de développement, ou consultant en développement communautaire par le sport.
### Poursuivre ses études
Master en Développement Communautaire, en Sciences Sociales du Sport, ou en Gestion de Projets Sociaux.' where slug='developpement-communautaire';
update public.filieres set accroche='Apprendre aux adultes, ce n’est pas comme apprendre aux enfants.', description='Une commerçante de cinquante ans qui apprend à lire a déjà toute une vie de savoirs. On ne lui parle pas comme à une élève de CP. L’andragogie étudie comment former les adultes avec respect et efficacité.', programme_resume='Théories de l’apprentissage adulte et animation de groupe, puis formation continue et appui à ceux qui se lancent.', competences_visees='- Animer un atelier pour adultes
- Construire un programme d’alphabétisation
- Accompagner un changement de métier', conseil='Le mot est rare, alors prépare une phrase simple pour l’expliquer : « je forme des adultes ».', debouches='Pour qui ? Tu as déjà montré à un aîné comment se servir d’un téléphone, sans soupirer.
Le secteur qui recrute le plus : les organismes de formation continue et les programmes d’alphabétisation, portés par l’État et des ONG.
### Technicien Supérieur d’Action Socio-Educative
Animer des activités sociales et éducatives pour des adultes : alphabétisation, ateliers, vie de quartier.
### Administrateur d’Action Socio-Educative
Organiser des cours du soir pour des adultes qui veulent apprendre à lire ou changer de métier.
### Spécialiste en création et gestion d’entreprise
Aider un adulte à passer de l’idée à la petite entreprise, une étape après l’autre.
### Chef de projets en formation d’adultes
Préparer les formations d’une entreprise : le sujet, le formateur, le calendrier et le résultat.
### Évoluer dans sa carrière
Responsable de programme national de formation des adultes, ou consultant en ingénierie de la formation.
### Poursuivre ses études
Master en Andragogie, en Formation d’Adultes, ou en Ingénierie de la Formation.' where slug='andragogie';
update public.filieres set accroche='Les loisirs, pris au sérieux.', description='Colonies de vacances, parcs, fêtes de quartier, séjours : s’amuser, ça s’organise. Au Bénin, ce secteur commence à peine à se professionnaliser, et l’INJEPS forme ceux qui vont le bâtir.', programme_resume='Animation socio-éducative et récréative, puis gestion de programmes de loisirs et de tourisme.', competences_visees='- Inventer une activité pour chaque âge
- Gérer un camp de vacances
- Budgéter un événement', conseil='Le marché est encore à créer. Il te faudra une bonne dose d’initiative.', debouches='Pour qui ? Tu as toujours un jeu à proposer quand les autres s’ennuient.
Le secteur qui recrute le plus : le tourisme de loisir et l’événementiel, en développement dans les grandes villes béninoises.
### Technicien Supérieur d’Action Socio-Educative
Organiser jeux, sorties et colonies de vacances pour les enfants d’un quartier.
### Coordonnateur en programmes et projets de loisir et tourisme
Préparer le programme d’un centre de vacances, d’un hôtel ou d’un site touristique.
### Chef de projets en gestion du patrimoine
Imaginer une visite ou un festival qui fait vivre un lieu historique.
### Administrateur d’Action Socio-Educative
Gérer un centre de loisirs où se croisent enfants, jeunes et familles.
### Évoluer dans sa carrière
Directeur d’un centre de loisirs, responsable d’un parc récréatif, ou consultant en développement du tourisme de loisir.
### Poursuivre ses études
Master en Loisirs et Tourisme, en Animation Socio-Culturelle, ou en Gestion des Événements.' where slug='recreologie';
update public.filieres set accroche='Entreprendre pour régler un problème, pas seulement pour gagner.', description='Une boulangerie qui embauche des jeunes déscolarisés, c’est une entreprise et une cause à la fois. À l’ENS, tu apprends à faire tenir les deux ensemble : aider, et équilibrer les comptes.', programme_resume='Gestion de projet et action socio-éducative, puis création d’une structure sociale et moyens de la faire durer.', competences_visees='- Repérer un besoin réel
- Trouver un modèle qui se finance
- Convaincre des partenaires', conseil='C’est l’une des filières de l’ENS qui ne prépare pas d’abord au métier de professeur. Garde-le en tête.', debouches='Pour qui ? Tu veux changer quelque chose autour de toi, avec un projet qui tienne sans dons.
Le secteur qui recrute le plus : les structures d’action socio-éducative et l’entrepreneuriat social, en émergence au Bénin.
### Technicien Supérieur d’Action Socio-Educative
Lancer dans un quartier des activités qui apprennent un métier ou rendent service.
### Administrateur d’Action Socio-Educative
Gérer une structure sociale sans perdre de vue ceux pour qui elle existe.
### Création d’entreprise sociale
Fonder une entreprise qui gagne sa vie en réglant un problème : déchets, emploi des jeunes, accès aux soins.
### ONG et structures de développement communautaire
Soutenir des femmes et des jeunes qui montent une activité dans leur communauté.
### Évoluer dans sa carrière
Directeur d’une structure d’entrepreneuriat social, ou consultant en économie sociale et solidaire.
### Poursuivre ses études
Master en Entrepreneuriat Social, en Économie Sociale et Solidaire, ou en Gestion de Projets à Impact.' where slug='entreprenariat-social';
update public.filieres set accroche='Devenir professeur d’histoire-géo.', description='On se souvient tous d’un prof qui racontait si bien qu’on oubliait l’heure. À l’ENS, tu apprends l’histoire et la géographie, du Bénin au reste du monde, et surtout comment les faire aimer.', programme_resume='Histoire générale, géographie humaine et physique, puis Bénin et didactique des deux matières, avec des stages en classe.', competences_visees='- Raconter un événement avec clarté
- Utiliser une carte en classe
- Préparer une évaluation juste', conseil='Deux matières pour le prix d’une : assure-toi d’aimer aussi celle que tu préfères le moins.', debouches='Pour qui ? Tu racontes une bataille ou un voyage, et les autres t’écoutent.
Le secteur qui recrute le plus, sans surprise pour une ENS : l’enseignement secondaire.
### Professeur Adjoint des lycées et collèges
Enseigner deux matières d’un coup, l’histoire et la géographie, au collège ou au lycée.
### Interprète et notaire
Ces métiers cités par le guide sont rares après cette filière. Ils demandent une autre formation, en langues ou en droit.
### Recherche historique et géographique
Explorer un sujet encore peu écrit sur le passé ou les territoires du Bénin.
### Évoluer dans sa carrière
Professeur certifié, inspecteur pédagogique, ou formateur de futurs enseignants.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou spécialisation disciplinaire en histoire ou géographie pour la voie académique.' where slug='histoire-et-geographie';
update public.filieres set accroche='Devenir professeur d’espagnol.', description='Dans beaucoup de classes, l’espagnol commence tard et tout repose sur le premier professeur. L’ENS te prépare à cette rencontre : parler juste, faire parler les élèves, rendre la langue vivante.', programme_resume='Langue et culture hispaniques, avec une initiation à la pédagogie dès la licence et des stages dans des établissements.', competences_visees='- Faire parler une classe timide
- Expliquer une règle avec un exemple drôle
- Construire un cours progressif', conseil='Tu aimes l’espagnol mais pas l’idée d’enseigner ? La FLLAC propose une licence plus ouverte.', debouches='Pour qui ? Tu chanterais volontiers une chanson espagnole devant une classe.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement de l’espagnol en collège et lycée.
### Professeur Adjoint des lycées et collèges
Prendre en charge des classes d’espagnol dès la sortie de l’école, dans le public ou le privé.
### Interprète (Espagnol, Allemand et Anglais)
Utiliser tes deux ou trois langues pour traduire lors d’une rencontre ou d’un congrès.
### Évoluer dans sa carrière
Professeur certifié, formateur, ou responsable pédagogique en langue espagnole.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou spécialisation en didactique des langues.' where slug='espagnol-2';
update public.filieres set accroche='Devenir professeur d’allemand.', description='Peu d’établissements proposent l’allemand, donc chaque professeur compte. À l’ENS, tu perfectionnes la langue et tu apprends à la rendre moins intimidante pour des élèves qui débutent.', programme_resume='Langue et civilisation allemandes, méthodes d’enseignement et stages d’observation puis de pratique.', competences_visees='- Enseigner à de vrais débutants
- Corriger avec bienveillance
- Créer des supports simples', conseil='Regarde où l’allemand est enseigné au Bénin : tu sauras dans quelles villes tu pourrais travailler.', debouches='Pour qui ? Tu sais expliquer « der, die, das » sans que personne ne s’endorme.
Le secteur qui recrute le plus : l’enseignement de l’allemand, un profil rare et donc valorisé.
### Professeur Adjoint des lycées et collèges
Tenir une classe d’allemand. Les professeurs formés dans cette langue sont peu nombreux.
### Interprète (Espagnol, Allemand et Anglais)
Traduire à l’oral ou à l’écrit pour des structures allemandes installées au Bénin.
### Évoluer dans sa carrière
Professeur certifié, ou formateur pédagogique en langue allemande.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou séjour d’études en Allemagne via des bourses DAAD.' where slug='allemand-2';
update public.filieres set accroche='Devenir professeur d’anglais.', description='Tous les collégiens du pays apprennent l’anglais, il faut donc beaucoup de bons professeurs. À l’ENS, ton niveau de langue ne suffit pas : on t’apprend à tenir une classe nombreuse et à la faire parler.', programme_resume='Langue, culture et didactique de l’anglais, avec des périodes en établissement scolaire.', competences_visees='- Gérer une grande classe
- Travailler l’oral avec peu de matériel
- Évaluer des niveaux différents', conseil='Entraîne-toi : explique une règle d’anglais à un petit frère en trois minutes, chrono en main.', debouches='Pour qui ? Tu te sens bien debout devant un tableau, à parler anglais.
Le secteur qui recrute le plus, débouché quasi assuré : l’enseignement de l’anglais en collège et lycée.
### Professeur Adjoint des lycées et collèges
Enseigner l’anglais dans le secondaire. Presque tous les établissements en ont besoin.
### Interprète (Espagnol, Allemand et Anglais)
Traduire ce que deux personnes se disent quand elles ne partagent pas la même langue. Une autre voie que la salle de classe.
### Évoluer dans sa carrière
Professeur certifié, formateur pédagogique, ou inspecteur d’anglais.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou spécialisation en didactique des langues étrangères.' where slug='anglais-2';
update public.filieres set accroche='Devenir professeur de français.', description='Lire une consigne, écrire une lettre, défendre une idée : tout l’école passe par le français. À l’ENS, tu apprends la littérature et la langue, puis comment réconcilier avec elles un élève qui croit être nul.', programme_resume='Littérature, linguistique et méthodes d’enseignement, avec des stages en collège et lycée.', competences_visees='- Expliquer un texte à des élèves
- Corriger une copie utilement
- Donner le goût de lire', conseil='Les paquets de copies font partie du métier. Ceux qui l’aiment le disent : on s’y habitue.', debouches='Pour qui ? Une faute te fait lever un sourcil, mais tu corriges avec le sourire.
Le secteur qui recrute le plus, avec une demande structurelle constante : l’enseignement du français, socle du système scolaire béninois.
### Professeur Adjoint des lycées et collèges
Enseigner la grammaire, la rédaction et les grands textes à des classes de collège, puis de lycée.
### Interprète (Espagnol, Allemand et Anglais)
Peu de diplômés prennent ce chemin : il faut maîtriser une langue étrangère en plus du français.
### Évoluer dans sa carrière
Professeur certifié, inspecteur de français, ou formateur d’enseignants.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou spécialisation en didactique du français langue seconde.' where slug='francais';
update public.filieres set accroche='Devenir professeur de philosophie.', description='En terminale, on découvre la philo d’un coup, et souvent on a peur. L’ENS t’apprend à lever cette peur : partir d’une question simple, faire débattre, puis arriver à Platon sans perdre personne.', programme_resume='Grands textes et grands problèmes de la philosophie, pédagogie dès la licence et stages en lycée.', competences_visees='- Lancer un débat en classe
- Expliquer un auteur avec des mots simples
- Guider une dissertation', conseil='Pour étudier la philosophie sans viser la salle de classe, la FASHS de Calavi convient mieux.', debouches='Pour qui ? Tu rends claires les idées des autres, même les plus tordues.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement de la philosophie en classe de terminale.
### Professeur Adjoint des lycées et collèges
Préparer des classes de terminale à leur première vraie dissertation de philosophie.
### Interprète (Espagnol, Allemand et Anglais)
Très peu de diplômés vont vers ce métier. Il faut parler couramment une autre langue.
### Évoluer dans sa carrière
Professeur certifié, ou formateur pédagogique en philosophie.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou spécialisation académique en philosophie.' where slug='philosophie-2';
update public.filieres set accroche='Connaître la loi pour défendre, juger ou conseiller.', description='Un voisin construit sur ton terrain : qui a raison, et comment le prouver ? Le droit répond par des textes et des arguments. À la FADESP, tu vois toutes ses branches, du mariage au crime en passant par l’entreprise.', programme_resume='Méthode, institutions et droit civil au départ, puis droit constitutionnel et administratif avant d’élargir aux autres matières.', competences_visees='- Résoudre un cas pratique
- Lire un texte de loi sans se perdre
- Bâtir une plaidoirie', conseil='Les amphis sont très remplis. Travaille en petit groupe dès les premières semaines, sinon on se sent vite seul.', debouches='Pour qui ? Tu aimes avoir raison, mais tu acceptes de le prouver.
Le secteur qui recrute le plus, très large : l’administration publique, suivie par les professions juridiques libérales.
### Attaché des services administratifs
Entrer dans un ministère ou une préfecture en réussissant un concours de l’État.
### Attaché des affaires étrangères
Défendre les intérêts du Bénin dans le monde, après un concours où l’on compte peu d’élus.
### Auxiliaires de justice (avocat, huissier, notaire)
Avocat, huissier ou notaire : chacun demande encore une formation après la fac, puis un examen. Ce sont des métiers où l’on finit par travailler à son compte.
### Magistrature
Devenir juge ou procureur. Il faut un master, puis réussir le concours de l’École Nationale de la Magistrature.
### Consultant, policier, militaire
Conseiller une entreprise, ou passer un concours de la police ou de l’armée. Connaître la loi y est un vrai atout.
### Évoluer dans sa carrière
Avocat associé, magistrat, ou haut fonctionnaire.
### Poursuivre ses études
Master en Droit (Privé, Public, des Affaires...), indispensable pour accéder aux professions les plus qualifiées du droit.' where slug='droit';
update public.filieres set accroche='Comprendre le pouvoir : qui décide, comment et pourquoi.', description='Une loi passe, un pays change d’alliance. Que s’est-il joué avant ? À la FADESP, tu étudies les institutions, les relations entre États et la façon dont naît une décision publique.', programme_resume='Science politique et institutions béninoises, puis relations internationales et analyse des politiques publiques sur des cas réels.', competences_visees='- Analyser une décision publique
- Écrire une note de synthèse
- Comparer deux systèmes politiques', conseil='On étudie la politique, on n’y fait pas campagne. Sois prêt à examiner aussi les idées que tu n’aimes pas.', debouches='Pour qui ? Tu suis les débats à la radio et tu finis toujours par argumenter.
Le secteur qui recrute le plus : la diplomatie et les organisations internationales, débouchés emblématiques de cette filière.
### Diplomate
Représenter ton pays dans une ambassade. Le concours est très sélectif.
### Spécialiste des relations internationales
Rejoindre la CEDEAO, l’UEMOA ou une agence des Nations unies, le plus souvent après un master.
### Spécialiste des politiques publiques
Étudier une décision de l’État avant ou après son application.
### Sociologue des comportements politiques
Chercher pourquoi les gens votent, s’abstiennent ou changent d’avis.
### Évaluateur des politiques publiques
Mesurer si une loi ou un programme a tenu ses promesses.
### Gestionnaire de projets
Conduire un projet sur la démocratie, la paix ou la justice, pour une ONG.
### Évoluer dans sa carrière
Ambassadeur, conseiller politique senior, ou expert en relations internationales.
### Poursuivre ses études
Master en Sciences Politiques, en Relations Internationales, ou en Politiques Publiques.' where slug='sciences-politiques';
update public.filieres set accroche='Une base large en économie avant de choisir sa voie.', description='Pourquoi le prix du maïs grimpe-t-il en juillet ? Comment une entreprise fixe-t-elle ses salaires ? À la FASEG de Calavi, tu poses les fondations : économie, comptabilité, statistiques. La spécialité vient après.', programme_resume='Microéconomie, macroéconomie, comptabilité et statistiques appliquées, avant l’orientation vers une branche.', competences_visees='- Lire un graphique économique
- Tenir une comptabilité simple
- Expliquer une hausse de prix', conseil='Profite du tronc commun pour goûter à tout. Note ce qui t’ennuie : cela aide autant que ce qui te plaît.', debouches='Pour qui ? L’économie t’attire, mais tu ne sais pas encore par quel bout la prendre.
Le secteur qui recrute le plus : les administrations publiques et le secteur bancaire/financier, qui valorisent largement ce profil généraliste.
### Services déconcentrés de l’État, collectivités locales, ONG
Occuper un poste d’économie ou d’administration dans un service de l’État, une mairie ou une ONG.
### Analystes et statisticiens
Lire des séries de chiffres et en tirer trois phrases que tout le monde comprend.
### Comptable et planification des ressources financières
Prévoir les dépenses d’une administration, puis vérifier qu’elles sont tenues.
### Conseiller en microfinance et gestion des PME
Aider une petite entreprise à emprunter juste ce qu’elle pourra rendre.
### Agent de banque ou d’assurance
Accueillir les clients, ouvrir un compte, expliquer un prêt ou un contrat.
### Entrepreneur
Se servir de ces bases pour ouvrir ta propre affaire et savoir la gérer.
### Évoluer dans sa carrière
Économiste, directeur financier, ou cadre supérieur dans une administration.
### Poursuivre ses études
Master en Économie, en Gestion, ou spécialisation dans l’une des branches de l’économie appliquée (économétrie, finance, économie du développement).' where slug='sciences-economiques-et-de-gestion-tronc-commun';
update public.filieres set accroche='Prédire l’économie avec des équations.', description='Si l’essence augmente, de combien monteront les prix du marché ? L’économètre construit un modèle, le teste et donne une réponse chiffrée, avec sa marge d’erreur. Il faut aimer les maths, vraiment.', programme_resume='Mathématiques pour l’économie, statistique inférentielle et logiciels de traitement de données.', competences_visees='- Construire un modèle
- Tester une hypothèse
- Traduire un résultat pour un décideur', conseil='Le tronc commun de la FASEG demande moins de maths. Si tu hésites, compare tes notes de terminale à tes envies.', debouches='Pour qui ? Tu trouves qu’une bonne équation en dit plus qu’un long discours.
Le secteur qui recrute le plus : les cabinets d’études économiques et les institutions financières.
### Statisticien, économètre
Construire des modèles : si le prix du riz monte, que se passera-t-il ?
### Analyste économiste
Prévoir les ventes ou la croissance, pour qu’une entreprise prenne sa décision à temps.
### Conseiller en stratégies et prise de décisions
Traduire des tableaux de chiffres en conseils simples pour un dirigeant.
### Institutions publiques de statistique
Produire les chiffres officiels du pays, à l’INStaD par exemple : prix, emploi, population.
### Évoluer dans sa carrière
Économiste senior, chef d’un service d’études économiques, ou consultant en modélisation économique.
### Poursuivre ses études
Master en Économétrie, en Statistique Appliquée, ou en Économie Quantitative, notamment dans des écoles régionales comme l’ENSEA (Abidjan).' where slug='econometrie-et-statistiques-appliquees';
update public.filieres set accroche='Devenir un vrai professionnel des comptes et de l’audit.', description='L’auditeur arrive, ouvre les livres et cherche ce qui ne va pas. À la FASEG, tu apprends d’abord à tenir une comptabilité irréprochable, ensuite à contrôler celle des autres.', programme_resume='Comptabilité générale et analytique en profondeur, puis audit, finance et contrôle interne sur des cas concrets.', competences_visees='- Clôturer des comptes
- Mener un contrôle interne
- Repérer une anomalie', conseil='Après la licence, les certifications comptables font la différence. Renseigne-toi tôt sur celles qui sont reconnues ici.', debouches='Pour qui ? Tu as le goût du détail et un petit côté enquêteur.
Le secteur qui recrute le plus : les entreprises et banques, où les compétences comptables qualifiées sont systématiquement recherchées.
### Audits comptable ou financier
Examiner les comptes d’une entreprise et dire s’ils sont honnêtes.
### Contrôleur interne en banque et entreprise
Contrôler chaque semaine que les règles sur l’argent sont suivies.
### Comptable dans banque et entreprise
Tenir les livres de comptes d’une banque ou d’une société.
### Agent comptable
Enregistrer factures et paiements au quotidien. Un poste stable, fait de rigueur.
### Évoluer dans sa carrière
Directeur financier, expert-comptable (avec certification complémentaire), ou associé dans un cabinet d’audit.
### Poursuivre ses études
Master en Comptabilité, Contrôle, Audit (CCA), ou préparation aux diplômes d’expertise comptable.' where slug='sciences-et-techniques-comptables-et-financieres-stcf';
update public.filieres set accroche='Du microbe au volcan, étudier le vivant et la planète.', description='Une cellule, une feuille, un caillou : tout a une histoire à raconter. À la FAST de Calavi, tu passes du microscope aux sorties de terrain. Tu gardes plusieurs portes ouvertes, de l’enseignement à la recherche.', programme_resume='Biologie cellulaire et végétale, physiologie, sciences de la terre, travaux pratiques et sorties, puis une orientation enseignement ou recherche.', competences_visees='- Mener une expérience
- Reconnaître des roches et des plantes
- Rédiger un compte rendu scientifique', conseil='Le programme est vaste. Fais des fiches dès la première semaine, ton toi de juin te dira merci.', debouches='Pour qui ? Tu retournes les pierres pour voir ce qu’il y a dessous.
Le secteur qui recrute le plus : l’enseignement des SVT, débouché le plus direct et le plus accessible.
### Enseignement des SVT
Faire découvrir le corps, les plantes et les roches à des collégiens et à des lycéens.
### Techniciens de laboratoires et institutions de recherche
Préparer et observer des échantillons, vivants ou minéraux, pour des chercheurs.
### Écoles d’ingénieurs
Entrer dans une école d’ingénieurs tournée vers le vivant, l’eau ou la terre.
### Recherche scientifique
Étudier une plante, un animal ou un sol que personne n’a encore bien décrit.
### Évoluer dans sa carrière
Chercheur senior, professeur certifié, ou responsable d’un laboratoire de recherche.
### Poursuivre ses études
Master en Biologie, en Sciences de la Terre, ou en Écologie, avec possibilité de poursuivre en doctorat.' where slug='sciences-de-la-vie-et-de-la-terre';
update public.filieres set accroche='Comprendre la matière, la lumière et les réactions.', description='Pourquoi le fer rouille-t-il et pas l’or ? La physique-chimie prend ces questions au sérieux. À la FAST de Calavi, tu manipules beaucoup, puis tu choisis : enseigner, chercher ou viser une école d’ingénieurs.', programme_resume='Physique générale, chimie organique et minérale, avec un gros volume de laboratoire. La fin du parcours dépend de ton projet.', competences_visees='- Manipuler en sécurité
- Vérifier une loi par l’expérience
- Modéliser un phénomène', conseil='Les maths sont partout en physique. Garde-les au même niveau.', debouches='Pour qui ? Les expériences étaient ton moment préféré du cours.
Le secteur qui recrute le plus : l’enseignement des PCT, débouché le plus accessible pour un grand nombre de diplômés.
### Enseignement des PCT
Enseigner la physique, la chimie et la technologie, une matière appelée PCT.
### Techniciens de laboratoires et institutions de recherche
Mesurer, doser et comparer dans le laboratoire d’une usine ou d’un service public.
### Écoles d’ingénieurs
Poursuivre en école d’ingénieurs, en chimie, en énergie ou en matériaux.
### Recherche scientifique
Chercher à comprendre la matière, à l’université, sans savoir d’avance ce que l’on trouvera.
### Évoluer dans sa carrière
Chercheur, ingénieur chimiste, ou professeur certifié.
### Poursuivre ses études
Master en Physique, en Chimie, ou spécialisation en génie chimique ou énergétique.' where slug='physique-chimie';
update public.filieres set accroche='Des maths solides, et l’informatique pour s’en servir.', description='Les maths de l’université ne ressemblent pas à celles du lycée : on calcule moins, on démontre plus. À la FAST de Calavi, tu apprends cette rigueur et tu la mets à l’œuvre avec l’informatique.', programme_resume='Algèbre, analyse et informatique générale, puis maths appliquées et choix d’une voie : enseignement, ingénieur ou applications informatiques.', competences_visees='- Rédiger une démonstration
- Écrire un algorithme
- Modéliser un problème concret', conseil='Les premiers mois surprennent tout le monde. Accroche-toi et pose des questions, même celles qui te semblent bêtes.', debouches='Pour qui ? Chercher longtemps ne te décourage pas, et trouver te rend heureux.
Le secteur qui recrute le plus : l’enseignement des mathématiques, débouché massif compte tenu du grand nombre de diplômés et des besoins constants en professeurs de maths.
### Enseignement Maths
Rendre les maths moins effrayantes pour des collégiens et des lycéens.
### Techniciens de laboratoires et institutions de recherche
Faire des calculs pour des chercheurs en santé, en climat ou en informatique.
### Écoles d’ingénieurs
Poursuivre en école d’ingénieurs, côté informatique, statistique ou technique.
### Applications informatiques
Passer au code ou à l’analyse de données, que les maths rendent bien plus accessibles.
### Évoluer dans sa carrière
Chercheur en mathématiques, professeur certifié, ou data scientist après une spécialisation complémentaire.
### Poursuivre ses études
Master en Mathématiques, en Informatique, ou en Statistique Appliquée.' where slug='mathematiques-informatique-et-applications';
update public.filieres set accroche='Produire de l’électricité avec le soleil, le vent et les déchets.', description='Le soleil brille presque toute l’année au Bénin, et pourtant des villages restent dans le noir. À la FAST, tu étudies la physique derrière les panneaux et les systèmes d’énergie pour réduire cet écart.', programme_resume='Physique de l’énergie et électrotechnique, puis technologies solaires et systèmes énergétiques.', competences_visees='- Évaluer un besoin en énergie
- Comparer plusieurs sources
- Dimensionner une installation solaire', conseil='Quatre écoles touchent à l’énergie solaire. Ici, l’approche est surtout scientifique.', debouches='Pour qui ? Tu veux comprendre le panneau solaire, pas seulement le poser.
Le secteur qui recrute le plus : la production et fourniture d’énergie électrique, notamment via le développement du solaire au Bénin.
### Production et fourniture d’énergie électrique
Faire fonctionner une centrale, solaire ou autre, qui alimente des milliers de foyers.
### Fourniture de services énergétiques
Aider un hôtel ou un atelier à payer moins d’électricité.
### Bureaux d’études en énergie
Calculer combien de panneaux, de batteries et de câbles il faudra avant le début des travaux.
### Projets internationaux d’accès à l’énergie
Suivre des projets d’accès à l’électricité payés par des partenaires étrangers.
### Évoluer dans sa carrière
Ingénieur énergéticien, chef de projet solaire, ou consultant en transition énergétique.
### Poursuivre ses études
Master en Énergies Renouvelables, en Génie Énergétique, ou en Systèmes Électriques.' where slug='energies-renouvelables-et-systemes-energetiques';
update public.filieres set accroche='Lire l’ADN pour améliorer plantes et animaux.', description='Certaines variétés d’igname résistent à la maladie, d’autres non. Le secret est écrit dans leurs gènes. À la FAST, tu apprends à le lire et à préserver la richesse biologique du pays.', programme_resume='Génétique et biologie moléculaire, puis sélection végétale et animale et conservation des ressources génétiques.', competences_visees='- Extraire et étudier de l’ADN
- Suivre un croisement
- Conserver une variété locale', conseil='Le domaine est jeune au Bénin. Prévois un master, et peut-être un détour par l’étranger.', debouches='Pour qui ? En SVT, le chapitre sur l’ADN est celui que tu as lu deux fois.
Le secteur qui recrute le plus : la recherche en génétique et biotechnologies appliquées, portée par des instituts de recherche nationaux et internationaux.
### Recherche en Génétique et biotechnologies appliquées
Rejoindre un institut qui améliore les cultures et les races d’élevage.
### Laboratoire des industries
Contrôler dans une usine les microbes utiles, ceux du yaourt, de la bière ou des médicaments.
### Gestion des ressources génétiques
Protéger nos variétés anciennes de maïs, d’igname ou de poules avant qu’elles disparaissent.
### Entrepreneuriat en sélections végétales et animales
Créer une petite entreprise de semences ou de reproducteurs mieux adaptés à notre climat.
### Évoluer dans sa carrière
Chercheur senior en biotechnologies, responsable d’un laboratoire de recherche, ou consultant en amélioration génétique.
### Poursuivre ses études
Master en Génétique, en Biotechnologies, ou en Biologie Moléculaire, avec possibilité de poursuivre en doctorat.' where slug='genetique-biotechnologies-et-ressources-biologiques';
update public.filieres set accroche='Les microbes, amis et ennemis de nos aliments.', description='Sans microbes, pas de yaourt, pas d’akassa. Avec les mauvais, c’est l’intoxication. À la FAST, tu apprends à distinguer les uns des autres et à les faire travailler pour toi.', programme_resume='Microbiologie et procédés de transformation, puis contrôle microbiologique et création de nouveaux produits.', competences_visees='- Rechercher une bactérie dans un aliment
- Maîtriser une fermentation
- Garantir l’hygiène d’une production', conseil='Observe la fermentation du maïs à la maison, jour après jour. Tu tiens ton premier sujet d’étude.', debouches='Pour qui ? Ce qui grouille au microscope te fascine plus que ça ne te dégoûte.
Le secteur qui recrute le plus : l’industrie agroalimentaire, en croissance au Bénin avec la volonté de transformer davantage les produits agricoles sur place.
### Chef de production dans les industries
Diriger une ligne de production et traquer les microbes qui gâtent les aliments.
### Laboratoire en contrôle de qualité
Mettre un échantillon en culture et voir si une bactérie dangereuse s’y cache.
### Transformations agroalimentaires
Inventer un nouveau yaourt, une boisson fermentée ou une sauce qui se garde.
### Auditeur de qualité
Inspecter l’usine du sol au plafond et noter ce qui met les clients en danger.
### Formateurs agricoles
Apprendre à des élèves ou à des producteurs à transformer sans contaminer.
### Évoluer dans sa carrière
Responsable qualité d’une usine agroalimentaire, ou chercheur en microbiologie appliquée.
### Poursuivre ses études
Master en Microbiologie, en Biotechnologie Alimentaire, ou en Sécurité Sanitaire des Aliments.' where slug='microbiologie-et-biotechnologie-alimentaire';
update public.filieres set accroche='Étudier la vie dans l’eau, du plancton au poisson.', description='Une lagune en bonne santé se reconnaît aux bêtes qui l’habitent. À la FAST, tu apprends à les identifier, à analyser leur eau et à en tirer des applications pour la pêche et l’élevage de poissons.', programme_resume='Biologie aquatique et écologie des milieux humides, puis pisciculture et surveillance de la qualité de l’eau.', competences_visees='- Prélever et analyser une eau
- Identifier des espèces aquatiques
- Conseiller un pisciculteur', conseil='Bottes, bateau, laboratoire : il faut aimer les trois.', debouches='Pour qui ? Tu as toujours voulu savoir ce qui vit sous la surface.
Le secteur qui recrute le plus : les structures liées à la pêche et à l’aquaculture, en développement au Bénin.
### Techniciens de laboratoire de biologie
Observer au microscope ce qui vit dans une goutte de lagune.
### Spécialiste de la qualité de l’eau et surveillance des écosystèmes
Suivre l’état du lac Nokoué ou d’une rivière et donner l’alerte quand il se dégrade.
### Chef Production en pisciculture, pêche et Aquaculture
Diriger la production d’une ferme de poissons et l’équipe qui y travaille.
### Technicien en Aménagement des zones humides
Protéger un marais ou une mangrove tout en laissant vivre les pêcheurs.
### Technicien Inspection des produits halieutiques
Contrôler la fraîcheur du poisson avant qu’il parte au marché ou à l’étranger.
### Évoluer dans sa carrière
Responsable d’une structure aquacole, expert en gestion des ressources halieutiques, ou chercheur en hydrobiologie.
### Poursuivre ses études
Master en Hydrobiologie, en Aquaculture, ou en Gestion des Ressources Halieutiques.' where slug='hydrobiologie-appliquee';
update public.filieres set accroche='Apprendre le mandarin et travailler avec la Chine.', description='Chaque caractère est un petit dessin à mémoriser. C’est long, puis un jour tu lis une enseigne et tout change. L’Institut Confucius t’emmène jusqu’au chinois des affaires et à l’interprétariat.', programme_resume='Grammaire, caractères et prononciation d’abord, puis chinois des affaires et traduction orale.', competences_visees='- Tenir une conversation en mandarin
- Écrire des caractères
- Servir d’interprète dans une réunion', conseil='Dix caractères par jour, sans exception : voilà la méthode de ceux qui y arrivent.', debouches='Pour qui ? Tu as une bonne mémoire, et l’inconnu t’attire.
Le secteur qui recrute le plus : les entreprises chinoises présentes au Bénin et dans la sous-région, en forte expansion.
### Entreprise chinoise au Bénin ou dans la sous-région
Faire le pont entre un chef de chantier chinois et une équipe béninoise.
### Interprète ou guide touristique
Accompagner une délégation ou des touristes chinois. Peu de gens savent le faire.
### Bourses d’études pour universités chinoises
Partir étudier en Chine avec une bourse : parler mandarin rend ton dossier plus fort.
### Coopération sino-béninoise
Travailler sur les échanges entre nos deux pays, côté commerce ou côté diplomatie.
### Évoluer dans sa carrière
Responsable des relations avec des partenaires chinois pour une grande entreprise, ou traducteur spécialisé reconnu.
### Poursuivre ses études
Poursuite d’études en Chine via des bourses, ou Master en Langues Étrangères Appliquées avec spécialisation chinoise.' where slug='langue-chinoise';
update public.filieres set accroche='Apprendre le chinois pour l’enseigner à son tour.', description='Comment expliquer les tons à quelqu’un qui n’en a jamais entendu parler ? Bonne nouvelle : le fon et le yoruba en ont aussi. Tu apprends le mandarin, puis l’art de le transmettre à des débutants.', programme_resume='Une base solide en mandarin, suivie de la pédagogie du chinois langue étrangère.', competences_visees='- Enseigner les tons avec des jeux
- Construire une leçon pour débutants
- Faire découvrir la culture chinoise', conseil='Si tu te vois plutôt en entreprise qu’en salle de classe, la licence de Langue chinoise est faite pour toi.', debouches='Pour qui ? La langue te plaît, et la classe encore plus.
Le secteur qui recrute le plus : les établissements proposant l’apprentissage du chinois, en développement au Bénin avec l’Institut Confucius lui-même.
### Enseignement du chinois
Enseigner le mandarin, au lycée ou à l’Institut Confucius.
### Entreprise chinoise au Bénin ou dans la sous-région
Servir de relais entre une direction chinoise et ses équipes ou ses clients d’ici.
### Interprète ou guide touristique
Accompagner des visiteurs chinois et leur raconter le Bénin dans leur langue.
### Bourses d’études pour universités chinoises
Continuer tes études en Chine. Les candidats qui parlent déjà la langue partent avec un avantage.
### Évoluer dans sa carrière
Responsable pédagogique d’un centre de langue chinoise, ou formateur reconnu.
### Poursuivre ses études
Master en Didactique des Langues, avec spécialisation en chinois, souvent en lien avec des bourses d’études en Chine.' where slug='didactique-du-chinois';
update public.filieres set accroche='La langue du Coran, des poètes et de vingt pays.', description='De Rabat à Mascate, l’arabe relie des millions de personnes. À l’ILACI, tu travailles sa grammaire précise, sa littérature et la traduction, pour enseigner, interpréter ou accompagner des voyageurs.', programme_resume='Grammaire et linguistique arabes, puis traduction spécialisée et enseignement de la langue.', competences_visees='- Lire un texte sans voyelles
- Traduire de l’arabe au français
- Enseigner les bases', conseil='Si tu as fréquenté une école coranique, tu pars avec une avance. Sinon, renseigne-toi sur une remise à niveau.', debouches='Pour qui ? L’écriture de droite à gauche ne te freine pas, elle t’attire.
Le secteur qui recrute le plus : l’enseignement, dans les établissements confessionnels et publics proposant l’arabe.
### Enseignement
Enseigner l’arabe, notamment dans les écoles franco-arabes.
### Traducteur, interprétation, journalisme et communication
Traduire ou écrire pour un média ou une structure en lien avec les pays arabes.
### Recherche et analyse
Étudier la littérature ou les manuscrits arabes d’Afrique, à l’université.
### Culture, tourisme et agence de voyage
Préparer et accompagner des voyages vers les pays arabes, pèlerinage compris.
### Écriture et rédaction en publicité
Rédiger des annonces et des slogans, en français comme en arabe.
### Évoluer dans sa carrière
Responsable pédagogique en langue arabe, traducteur spécialisé, ou chargé de coopération avec des pays arabophones.
### Poursuivre ses études
Master en Langue et Civilisation Arabes, ou poursuite d’études dans des universités du monde arabe.' where slug='langue-arabe';
update public.filieres set accroche='Étudier la civilisation musulmane avec un regard d’historien.', description='Médecine, astronomie, architecture : le monde musulman a beaucoup donné. L’ILACI l’étudie de façon universitaire, sans être une école religieuse. Tu apprends à lire les textes et à les replacer dans leur époque.', programme_resume='Histoire et civilisation, bases de l’arabe classique, puis analyse des textes et didactique.', competences_visees='- Situer un texte dans son époque
- Expliquer une tradition avec nuance
- Favoriser le dialogue', conseil='La Langue arabe, dans le même institut, met la langue au centre. Ici, c’est la civilisation.', debouches='Pour qui ? Tu cherches à comprendre une foi et une histoire, pas à gagner un débat.
Le secteur qui recrute le plus : l’enseignement, dans les établissements confessionnels et les structures éducatives proposant cette discipline.
### Enseignement
Faire connaître l’histoire et la culture du monde musulman à des élèves, surtout dans les écoles confessionnelles.
### Traducteur, interprétation, journalisme et communication
Écrire, traduire ou présenter des sujets sur le monde musulman pour un journal, une radio ou une association.
### Recherche et analyse
Étudier des textes anciens ou la place de l’islam en Afrique, à l’université.
### Culture, tourisme et agence de voyage
Organiser des voyages culturels ou religieux, et en raconter le sens aux participants.
### Écriture et rédaction en publicité
Trouver les mots d’une affiche ou d’une annonce qui respecte la culture de ceux qui la lisent.
### Évoluer dans sa carrière
Responsable pédagogique, chercheur en études islamiques, ou médiateur culturel reconnu.
### Poursuivre ses études
Master en Études Islamiques, en Civilisation Arabo-Musulmane, ou poursuite dans des universités spécialisées du monde arabe.' where slug='culture-islamique';
update public.filieres set accroche='Cultiver le maïs, le sorgho et le coton du Nord.', description='Dans le Nord, la saison des pluies est courte : rater son semis, c’est perdre l’année. À l’Université de Parakou, tu apprends l’agronomie adaptée à ces terres de céréales et de coton.', programme_resume='Agronomie et itinéraires des cultures céréalières et cotonnières, puis qualité des récoltes et gestion après la moisson.', competences_visees='- Choisir la bonne date de semis
- Protéger une récolte stockée
- Appuyer une coopérative de coton', conseil='La même filière existe à Calavi. Choisis selon les cultures et la région où tu te vois travailler.', debouches='Pour qui ? Tu viens d’une région agricole, ou tu veux y faire ta vie.
Le secteur qui recrute le plus : les structures d’appui agricole régionales (CARDER Nord, sociétés cotonnières) et les coopératives de producteurs.
### Entrepreneuriat agricole
Te lancer dans le coton, le maïs ou le sorgho, les grandes cultures du Nord.
### Contrôleur de qualité des cultures
Trier et noter le coton du Nord : sa propreté et la longueur de ses fibres font son prix.
### Technicien en gestion et conservation
Construire et surveiller des magasins où le grain attend de meilleurs prix.
### Conseil agricole et vulgarisation
Parcourir les champs du Nord pour conseiller les producteurs, saison après saison.
### Évoluer dans sa carrière
Responsable technique d’une coopérative, chef de zone pour une société cotonnière, ou exploitant agricole reconnu.
### Poursuivre ses études
Master en Agronomie ou en Production Végétale, à l’UP ou dans d’autres universités agronomiques du pays.' where slug='sciences-et-techniques-de-production-vegetale-2';
update public.filieres set accroche='Bœufs, moutons et poissons : l’élevage au Nord.', description='Les troupeaux marchent des centaines de kilomètres pour trouver de l’herbe. Accompagner cette transhumance, nourrir, soigner, éviter les disputes avec les cultivateurs : la FA de Parakou t’y prépare, pisciculture en plus.', programme_resume='Élevage des bovins, des ovins et des volailles, santé animale, puis gestion pastorale et production de poissons.', competences_visees='- Gérer un pâturage
- Suivre la santé d’un troupeau
- Démarrer un petit élevage de poissons', conseil='Le peul, le bariba ou le dendi t’ouvriront bien des portes avec les éleveurs.', debouches='Pour qui ? Tu respectes le savoir des éleveurs et tu veux y ajouter le tien.
Le secteur qui recrute le plus : les structures d’appui à l’élevage et les coopératives d’éleveurs du Nord-Bénin.
### Technicien en gestion et conduite d’élevage/gestion agricole
Accompagner les éleveurs du Nord, où les grands troupeaux font partie de la vie.
### Vétérinaire agricole
Suivre la santé des troupeaux sur place, en lien avec un vétérinaire diplômé. Pour exercer seul, il faut le doctorat vétérinaire.
### Enseignant des lycées agricoles
Former les jeunes du Nord à un élevage moderne, sans oublier le savoir des anciens.
### Halieutique et pisciculture
Développer l’élevage de poissons dans le Nord, où il reste encore rare.
### Évoluer dans sa carrière
Responsable technique d’une grande exploitation d’élevage, ou expert en gestion pastorale pour des projets régionaux.
### Poursuivre ses études
Master en Production Animale, avec passerelle possible vers les études vétérinaires complètes.' where slug='sciences-et-techniques-de-production-animale-et-halieutique';
update public.filieres set accroche='Partager la terre, l’eau et les forêts sans les épuiser.', description='Le cultivateur veut son champ, l’éleveur son passage, la forêt sa tranquillité. Quand la terre se fait rare, il faut un arbitre qui connaît la nature et les gens. Voilà ce que forme cette filière à Parakou.', programme_resume='Écologie appliquée et aménagement rural, puis conflits d’usage des terres et remise en état des sols dégradés.', competences_visees='- Cartographier l’usage des terres
- Restaurer un sol abîmé
- Animer une concertation', conseil='Entre l’écologie et la négociation, demande-toi laquelle te vient le moins facilement : c’est elle qu’il faudra travailler.', debouches='Pour qui ? Tu cherches le compromis là où les autres voient un conflit.
Le secteur qui recrute le plus : les structures publiques et ONG de gestion environnementale actives dans le Nord-Bénin.
### Gestion et restauration de l’environnement
Rendre vie à une terre fatiguée avec des haies, du compost et des rotations de cultures.
### Aménagement des espaces ruraux
Tracer les couloirs où passent les troupeaux, pour éviter les bagarres entre éleveurs et cultivateurs.
### ONG environnementales régionales
Travailler dans le Nord avec une association qui protège l’eau, le bois et les sols.
### Structures publiques de gestion territoriale
Aider l’État à décider, commune par commune, comment utiliser les terres rurales.
### Évoluer dans sa carrière
Responsable de programme de gestion des ressources naturelles, ou expert en résolution de conflits agropastoraux.
### Poursuivre ses études
Master en Gestion des Ressources Naturelles, en Écologie Appliquée, ou en Développement Rural.' where slug='amenagement-et-gestion-des-ressources-naturelles';
update public.filieres set accroche='Comprendre comment les familles paysannes vivent et décident.', description='Dans une exploitation familiale, on ne compte pas seulement en francs : il y a les saisons, les alliances, les obligations. À Parakou, tu étudies cette économie-là pour conseiller sans imposer.', programme_resume='Sociologie rurale et économie agricole, puis enquête socio-économique et vulgarisation.', competences_visees='- Mener une enquête auprès de ménages
- Analyser le budget d’une exploitation
- Accompagner un groupement', conseil='Les déplacements au village sont fréquents. Une moto et de la patience aident beaucoup.', debouches='Pour qui ? Une conversation sous l’arbre à palabres t’apprend plus qu’un long rapport.
Le secteur qui recrute le plus : les projets de développement rural et les structures de vulgarisation agricole régionales.
### Entreprise et ferme agricole
Aider une ferme familiale à mieux s’organiser, sans casser ce qui unit la famille.
### Structures de recherches et vulgarisation
Faire voyager le savoir entre le chercheur et le paysan, dans les deux sens.
### Enseignant des lycées agricoles
Parler à des lycéens agricoles de la vie et de l’économie des villages.
### ONG de développement rural
Conduire un projet au village en commençant par écouter les anciens, les femmes et les jeunes.
### Évoluer dans sa carrière
Responsable régional de développement rural, ou consultant en économie agricole du Nord-Bénin.
### Poursuivre ses études
Master en Économie Agricole, en Sociologie Rurale, ou en Développement Rural.' where slug='sociologie-et-economie-rurales';
update public.filieres set accroche='Mieux nourrir le Nord avec ce qu’il produit.', description='Arachide, lait, sorgho : les ingrédients sont là, et pourtant des enfants sont mal nourris. À la FA de Parakou, tu apprends à transformer ces produits et à en faire des repas complets.', programme_resume='Biochimie des aliments et transformation, puis nutrition humaine et contrôle des produits finis.', competences_visees='- Créer une bouillie enrichie
- Conserver un produit laitier
- Donner des conseils aux mères', conseil='Goûte, compare et demande les recettes des femmes transformatrices. Elles en savent long.', debouches='Pour qui ? Tu veux que les enfants de ta région grandissent bien.
Le secteur qui recrute le plus : les initiatives de transformation agroalimentaire locale et les programmes de lutte contre la malnutrition.
### Technique de diététique
Conseiller les familles dans les centres de santé du Nord, avec le mil, le niébé et le soja.
### Industries agroalimentaires locales
Transformer céréales, arachide et lait du Nord en produits que l’on vend en ville.
### Nutrition dans les hôpitaux, centres de santé et industries agroalimentaires
Composer les repas des malades à l’hôpital, ou améliorer la recette d’un aliment en usine.
### Évoluer dans sa carrière
Responsable qualité d’une unité de transformation locale, ou coordinateur de programme de nutrition régional.
### Poursuivre ses études
Master en Nutrition ou en Technologie Alimentaire, à l’UP ou dans d’autres universités du pays.' where slug='nutrition-et-sciences-agro-alimentaires';
update public.filieres set accroche='Devenir médecin, à Parakou, là où l’on en manque.', description='Dans certaines communes du Nord, le premier médecin est à des heures de route. La faculté de Parakou est née pour changer cela. Les études sont les mêmes qu’ailleurs : longues, denses, passionnantes.', programme_resume='Anatomie, physiologie et bases cliniques, puis plusieurs années d’hôpital et de spécialisation.', competences_visees='- Examiner un patient
- Raisonner à partir de peu de moyens
- Travailler avec une équipe réduite', conseil='La première année est la plus dure à passer. Installe tes habitudes de travail avant même le premier cours.', debouches='Pour qui ? Exercer loin de Cotonou te motive au lieu de te faire peur.
Le secteur qui recrute le plus, avec un besoin particulièrement criant : la médecine générale dans les hôpitaux et centres de santé du Nord-Bénin.
### Médecin généraliste en zone Nord
Soigner dans un hôpital du Borgou, de la Donga ou de l’Atacora, où les médecins sont trop peu.
### Spécialisations médicales
Choisir une spécialité après le cycle général, en passant un concours.
### Médecine rurale
S’installer dans un village et y faire un peu de tout, de l’accouchement à la fracture.
### Santé publique régionale
Coordonner la lutte contre le paludisme ou la méningite à l’échelle d’un département.
### Évoluer dans sa carrière
Chef de service hospitalier ou médecin de référence régional.
### Poursuivre ses études
Poursuite obligatoire au-delà de la licence : cycle clinique complet, puis internat pour se spécialiser.' where slug='medecine-humaine';
update public.filieres set accroche='Repérer l’épidémie quand elle ne compte encore que trois malades.', description='Trois fièvres dans le même village, est-ce un hasard ? Le surveillant épidémiologique enquête avant que ça se propage. À l’ENATSE, tu apprends ce travail de détective, aux portes du Niger et du Burkina Faso.', programme_resume='Santé publique et statistiques, puis enquête épidémiologique sur le terrain.', competences_visees='- Remonter à l’origine d’une contamination
- Tenir un registre de cas
- Donner l’alerte au bon moment', conseil='Il y a autant de chiffres que de terrain. Garde un bon niveau en maths.', debouches='Pour qui ? Tu relies des indices que personne n’avait rapprochés.
Le secteur qui recrute le plus : les structures de surveillance sanitaire régionale, renforcées face aux risques épidémiques transfrontaliers.
### Biostatisticien dans les services de Santé
Transformer les registres des hôpitaux en courbes, pour voir où agir.
### Agent de Surveillance épidémiologique
Remarquer que trois personnes ont la même fièvre, et prévenir avant que tout le village soit touché.
### Attaché de Recherche des instituts de Recherche en Santé
Collecter des données pour des études sur le paludisme, la méningite ou d’autres infections.
### Agent des collectivités locales
Aider une commune à repérer vite une maladie et à savoir qui appeler.
### Évoluer dans sa carrière
Responsable de la surveillance épidémiologique d’un département, ou expert pour des organisations internationales de santé.
### Poursuivre ses études
Master en Épidémiologie ou en Santé Publique, à l’ENATSE, à l’IRSP (UAC), ou à l’international.' where slug='sante-publique-et-surveillance-epidemiologique';
update public.filieres set accroche='Soigner au plus près, dans les hôpitaux du Nord.', description='Dans un petit centre de santé, l’infirmier fait beaucoup : accueillir, soigner, décider s’il faut transférer. L’IFSIO de Parakou te prépare à cette autonomie, stage après stage.', programme_resume='Soins de base et maladies courantes, puis urgences, pédiatrie et santé communautaire en milieu rural.', competences_visees='- Assurer les soins d’un centre de santé
- Décider d’un transfert
- Conseiller une famille', conseil='Le concours est sélectif. Révise la biologie et entraîne-toi à écrire clairement.', debouches='Pour qui ? On peut compter sur toi, même quand tu es seul de garde.
Le secteur qui recrute le plus, sans concurrence : les hôpitaux et centres de santé du Nord-Bénin, avec une demande qui dépasse largement l’offre de diplômés.
### Soins infirmiers en hôpitaux et centres de santé du Nord
Prendre soin des malades dans un hôpital ou un centre de santé du Nord.
### Santé communautaire en zone rurale
Aller à moto de hameau en hameau pour vacciner et suivre les malades.
### Soins spécialisés
Se former ensuite aux urgences, aux enfants ou à la réanimation.
### Évoluer dans sa carrière
Avec l’ancienneté, tu peux évoluer vers infirmier major, ou formateur en école d’infirmiers.
### Poursuivre ses études
Master en Sciences Infirmières, ou spécialisation en santé publique.' where slug='soins-infirmiers';
update public.filieres set accroche='Donner la vie en sécurité, même loin de l’hôpital.', description='Au Nord, une femme peut accoucher à des kilomètres de la première maternité. Une sage-femme bien formée change tout. À l’IFSIO, tu apprends les gestes, et aussi à décider vite.', programme_resume='Suivi de grossesse et accouchement, puis complications, soins au nouveau-né et planification familiale, avec de longs stages.', competences_visees='- Suivre une future mère
- Réagir à une hémorragie
- Parler de contraception avec tact', conseil='Demande à une sage-femme de campagne son meilleur souvenir et son pire. Les deux font partie du choix.', debouches='Pour qui ? Tu gardes les mains sûres et la tête froide.
Le secteur qui recrute le plus, sans équivalent : les soins obstétricaux en maternité, un besoin critique dans les départements septentrionaux.
### Sage-femme en maternité du Nord-Bénin
Accueillir les naissances dans une maternité du Nord.
### Santé maternelle en zone rurale
Repérer à temps une grossesse à risque, loin de tout hôpital, et organiser le départ.
### Planification familiale
Aider les couples à choisir quand avoir un enfant, dans le respect de chacun.
### Évoluer dans sa carrière
Sage-femme major, ou coordinatrice de programme de santé maternelle régionale.
### Poursuivre ses études
Master en Sciences Obstétricales ou en Santé de la Reproduction.' where slug='soins-obstetricaux';
update public.filieres set accroche='Travailler en banque à Parakou et dans tout le Nord.', description='Les agences s’ouvrent dans des villes où il n’y en avait pas. Elles cherchent des gens qui connaissent la région et savent parler d’argent simplement. L’IUT te donne la technique.', programme_resume='Techniques bancaires et relation client, puis étude de dossiers de crédit et microfinance.', competences_visees='- Ouvrir et suivre un compte
- Analyser un dossier de prêt
- Fidéliser un client', conseil='Sais-tu garder un secret ? Dans une petite ville, tout le monde connaît tout le monde.', debouches='Pour qui ? Tu inspires confiance dès les premières minutes.
Le secteur qui recrute le plus : les agences bancaires en expansion dans les départements du Nord.
### Organismes financiers ou de gestion
Travailler dans une banque, une société de crédit ou une grande entreprise de commerce.
### Chargé de clientèle en banque
Conseiller les clients d’une agence de Parakou, du petit épargnant au gros commerçant.
### Institutions de microfinance
Prêter de petites sommes à des producteurs et à des commerçants du Nord, et suivre les remboursements.
### Évoluer dans sa carrière
Chef d’agence bancaire régionale, ou responsable clientèle entreprise.
### Poursuivre ses études
Master en Banque et Finance, à l’UP ou dans d’autres universités du pays.' where slug='gestion-des-banques';
update public.filieres set accroche='Vendre, négocier et développer un commerce sans frontières.', description='À Malanville, on commerce avec le Niger comme avec le voisin d’en face. L’IUT de Parakou t’apprend la vente et le marketing, avec ces échanges de frontière pour décor.', programme_resume='Marketing, vente et gestion commerciale, puis techniques adaptées au commerce transfrontalier.', competences_visees='- Conclure une vente
- Gérer une équipe de vendeurs
- Suivre un stock et un chiffre d’affaires', conseil='Un petit commerce, même d’une semaine, est un excellent exercice avant la rentrée.', debouches='Pour qui ? Au marché, tu observes qui vend le mieux et comment.
Le secteur qui recrute le plus : les entreprises commerciales locales et les acteurs du commerce transfrontalier.
### Entreprises commerciales aux services logistiques internationale
Organiser l’achat et la livraison de marchandises entre Parakou et les pays voisins qui n’ont pas de port.
### Chef commercial ou attaché commercial
Diriger des vendeurs, garder les bons clients et en trouver de nouveaux.
### Sociétés de transit et de manutention
Faire passer des marchandises du port jusqu’au Niger ou au Burkina, papiers en règle.
### Évoluer dans sa carrière
Responsable commercial régional, ou directeur d’une structure de distribution.
### Poursuivre ses études
Master en Marketing ou en Gestion Commerciale.' where slug='gestion-commerciale';
update public.filieres set accroche='Diriger une petite entreprise sans naviguer à vue.', description='Beaucoup de petites entreprises ferment alors que l’idée était bonne : c’est la gestion qui manquait. À l’IUT de Parakou, tu apprends à compter, organiser et décider.', programme_resume='Comptabilité, management et économie d’entreprise, puis gestion appliquée aux PME de la région.', competences_visees='- Tenir la gestion d’une PME
- Fixer un prix de vente
- Organiser le travail d’une équipe', conseil='Formation large, donc c’est le stage qui te donnera une couleur. Choisis-le avec soin.', debouches='Pour qui ? Tu aimes toucher à tout et tu supportes les responsabilités.
Le secteur qui recrute le plus : les cabinets de conseil et les administrations locales.
### Cabinets de conseil et administrations
Aider une petite structure à s’organiser, à compter et à recruter.
### Petites et moyennes entreprises
S’occuper des papiers et de l’argent d’une entreprise locale qui grandit.
### ONG
Gérer le budget et l’équipe d’une ONG du Nord, au franc près.
### Évoluer dans sa carrière
Responsable administratif et financier, ou consultant en gestion de PME.
### Poursuivre ses études
Master en Management des Organisations ou en Gestion d’Entreprise.' where slug='gestion-des-entreprises';
update public.filieres set accroche='Organiser les routes vers le Niger, le Burkina et le Mali.', description='Parakou est un carrefour : les camions y passent jour et nuit vers le Sahel. L’IUT t’apprend à remplir ces camions, à tracer leur trajet et à gérer les papiers à chaque frontière.', programme_resume='Logistique et gestion des transports, puis optimisation des flux régionaux et fret international.', competences_visees='- Planifier une tournée
- Préparer un passage de frontière
- Réduire les trajets à vide', conseil='Passe une heure dans une gare routière et note tout ce qui pourrait aller plus vite.', debouches='Pour qui ? Tu connais les routes, et un imprévu ne te bloque jamais longtemps.
Le secteur qui recrute le plus : les entreprises de transport et de logistique liées au commerce transfrontalier.
### Banque, Société d’assurance et administrations
Gérer les véhicules, les achats ou les dossiers de transport d’une grande administration.
### Service en charge de la logistique auprès des entreprises et compagnies aériennes
Préparer les tournées de camions entre le Nord et le reste du pays.
### Agent de fret dans les aéroports
Peser, enregistrer et faire charger les marchandises qui partent par avion.
### Structures des études et de l’exploitation du réseau national
Étudier par où passent les véhicules pour décider quelle route construire ou réparer.
### Évoluer dans sa carrière
Responsable logistique régional, ou consultant en transport transfrontalier.
### Poursuivre ses études
Master en Logistique et Transport, ou en Supply Chain Management.' where slug='gestion-des-transports-et-logistiques';
update public.filieres set accroche='Coder des outils pour les entreprises, sans quitter le Nord.', description='Suivre des ventes, des salaires, des clients : chaque entreprise a besoin d’un bon outil. À l’IUT de Parakou, tu apprends à le programmer et à le faire durer, avec un pied dans l’informatique et l’autre dans la gestion.', programme_resume='Programmation, bases de données et réseaux, puis applications de gestion et administration de systèmes.', competences_visees='- Créer une base de clients
- Développer un outil de facturation
- Administrer un petit réseau', conseil='Garde un œil sur la comptabilité. Un informaticien qui la comprend est vite indispensable.', debouches='Pour qui ? Tu veux faire de l’informatique tout en comprenant à quoi elle sert.
Le secteur qui recrute le plus : les entreprises et administrations locales ayant besoin de compétences informatiques de gestion.
### Génie informatique en entreprise
Créer et entretenir le logiciel qui gère les ventes ou la paie d’une entreprise.
### Banque, entreprise de prestation de service, éditeur de logiciels
Choisir parmi des employeurs très différents : une banque, une société de services ou un créateur de logiciels.
### Analyste programmeur, ingénieur logiciel
Programmer une solution sur mesure quand rien de tout fait ne convient.
### Administrateur de réseau
Veiller à ce que le réseau d’une entreprise du Nord reste rapide et protégé.
### Évoluer dans sa carrière
Responsable informatique d’une entreprise régionale, ou développeur senior.
### Poursuivre ses études
Master en Informatique de Gestion ou en Systèmes d’Information.' where slug='informatique-de-gestion';
update public.filieres set accroche='Le métier RH, avec des bases solides en droit et en comptabilité.', description='Une paie en retard, et toute l’équipe perd confiance. À l’IUT de Parakou, tu commences par le droit et les comptes, puis tu passes à l’humain : recruter, rémunérer, accompagner.', programme_resume='Droit du travail, comptabilité et économie la première année, avant le recrutement, la rémunération et le droit social à travers des études de cas.', competences_visees='- Calculer un salaire
- Rédiger un contrat de travail
- Accueillir un nouveau collègue', conseil='Ici, la première année est assez générale. Le cœur du métier arrive ensuite, alors patiente un peu.', debouches='Pour qui ? Tu es juste avec tout le monde, même avec ceux que tu n’aimes pas.
Le secteur qui recrute le plus : les entreprises, assurances nationales et organismes présents dans la région.
### Gestion du personnel en entreprise et organisme
Tenir à jour le dossier de chaque salarié, dans une entreprise ou un organisme public.
### Assurances nationales
S’occuper du personnel d’une compagnie d’assurance et de ses agences dans les régions.
### ONG
Recruter et suivre les équipes d’ONG, souvent dispersées dans plusieurs communes.
### Évoluer dans sa carrière
Responsable RH, ou consultant en recrutement pour la région.
### Poursuivre ses études
Master en Gestion des Ressources Humaines, en Droit Social, ou en Management des Organisations.' where slug='gestion-des-ressources-humaines-2';
update public.filieres set accroche='Des chiffres fiables pour guider les décisions du pays.', description='Combien de ménages ont l’électricité ? On n’interroge pas tout le monde, on choisit bien un échantillon. À l’ENSPD, tu apprends cet art de savoir beaucoup en demandant à peu de gens.', programme_resume='Algèbre, probabilités et statistique descriptive, puis échantillonnage, enquêtes et logiciels sur de vraies données.', competences_visees='- Choisir un bon échantillon
- Traiter une enquête sur logiciel
- Présenter une marge d’erreur', conseil='Concours exigeant en maths et en culture générale. Trouve des sujets d’années passées et chronomètre-toi.', debouches='Pour qui ? Les probabilités sont ton chapitre préféré.
Le secteur qui recrute le plus : les ministères sectoriels et les administrations nationales et cabinets d’études.
### Planificateur dans les ministères sectoriels
Donner à un ministère des chiffres solides avant qu’il fixe ses priorités.
### Administrations nationales et cabinets
Travailler dans le service statistique d’une administration ou d’un cabinet.
### Centres ou laboratoires de recherche et cabinets d’études
Mener des études chiffrées sur la santé, l’école ou les récoltes du Nord.
### Évoluer dans sa carrière
Statisticien régional référent, ou responsable d’études pour une institution publique.
### Poursuivre ses études
Master en Statistique Appliquée, en Planification, ou en Économétrie, notamment dans des écoles régionales spécialisées.' where slug='statistiques-appliquees';
update public.filieres set accroche='Vérifier qu’un projet tient ses promesses.', description='On a construit dix écoles. Mais les enfants y vont-ils ? Le suivi-évaluation pose la question qui fâche et y répond avec des preuves. L’ENSPD t’apprend à choisir les bons indicateurs et à les suivre.', programme_resume='Économie du développement et méthodes quantitatives, puis planification stratégique et techniques d’enquête.', competences_visees='- Choisir un indicateur utile
- Mener des entretiens
- Écrire une évaluation honnête et constructive', conseil='Beaucoup d’offres d’emploi d’ONG portent ce nom. Lis-en quelques-unes : elles décrivent très bien le métier.', debouches='Pour qui ? Tu demandes toujours : « d’accord, mais est-ce que ça marche ? »
Le secteur qui recrute le plus : les centres de recherche, cabinets d’études et projets de développement financés par des bailleurs internationaux.
### Centres de laboratoires/recherche et cabinets d’études
Écrire les rapports qui disent si l’argent d’un partenaire a été bien utilisé.
### Projets de développement et ONG
Aller sur place compter, demander et vérifier ce qu’un projet a changé.
### Services de consultation
Aider une structure à regarder son propre travail avec des yeux neufs.
### Structures de finance et de microfinance
Mesurer si les petits crédits accordés ont vraiment changé la vie des familles.
### Direction Nationale de la Statistique
Participer au suivi des grands plans du pays, au niveau national.
### Évoluer dans sa carrière
Expert en évaluation de programmes, ou responsable régional de suivi-évaluation pour une organisation internationale.
### Poursuivre ses études
Master en Suivi-Évaluation de Projets, en Économie du Développement, ou en Planification.' where slug='planification-et-suivi-evaluation';
update public.filieres set accroche='Aider l’État à choisir la bonne mesure économique.', description='Baisser une taxe ou aider directement les producteurs ? Chaque option a un coût et des gagnants. À la FASEG de Parakou, tu apprends à comparer avant de recommander.', programme_resume='Micro et macroéconomie, puis économie du développement et analyse des politiques à partir de cas de la région.', competences_visees='- Comparer deux politiques
- Estimer un impact
- Rédiger une recommandation', conseil='Lis un journal économique une fois par semaine. Les mots difficiles deviennent vite familiers.', debouches='Pour qui ? Tu refais le budget de l’État dans ta tête en écoutant les infos.
Le secteur qui recrute le plus : les cabinets conseils en politiques économiques et les structures de développement local.
### Cabinets Conseils en Politiques Economiques
Dire à un gouvernement ou à une banque ce qu’une décision économique risque de provoquer.
### Cabinets Conseils en Projets de Développement
Vérifier, avant de dépenser, qu’un projet de route ou de marché vaut son prix.
### Structures Chargées de Questions Liées aux Affaires Economiques
Suivre l’économie du pays depuis un ministère ou une ONG.
### Auto emploi
Monter ton propre cabinet et vendre tes études économiques à des communes ou à des entreprises.
### Évoluer dans sa carrière
Économiste senior, ou consultant reconnu en politiques économiques régionales.
### Poursuivre ses études
Master en Économie du Développement, ou en Politiques Économiques.' where slug='analyse-et-politique-economiques-ape';
update public.filieres set accroche='Suivre l’argent du champ jusqu’au marché.', description='Le producteur vend bon marché, le consommateur paie cher. Où passe la différence ? À la FASEG de Parakou, tu remontes la filière du coton, des céréales ou du bétail pour le comprendre.', programme_resume='Bases d’économie générale, puis économie agricole et étude de filières du Nord-Bénin.', competences_visees='- Décomposer le prix d’un produit
- Étudier un marché agricole
- Conseiller une organisation de producteurs', conseil='Parle avec un vendeur, un transporteur et un cultivateur du même produit : trois versions, une seule filière.', debouches='Pour qui ? Tu te demandes pourquoi celui qui cultive gagne souvent le moins.
Le secteur qui recrute le plus : les cabinets conseils en politiques économiques et projets de développement agricole.
### Cabinets Conseils en Politiques Economiques
Étudier une mesure agricole avant son lancement, et dire qui y gagne et qui y perd.
### Cabinets Conseils en Projets de Développement
Étudier une mesure agricole avant son lancement, et dire qui y gagne et qui y perd.
### Structures Chargées de Questions Liées aux Affaires Economiques
Suivre les prix et les récoltes de la région pour un service public ou une ONG.
### Auto emploi
Vendre tes conseils aux fermes et aux coopératives du Nord.
### Évoluer dans sa carrière
Expert en économie des filières agricoles, ou responsable de programme agricole pour une organisation internationale.
### Poursuivre ses études
Master en Économie Agricole, ou en Économie du Développement Rural.' where slug='economie-agricole-ea';
update public.filieres set accroche='Gérer l’argent d’une commune.', description='Une mairie a des taxes à collecter, des agents à payer et des écoles à réparer. Ses choix se lisent dans son budget. À Parakou, tu apprends à le construire et à le contrôler.', programme_resume='Économie publique et comptabilité, puis finances locales et fiscalité communale, à partir de vrais budgets.', competences_visees='- Préparer un budget communal
- Améliorer la collecte d’une taxe
- Expliquer une dépense aux habitants', conseil='Le budget d’une commune est un document public. Demande à voir celui de la tienne.', debouches='Pour qui ? La vie de ta commune t’intéresse, et ses comptes aussi.
Le secteur qui recrute le plus : les structures décentralisées (ministères, administrations, collectivités territoriales).
### Gestion Financière et Economie des Structures Décentralisées
Préparer le budget d’une commune et expliquer aux élus ce qu’il permet, ou pas.
### Structures Chargées de la Fiscalité des Collectivités Décentralisées
Aider la commune à collecter ses taxes, sans oublier personne et sans se tromper de montant.
### Évoluer dans sa carrière
Directeur financier d’une intercommunalité, ou expert en finances locales.
### Poursuivre ses études
Master en Finances Publiques Locales, ou en Gestion des Collectivités Territoriales.' where slug='economie-et-finance-des-collectivites-locales-efcl';
update public.filieres set accroche='Comprendre l’argent et les échanges entre pays.', description='Le naira baisse, et les boutiques de Parakou le sentent dès le lendemain. Cette filière étudie ces liens : monnaies, marchés, commerce avec les voisins.', programme_resume='Micro et macroéconomie, comptabilité, puis économie internationale et cas de commerce transfrontalier.', competences_visees='- Analyser un taux de change
- Étudier un accord commercial
- Financer une opération d’export', conseil='L’actualité de la CEDEAO et de l’UEMOA sera ton pain quotidien. Autant commencer à la suivre.', debouches='Pour qui ? Tu suis le cours des monnaies comme d’autres suivent le foot.
Le secteur qui recrute le plus : les structures de conseil économique et financier, dans un contexte de forte activité commerciale régionale.
### Auto emploi
Conseiller à ton compte ceux qui font des affaires avec un autre pays.
### Cabinets Conseils Création et Gestion d’Activités
Aider un commerçant à ouvrir une activité des deux côtés de la frontière.
### Structures Commerciales et Financières
Travailler pour une maison de commerce tournée vers le Niger, le Nigeria ou le Burkina.
### Évoluer dans sa carrière
Économiste spécialisé en commerce international, ou consultant en finance régionale.
### Poursuivre ses études
Master en Économie Internationale, en Finance, ou en Commerce International.' where slug='economie-et-finance-internationales-efi';
update public.filieres set accroche='Passer de l’idée à l’entreprise.', description='Avoir une idée, c’est facile. Trouver ses premiers clients, beaucoup moins. À la FASEG de Parakou, tu construis un plan d’affaires complet et tu apprends à accompagner ceux qui se lancent.', programme_resume='Gestion, économie et marketing, puis montage de projet avec un plan d’affaires à bâtir de A à Z.', competences_visees='- Tester une idée à petit prix
- Chiffrer un projet
- Conseiller un porteur de projet', conseil='Échouer sur un petit projet pendant tes études coûte peu et apprend beaucoup. Ose.', debouches='Pour qui ? Tu as déjà vendu quelque chose, et tu as aimé ça.
Le secteur qui recrute le plus : l’auto-entrepreneuriat et les structures d’accompagnement à la création d’entreprise.
### Auto emploi
Créer ton entreprise à Parakou ou ailleurs, dans le domaine que tu veux.
### Cabinets Conseils en Etudes de Faisabilité
Vérifier qu’une idée peut gagner de l’argent avant que quelqu’un y mette ses économies.
### PME et PMI
Seconder le patron d’une petite entreprise : clients, stocks, factures.
### Évoluer dans sa carrière
Avec le succès de ton entreprise, tu peux évoluer vers dirigeant d’une entreprise en croissance, ou consultant reconnu en accompagnement entrepreneurial.
### Poursuivre ses études
Master en Entrepreneuriat, ou en Management des Organisations.' where slug='entreprenariat-et-gestion-des-entreprises-ege';
update public.filieres set accroche='Mener une équipe et faire connaître ce qu’elle fait.', description='Un bon produit mal présenté reste sur l’étagère ; une bonne équipe mal dirigée s’essouffle. Cette licence de Parakou réunit les deux savoir-faire : attirer les clients et organiser le travail.', programme_resume='Marketing, management, comptabilité et économie, puis marketing stratégique avec des plans construits pour des entreprises locales.', competences_visees='- Écrire un plan marketing
- Répartir le travail
- Mesurer si une action a payé', conseil='Tu voulais uniquement la publicité et le digital ? Regarde le Marketing de l’ENEAM. Ici, le management compte pour moitié.', debouches='Pour qui ? Tu prends naturellement la tête d’un groupe, sans écraser les autres.
Le secteur qui recrute le plus : les entreprises, structures publiques et projets de développement de la région.
### Auto emploi
Créer ton commerce ou ton agence, en faisant toi-même la vente, la publicité et les comptes au début.
### Cabinets Conseils en Management et en Marketing
Conseiller une entreprise de la région sur ses ventes et son organisation.
### Structures Chargées des Questions Liées aux Affaires
Travailler sur le commerce et l’économie locale dans une administration.
### Projets de Développement et entreprises de tous genres
Faire connaître un projet de santé, d’école ou d’agriculture, et gérer son équipe.
### Évoluer dans sa carrière
Responsable marketing d’une entreprise régionale, ou consultant en management.
### Poursuivre ses études
Master en Marketing, ou en Management des Organisations.' where slug='marketing-et-management-des-organisations-mmo';
update public.filieres set accroche='Un métier du chiffre, recherché partout au Nord.', description='Boutique, ONG, hôpital : tous ont des factures et doivent rendre des comptes. À la FASEG de Parakou, tu apprends à les tenir proprement, puis à les analyser pour aider à décider.', programme_resume='Comptabilité générale et économie d’entreprise, puis comptabilité analytique et fiscalité.', competences_visees='- Enregistrer les opérations d’une entreprise
- Calculer un coût de revient
- Préparer une déclaration fiscale', conseil='Refais les exercices jusqu’à ce que ça devienne automatique. La comptabilité s’apprend avec la main.', debouches='Pour qui ? Tu gardes tes tickets de caisse, on ne sait jamais.
Le secteur qui recrute le plus : les entreprises et structures publiques régionales, ayant systématiquement besoin de compétences comptables.
### Auto emploi
Ouvrir ton cabinet et tenir les comptes des petites entreprises de Parakou.
### Cabinets Conseils Financiers
Aider un patron à payer le bon impôt et à ne pas dépenser plus qu’il ne gagne.
### Structures Chargées des Questions Liées aux Finances
Travailler sur les finances d’un ministère ou d’une administration locale.
### Entreprises de tous genres
Tenir les comptes d’un hôtel, d’une école ou d’une usine : tout le monde en a besoin.
### Évoluer dans sa carrière
Directeur financier, ou expert-comptable après une certification complémentaire.
### Poursuivre ses études
Master en Comptabilité, Contrôle, Audit, ou préparation aux diplômes d’expertise comptable.' where slug='finance-et-comptabilite-fc';
update public.filieres set accroche='Le droit des personnes, des contrats et des affaires.', description='Un mariage, un prêt entre amis, un bail : ta vie est pleine de droit privé. À Parakou, tu apprends les règles qui organisent les rapports entre les gens et entre les entreprises.', programme_resume='Personnes, biens et obligations, puis contrats, responsabilité et droit commercial, avec un cas pratique à résoudre presque chaque semaine.', competences_visees='- Rédiger un contrat
- Dire qui est responsable d’un dommage
- Conseiller un petit commerçant', conseil='Apprends les définitions mot pour mot. En droit, un synonyme peut tout changer.', debouches='Pour qui ? Tu lis un contrat avant de signer, et tu poses des questions.
Le secteur qui recrute le plus : l’administration publique et les professions juridiques.
### Attaché des services administratifs
Traiter des dossiers dans un ministère ou une mairie, après un concours de la fonction publique.
### Juristes des affaires
Rédiger les contrats d’une entreprise et lui éviter un procès.
### Greffier, collaborateurs de profession judiciaire
Prendre note de tout ce qui se dit au tribunal, ou assister un avocat dans ses dossiers.
### Magistrature
Devenir juge. La route passe par le master puis par un concours difficile.
### Consultant, policier, militaire
Relire des contrats pour des entreprises, ou choisir l’uniforme en passant un concours de la sécurité publique.
### Évoluer dans sa carrière
Avocat, magistrat, ou haut fonctionnaire.
### Poursuivre ses études
Master en Droit Privé ou en Droit des Affaires.' where slug='droit-prive';
update public.filieres set accroche='Les règles de l’État, des mairies et des services publics.', description='Une mairie peut-elle fermer ta boutique ? Oui, mais pas n’importe comment. Le droit public encadre le pouvoir et protège le citoyen. À Parakou, tu en apprends les limites et les recours.', programme_resume='Institutions et introduction au droit, puis droit constitutionnel et administratif, avec commentaires de décisions de justice.', competences_visees='- Commenter une décision
- Contester un acte administratif
- Conseiller une collectivité', conseil='Lis la Constitution du Bénin en entier. Elle est courte, et tu la citeras souvent.', debouches='Pour qui ? Tu veux que les règles valent aussi pour ceux qui commandent.
Le secteur qui recrute le plus : l’administration publique et les collectivités territoriales.
### Attaché des services administratifs
Appliquer les règles de l’État dans une mairie ou une préfecture.
### Juristes des affaires publiques
Vérifier qu’un décret, un arrêté ou un marché respecte la loi avant sa signature.
### Magistrature
Rendre la justice. Il faut d’abord un master, puis réussir un concours très disputé.
### Collectivités territoriales
Aider une commune à prendre des décisions conformes à la loi : terrains, marchés publics, arrêtés du maire.
### Évoluer dans sa carrière
Haut fonctionnaire, ou expert en droit des collectivités locales.
### Poursuivre ses études
Master en Droit Public, ou en Droit des Collectivités Territoriales.' where slug='droit-public';
update public.filieres set accroche='Lire l’Afrique de l’Ouest et ses alliances.', description='Une frontière se ferme, et tout le commerce s’arrête. Pourquoi ce choix ? À Parakou, tu étudies les États, la CEDEAO et les tensions du Sahel, avec un regard d’analyste.', programme_resume='Grands courants politiques et droit constitutionnel, puis relations internationales et géopolitique de la région.', competences_visees='- Analyser une crise
- Préparer une note diplomatique
- Jouer le médiateur', conseil='La diplomatie recrute peu, et sur concours. Garde aussi en vue les ONG, les médias et le conseil.', debouches='Pour qui ? Tu situes les capitales sur une carte et tu devines leurs intérêts.
Le secteur qui recrute le plus : la diplomatie et les organisations régionales.
### Attaché de services administratifs
Préparer courriers, notes et réunions dans un ministère ou une préfecture.
### Diplomate
Représenter le Bénin à l’étranger. Le concours est difficile et les places comptées.
### Consultant en politique publique
Conseiller une région du Nord sur ses choix publics, à titre d’expert extérieur.
### Médiateur, conseiller politique
Faire se parler des gens en désaccord, ou conseiller un élu avant une décision.
### Évoluer dans sa carrière
Ambassadeur, ou expert en relations internationales régionales.
### Poursuivre ses études
Master en Sciences Politiques ou en Relations Internationales.' where slug='sciences-politiques-et-relations-internationales';
update public.filieres set accroche='L’allemand au Nord, même en partant de peu.', description='Tu n’as découvert l’allemand qu’au lycée ? C’est le cas de beaucoup ici. À la FLASH de Parakou, on reprend les bases pas à pas avant d’ouvrir les nouvelles et les poèmes.', programme_resume='Remise à niveau en grammaire et en prononciation la première année, puis linguistique, premiers textes littéraires et traduction guidée.', competences_visees='- Prononcer correctement
- Lire une nouvelle en allemand
- Traduire un texte simple', conseil='Trouve un partenaire de conversation dans ta promotion. À deux, on ose plus.', debouches='Pour qui ? Tu préfères progresser lentement et sûrement que faire semblant.
Le secteur qui recrute le plus : la coopération internationale et l’enseignement.
### Enseignement
Apprendre l’allemand à des élèves de Parakou ou des villes voisines.
### Traducteur, interprète
Faire le lien entre un partenaire allemand et une équipe locale : documents, réunions, visites.
### Agent dans le tourisme
Guider des voyageurs allemands vers la Pendjari ou l’Atacora.
### Évoluer dans sa carrière
Professeur certifié, ou traducteur spécialisé.
### Poursuivre ses études
Master en Langues Étrangères Appliquées, ou séjour d’études en Allemagne via des bourses DAAD.' where slug='allemand-3';
update public.filieres set accroche='Un anglais solide, utile du Nigeria à la salle de classe.', description='À Parakou, l’anglais n’est pas qu’une matière : c’est la langue de nombreux clients et voisins. La FLASH t’apprend à le parler net, à l’écrire bien et à lire ses grands auteurs.', programme_resume='Grammaire, phonétique et expression intensives, puis linguistique, littérature britannique et américaine, thème et version.', competences_visees='- Parler sans traduire dans ta tête
- Écrire un courrier professionnel
- Interpréter un échange commercial', conseil='Le pidgin du marché et l’anglais de l’examen sont deux choses. Apprends à passer de l’un à l’autre.', debouches='Pour qui ? Tu profites de chaque occasion pour parler anglais, même avec des fautes.
Le secteur qui recrute le plus : l’enseignement, en tête des débouchés compte tenu du nombre d’élèves apprenant l’anglais.
### Enseignement
Prendre une classe d’anglais dans le Borgou, l’Alibori ou ailleurs dans le Nord.
### Traducteur, interprète
Aider commerçants et institutions du Nord à échanger avec les pays voisins où l’on parle anglais.
### Agent dans le tourisme
Accompagner des touristes anglophones dans les parcs et les villages du Nord.
### Évoluer dans sa carrière
Responsable pédagogique, ou traducteur spécialisé en commerce international.
### Poursuivre ses études
Master en Langues Étrangères Appliquées, ou en Traduction.' where slug='anglais-3';
update public.filieres set accroche='L’espagnol à Parakou, de la prononciation aux romans.', description='On commence par les sons, parce qu’une langue mal prononcée se comprend mal. Ensuite viennent les écrivains d’Espagne et d’Amérique latine. La FLASH te mène surtout vers l’enseignement et la traduction.', programme_resume='Grammaire systématique, phonétique et écriture, puis linguistique hispanique, littérature et traduction dans les deux sens.', competences_visees='- Prononcer sans accent marqué
- Rédiger un texte structuré
- Présenter un auteur hispanophone', conseil='Une série en espagnol sous-titrée en espagnol, voilà un entraînement qui ne ressemble pas à un devoir.', debouches='Pour qui ? Tu as eu un bon prof d’espagnol, et tu aimerais lui ressembler.
Le secteur qui recrute le plus : l’enseignement, dans les collèges et lycées proposant l’espagnol.
### Enseignement
Enseigner la langue dans les collèges et lycées du Nord et d’ailleurs.
### Traducteur, interprète
Traduire un contrat, un site ou un discours quand un partenaire vient d’Espagne ou d’Amérique latine.
### Agent dans le tourisme
Recevoir les visiteurs de langue espagnole de passage dans le Nord.
### Évoluer dans sa carrière
Responsable pédagogique en langue espagnole.
### Poursuivre ses études
Master en Langues Étrangères Appliquées, ou séjour d’études en Espagne ou Amérique latine.' where slug='espagnol-3';
update public.filieres set accroche='Comprendre le Nord : climat, pâturages et villages.', description='Le désert avance-t-il vraiment ? Où faire passer les troupeaux ? À Parakou, la géographie part des questions d’ici : climat, terres, espace rural, et apprend à y répondre avec des cartes et des chiffres.', programme_resume='Climat, eaux, relief et cartographie, puis géographie humaine et économique avec analyse de statistiques.', competences_visees='- Interpréter une carte topographique
- Étudier un risque climatique
- Décrire un territoire rural', conseil='Garde une photo du même paysage à chaque saison. Tu verras le terrain changer sous tes yeux.', debouches='Pour qui ? Les paysages de l’Atacora ou du Borgou te donnent envie de comprendre.
Le secteur qui recrute le plus : l’enseignement, suivi par l’aménagement territorial régional.
### Enseignement
Enseigner en gardant un pied sur le terrain : le Nord offre de beaux exemples de géographie.
### Urbaniste, climatologue, géomorphologue, hydrologue
Quatre spécialités à choisir en master : la ville, le climat, les reliefs ou les cours d’eau.
### Évoluer dans sa carrière
Chercheur en géographie régionale, ou expert en aménagement territorial du Nord-Bénin.
### Poursuivre ses études
Master en Géographie, en Aménagement du Territoire, ou en Climatologie.' where slug='geographie-et-amenagement-du-territoire-3';
update public.filieres set accroche='Étudier la diversité des peuples du Nord.', description='Bariba, Dendi, Peul, Yom, Ditammari : plusieurs cultures partagent les mêmes marchés. Comment vivent-elles ensemble ? La FLASH de Parakou t’apprend à enquêter là-dessus avec méthode et délicatesse.', programme_resume='Grands concepts et histoire des deux disciplines, puis entretien et observation à travers des enquêtes locales.', competences_visees='- Préparer une enquête
- Croiser plusieurs points de vue
- Prévenir un malentendu entre communautés', conseil='Relis tes notes le soir même. Le lendemain, la moitié des détails s’est envolée.', debouches='Pour qui ? Tu parles à des gens très différents sans changer de personnalité.
Le secteur qui recrute le plus : le développement communautaire et les ONG actives dans le Nord-Bénin.
### Centres sociaux, ministères
Écouter et orienter les habitants dans un centre social ou un service public du Nord.
### Recherche
Étudier la vie des peuples du Nord : langues, mariages, terres, chefferies.
### ONG et projets de développement
Comprendre pourquoi deux communautés se disputent une terre ou un point d’eau, et aider à l’apaisement.
### Évoluer dans sa carrière
Chargé de projet dans une ONG internationale, ou consultant en médiation communautaire.
### Poursuivre ses études
Master en Sociologie, en Anthropologie, ou en Développement Communautaire.' where slug='sociologie-anthropologie';
update public.filieres set accroche='Aimer les textes et apprendre à en parler.', description='Une dissertation, c’est une conversation avec un livre. À la FLASH de Parakou, tu apprends d’abord à bien la mener, puis tu découvres les littératures francophones et africaines, ligne après ligne.', programme_resume='Dissertation, commentaire et grammaire avancée la première année. Ensuite, linguistique, stylistique et corpus africain.', competences_visees='- Rédiger une dissertation solide
- Repérer les effets d’un style
- Préparer un texte à la publication', conseil='L’enseignement du français est le débouché principal. Si tu vises l’édition, prends un stage tôt.', debouches='Pour qui ? Tu termines un roman et tu cherches aussitôt à qui en parler.
Le secteur qui recrute le plus : l’enseignement du français, socle du système scolaire béninois.
### Enseignement
Enseigner le français dans un collège ou un lycée du Nord.
### Rédaction et édition
Corriger un manuscrit, écrire pour un journal ou préparer un livre avant l’impression.
### Évoluer dans sa carrière
Responsable pédagogique, ou formateur en didactique du français.
### Poursuivre ses études
Master en Lettres Modernes, ou en Sciences du Langage.' where slug='lettres-modernes-2';
update public.filieres set accroche='Monter, réparer et enseigner l’électronique.', description='Une radio muette, une carte brûlée : tu apprends à trouver le composant fautif, fer à souder en main. L’ENSET t’apprend ensuite à montrer ces gestes à des élèves. Tu ressors avec deux métiers possibles.', programme_resume='Électronique analogique et numérique, mesures et maths, puis microcontrôleurs, automatismes et pédagogie, avec un stage en lycée et un autre en atelier.', competences_visees='- Souder et câbler un circuit
- Utiliser un oscilloscope
- Diriger des travaux pratiques', conseil='Équipe-toi d’un multimètre bon marché. Avec un vieux chargeur, tu as déjà de quoi apprendre.', debouches='Pour qui ? Tu as déjà ouvert un appareil « juste pour voir », et parfois tu l’as réparé.
Le secteur qui recrute le plus : l’enseignement technique, débouché principal et le plus direct à la sortie de cette licence.
### Enseignement technique
Enseigner l’électronique dans un lycée technique : la théorie le matin, le fer à souder l’après-midi.
### Maintenance et réparation électronique
Réparer cartes et appareils dans une usine, un hôpital ou une entreprise de télécoms.
### Instrumentation et mesures
Régler les appareils qui mesurent le courant, la pression ou le débit, à la SBEE ou dans une société d’eau par exemple.
### Réseaux et télécoms
Entretenir les antennes et les équipements qui font passer nos appels.
### Formation professionnelle
Former des adultes ou des apprentis à la réparation, dans un centre professionnel.
### Évoluer dans sa carrière
Après quelques années d’expérience, les débouchés s’élargissent vers professeur titulaire (via le CAPET), chef d’atelier/responsable technique dans une entreprise de maintenance, ou entrepreneur en électronique (atelier de réparation, revente d’équipements).
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), spécialisation en électronique industrielle, ou CAPET pour intégrer le corps professoral titulaire.' where slug='electronique';
update public.filieres set accroche='Enseigner la comptabilité au lycée technique.', description='Débit, crédit : au début, tout le monde s’emmêle. Un bon professeur trouve l’image qui débloque. À l’ENSET, tu maîtrises les comptes, puis l’art de les expliquer aux futurs bacheliers de gestion.', programme_resume='Comptabilité générale et analytique, avec beaucoup de saisie, puis fiscalité, contrôle de gestion et pédagogie.', competences_visees='- Corriger une écriture comptable
- Inventer un cas d’entreprise pour la classe
- Tenir les comptes d’une petite structure', conseil='Tu veux travailler en entreprise plutôt qu’au lycée ? L’ENEAM et la FASEG y mènent plus directement.', debouches='Pour qui ? Tu as déjà aidé un camarade à comprendre un exercice de compta.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique de la comptabilité.
### Professeur adjoint des Lycées et Collèges
Enseigner les comptes à des lycéens qui préparent un métier de bureau.
### Comptabilité en entreprise
Tenir les comptes d’une entreprise, si finalement les chiffres t’attirent plus que la craie.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou formateur pédagogique en comptabilité.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou spécialisation en comptabilité et gestion.' where slug='comptabilite';
update public.filieres set accroche='Enseigner l’économie au lycée technique.', description='Inflation, chômage, croissance : ces mots passent à la radio sans que personne ne les explique. Ce sera ton travail. L’ENSET te donne la matière et la manière, avec l’économie du Bénin comme exemple.', programme_resume='Microéconomie, macroéconomie et économie du Bénin, puis didactique adaptée aux séries de gestion.', competences_visees='- Illustrer une notion par l’actualité
- Préparer un sujet d’examen
- Faire débattre une classe', conseil='Découpe des articles de presse sur les prix ou l’emploi. Ils deviendront de bons supports de cours.', debouches='Pour qui ? Tu sais rendre une notion abstraite aussi claire qu’un panier de courses.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique de l’économie.
### Professeur adjoint des Lycées et Collèges
Faire comprendre l’économie à des lycéens avec des exemples de la vie de tous les jours.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou formateur pédagogique.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou en Économie Appliquée.' where slug='economie';
update public.filieres set accroche='Moteurs, câbles et tableaux : enseigner le courant fort.', description='L’électronique s’occupe des petits signaux ; l’électrotechnique, de la puissance qui fait tourner une usine. À l’ENSET, tu câbles, tu mesures, et tu apprends à former de futurs électriciens en toute sécurité.', programme_resume='Circuits, moteurs, réseaux de distribution et câblage en atelier, puis installations industrielles et pédagogie.', competences_visees='- Câbler un moteur
- Réaliser une installation électrique
- Apprendre la sécurité à des élèves', conseil='Un geste se montre plus qu’il ne se raconte. Entraîne-toi à expliquer pendant que tu fais.', debouches='Pour qui ? Tu respectes le courant, mais il ne te fait pas peur.
Le secteur qui recrute le plus : l’enseignement technique, avec des débouchés annexes en installation électrique.
### Professeur adjoint des Lycées et Collèges
Transmettre moteurs, tableaux et sécurité électrique à de futurs techniciens.
### Technicien en installation électrique
Câbler une maison ou un atelier, puis tout vérifier avant de mettre le courant.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou responsable technique en entreprise.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou spécialisation en électrotechnique industrielle.' where slug='electrotechnique';
update public.filieres set accroche='Former les maçons, techniciens et chefs de chantier de demain.', description='Des bâtiments s’effondrent parfois faute de bonnes pratiques. En formant bien les élèves du BTP, tu agis à la source. L’ENSET t’apprend à construire, puis à enseigner comment.', programme_resume='Matériaux, structures simples, lecture de plans et dessin, puis gestion de chantier et pédagogie technique.', competences_visees='- Expliquer un plan à des débutants
- Doser un béton et dire pourquoi
- Encadrer un chantier-école', conseil='Le Génie civil sans enseignement existe à l’EPAC, à l’INSTI et à l’ENSGEP.', debouches='Pour qui ? Tu aimes le chantier, et montrer le bon geste te plaît autant que le faire.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique du génie civil.
### Professeur adjoint des Lycées et Collèges
Former au lycée technique les maçons et les conducteurs de travaux de demain.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou vers le secteur du BTP en tant que technicien.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou spécialisation en génie civil.' where slug='genie-civil-2';
update public.filieres set accroche='Enseigner les métiers du bureau.', description='Accueillir, rédiger, classer, taper vite et bien : ces savoir-faire s’apprennent, et il faut des professeurs pour les transmettre. À l’ENSET, tu les maîtrises d’abord, clavier sous les doigts.', programme_resume='Correspondance, classement, accueil, texte et tableur, puis gestion documentaire, communication et pédagogie.', competences_visees='- Mettre en page un document impeccable
- Enseigner un logiciel pas à pas
- Simuler un accueil au téléphone', conseil='Les logiciels changent vite. Un bon professeur de secrétariat reste lui-même élève.', debouches='Pour qui ? Tu es soigneux, et tu expliques sans t’énerver.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique du secrétariat.
### Professeur adjoint des Lycées et Collèges
Enseigner le classement, le courrier et l’ordinateur à de futurs secrétaires.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou vers des fonctions de secrétariat de direction en entreprise.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou en Gestion Administrative.' where slug='secretariat';
update public.filieres set accroche='Enseigner la mécanique, du moteur à l’électronique de bord.', description='Les voitures d’aujourd’hui se diagnostiquent autant avec un écran qu’avec une clé. Beaucoup de garages n’ont pas encore suivi. L’ENSET forme ceux qui vont former les nouveaux mécaniciens.', programme_resume='Moteurs, transmission et circuits électriques du véhicule en atelier, puis pannes complexes, électronique embarquée et pédagogie.', competences_visees='- Diagnostiquer un moteur
- Lire un code défaut
- Organiser un atelier d’élèves', conseil='Le savoir du garagiste d’à côté est précieux. Passe du temps avec lui avant d’entrer en formation.', debouches='Pour qui ? Au bruit, tu devines déjà ce qui ne va pas.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique de la mécanique automobile.
### Professeur adjoint des Lycées et Collèges
Former des lycéens à trouver la panne d’un moteur, puis à la réparer.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou vers le secteur privé de la maintenance automobile.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou spécialisation en mécanique automobile avancée.' where slug='mecanique-automobile';
update public.filieres set accroche='Tourner, fraiser, ajuster, puis l’enseigner.', description='Une pièce cassée, introuvable en magasin : tu la fabriques. L’usinage demande de la précision, au dixième de millimètre. À l’ENSET, tu l’apprends à la machine, puis tu apprends à guider les mains des élèves.', programme_resume='Tournage, fraisage, dessin et mesure, puis conception sur ordinateur, techniques de production et pédagogie.', competences_visees='- Usiner une pièce d’après un plan
- Mesurer au dixième
- Faire respecter la sécurité à la machine', conseil='Le dessin technique est la clé de tout. Si tu vois facilement les objets en trois dimensions, tu iras vite.', debouches='Pour qui ? Le travail bien fini, sans bavure, te donne une vraie satisfaction.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique de la fabrication mécanique.
### Professeur adjoint des Lycées et Collèges
Apprendre à des élèves à tourner, percer et limer une pièce au dixième de millimètre.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou vers l’industrie mécanique en tant que technicien.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou spécialisation en génie mécanique et productique.' where slug='fabrication-mecanique';
update public.filieres set accroche='Enseigner l’art de bien vivre au quotidien.', description='Faire un repas équilibré avec peu, tenir un budget, éviter une maladie : ces leçons servent toute la vie. À l’ENSET, tu les apprends en cuisine pédagogique, puis tu les transmets.', programme_resume='Nutrition familiale, hygiène et budget domestique, puis éducation à la santé, organisation du foyer et pédagogie.', competences_visees='- Composer un menu économique
- Animer un cours de cuisine
- Expliquer un budget familial', conseil='Certains croient que c’est « juste de la cuisine ». Le programme, avec sa part de santé et de gestion, leur donne tort.', debouches='Pour qui ? Chez toi, c’est toi qui sais faire durer le marché de la semaine.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique en économie familiale et sociale.
### Professeur adjoint des Lycées et Collèges
Apprendre à des lycéens à tenir un foyer : budget, repas, santé, enfants.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou formateur en économie domestique et éducation à la santé.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou en Nutrition et Économie Familiale.' where slug='economie-familiale-et-sociale';
update public.filieres set accroche='Cuisine, service et accueil : le métier et la manière de l’enseigner.', description='Un service réussi, c’est une chorégraphie : cuisine, salle, accueil. À l’ENSET, tu répètes en restaurant pédagogique. Ensuite, tu peux enseigner ou rejoindre un hôtel.', programme_resume='Techniques culinaires, service en salle et hygiène, puis gestion hôtelière, cuisine avancée et pédagogie.', competences_visees='- Dresser une assiette
- Mener un service complet
- Gérer les stocks d’une cuisine', conseil='On travaille quand les autres se détendent : soirs, week-ends, fêtes. Mieux vaut le savoir.', debouches='Pour qui ? Recevoir des invités te met de bonne humeur.
Le secteur qui recrute le plus : l’enseignement technique, mais aussi directement l’hôtellerie-restauration, en croissance avec le développement du tourisme béninois.
### Professeur adjoint des Lycées et Collèges
Former les futurs cuisiniers, serveurs et réceptionnistes du pays.
### Secteur hôtelier et restauration
Travailler en cuisine, en salle ou à la réception d’un hôtel, si le service t’attire plus que l’enseignement.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou chef de cuisine/responsable d’établissement hôtelier.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou spécialisation en gestion hôtelière.' where slug='hotellerie-restauration';
update public.filieres set accroche='Maîtriser le froid et former ceux qui le répareront.', description='Sans froid, pas de vaccins, pas de poisson frais à Parakou. À l’ENSET, tu apprends comment un gaz fait baisser la température, comment trouver une fuite, et comment l’expliquer à des élèves.', programme_resume='Thermodynamique, fluides et circuits frigorifiques en atelier, puis grandes installations, pannes et pédagogie.', competences_visees='- Détecter une fuite
- Recharger un circuit dans les règles
- Construire un banc de démonstration', conseil='Même si tu n’enseignes pas toute ta vie, la compétence se vend bien sur le terrain.', debouches='Pour qui ? Tu as envie de comprendre pourquoi le réfrigérateur chauffe derrière et refroidit dedans.
Le secteur qui recrute le plus : l’enseignement technique, mais aussi directement l’installation et la maintenance de systèmes de climatisation, en plein essor.
### Professeur adjoint des Lycées et Collèges
Expliquer comment on fabrique du froid, puis le faire faire aux élèves en atelier.
### Technicien en installation et maintenance de froid et climatisation
Poser et réparer climatiseurs et chambres froides, chez les particuliers comme dans les magasins.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou entrepreneur dans l’installation frigorifique.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou spécialisation en génie frigorifique.' where slug='froid-et-climatisation';
update public.filieres set accroche='Enseigner le solaire à la génération qui l’installera.', description='Partout, on pose des panneaux ; pas toujours comme il faut. Un bon professeur évite des centaines de mauvaises installations. L’ENSET t’apprend à dimensionner, monter, puis transmettre.', programme_resume='Électrotechnique, solaire photovoltaïque et thermique en pratique, puis biomasse, éolien, électrification et pédagogie.', competences_visees='- Calculer combien de panneaux il faut
- Monter une installation d’atelier
- Former des installateurs', conseil='Pour être technicien plutôt que professeur, regarde l’option énergies renouvelables de l’INSTI.', debouches='Pour qui ? Tu veux multiplier ton impact : apprendre à vingt élèves plutôt qu’installer seul.
Le secteur qui recrute le plus : l’enseignement technique, avec un fort potentiel dans l’installation de systèmes d’énergies renouvelables.
### Professeur adjoint des Lycées et Collèges
Montrer à des lycéens comment capter le soleil et stocker son énergie.
### Technicien en installation d’équipements solaires
Poser des panneaux solaires sur un toit, brancher les batteries et expliquer leur usage à la famille.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou entrepreneur dans l’installation de systèmes solaires.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou en Énergies Renouvelables.' where slug='energies-renouvelables';
update public.filieres set accroche='Devenir professeur d’élevage.', description='On n’apprend pas à soigner une chèvre dans un livre seulement. À l’ENSET, tu travailles en ferme-école, puis tu apprends à y conduire une classe entière.', programme_resume='Alimentation, reproduction et santé animale en ferme-école, puis bovins, ovins, volailles et pédagogie.', competences_visees='- Donner les premiers soins à un animal
- Mener un élevage de volailles
- Faire cours au milieu des enclos', conseil='L’élevage existe aussi à la FSA, à l’EPAC et à l’EGESE. La différence ici : tu apprends à enseigner.', debouches='Pour qui ? Tu as grandi avec des bêtes, ou tu l’aurais voulu.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement technique en production animale.
### Professeur adjoint des Lycées et Collèges
Enseigner l’élevage au lycée agricole, entre la salle de classe et l’étable.
### Évoluer dans sa carrière
Professeur titulaire via le CAPET, ou technicien d’élevage.
### Poursuivre ses études
Master en Sciences de l’Éducation (option technique), ou en Zootechnie.' where slug='production-animale';
update public.filieres set accroche='Sur le chantier, du premier plan au dernier contrôle.', description='Le maçon attend le ferrailleur, le camion est en retard, il va pleuvoir. Sur un chantier, organiser est un métier. L’INSTI te forme à cette réalité, plans et métré en main.', programme_resume='Matériaux, structures, lecture de plans d’exécution et métré, puis conduite de vrais chantiers : planning, équipes, qualité.', competences_visees='- Faire le métré d’un bâtiment
- Coordonner plusieurs corps de métier
- Contrôler la qualité d’un ouvrage', conseil='Le vertige, la chaleur et la poussière sont du voyage. Visite un chantier avant de signer.', debouches='Pour qui ? Tu préfères les chaussures de sécurité à la chaise de bureau.
Le secteur qui recrute le plus : les entreprises de BTP et bureaux d’études, en forte activité avec les grands projets d’infrastructures publiques.
### Techniciens de Travaux du Génie Civil
Diriger la construction d’un pont, d’une route ou d’un immeuble pour une entreprise.
### Contrôleurs de chantiers
Signaler le mauvais dosage ou le mur de travers avant qu’il ne soit trop tard.
### Assistant des Experts Géomètres, agences immobilières et notaires
Mesurer un terrain, vérifier une limite, préparer un dossier de vente avec un géomètre ou un notaire.
### Évoluer dans sa carrière
Conducteur de travaux, chef de projet BTP, ou fondateur de ta propre entreprise de construction.
### Poursuivre ses études
Cycle ingénieur en Génie Civil, ou Master en Structures et Construction.' where slug='genie-civil-3';
update public.filieres set accroche='Relier les gens : réseaux, télécoms et logiciels.', description='Quand tu passes un appel, ta voix saute d’antenne en serveur. À l’INSTI, tu apprends l’électricité, les réseaux et la programmation qui rendent ce trajet possible.', programme_resume='Électricité industrielle, réseaux et programmation, puis administration de systèmes, applications et télécommunications sur du matériel réel.', competences_visees='- Installer une liaison réseau
- Administrer un serveur
- Développer une petite application', conseil='La première partie est très électrique. Si tu veux seulement coder, l’IFRI te conviendra mieux.', debouches='Pour qui ? Tu te demandes par où passe un message avant d’arriver.
Le secteur qui recrute le plus : les entreprises de services informatiques et les opérateurs télécoms.
### Service informatique d’entreprise
Prendre soin des ordinateurs, des serveurs et du réseau d’une entreprise.
### Sociétés de développement d’applications web et mobiles
Rejoindre une équipe qui crée des sites et des applis, si le code te plaît plus que les câbles.
### Fournisseurs d’accès internet, télésurveillance
Relier maisons et bureaux à internet, ou installer des caméras que l’on surveille à distance.
### Systèmes embarqués
Programmer la petite carte électronique cachée dans une machine d’usine.
### Évoluer dans sa carrière
Responsable réseau et télécoms, ou chef de projet informatique industriel.
### Poursuivre ses études
Cycle ingénieur en Télécommunications, ou Master en Réseaux et Systèmes Informatiques.' where slug='genie-electrique-et-informatique-informatique-et-telecommunications';
update public.filieres set accroche='Alimenter, commander et automatiser les machines.', description='Un bouton pressé, et toute une chaîne démarre. Entre les deux, des câbles, une armoire électrique et un automate. L’INSTI t’apprend à concevoir et à dépanner cet ensemble.', programme_resume='Électrotechnique et électronique de puissance, avec câblage et mesures, puis automates et commande industrielle.', competences_visees='- Câbler une armoire
- Programmer un automate
- Dépanner une installation en sécurité', conseil='Ici, pas de cours de pédagogie : c’est la filière du terrain. L’ENSET forme les professeurs.', debouches='Pour qui ? Un tableau électrique bien câblé te paraît beau.
Le secteur qui recrute le plus aujourd’hui au Bénin : l’électricité industrielle et de bâtiment, suivi de près par l’automatisation industrielle, deux domaines en forte demande avec la modernisation progressive de l’industrie locale. Les domaines de niche (télésurveillance, électronique embarquée) recrutent moins massivement mais offrent des postes plus spécialisés.
### Électricité industrielle et bâtiment
Installer le courant dans un immeuble ou une usine, puis le remettre en marche après une panne.
### Automatisation industrielle
Programmer les machines qui remplissent, trient ou emballent toutes seules.
### Énergie électrique
Produire l’électricité et la transporter jusqu’aux villes, sans coupure si possible.
### Électronique embarquée et objets connectés
Créer de petits circuits qui donnent des ordres à un appareil.
### Sécurité et télésurveillance
Surveiller de loin, sur un écran, une installation électrique ou un bâtiment.
### Contrôle qualité et normes
Vérifier que l’installation ne risque ni de prendre feu ni de blesser quelqu’un.
### Entrepreneuriat
Ouvrir ton entreprise d’installation électrique ou solaire. Beaucoup de diplômés finissent par le faire.
### Évoluer dans sa carrière
Après quelques années, les postes évoluent naturellement vers chef d’équipe ou responsable maintenance, chargé d’études dans un bureau d’ingénierie électrique, ou responsable qualité dans une unité industrielle.
### Poursuivre ses études
Cycle ingénieur en électrotechnique, automatisme ou systèmes embarqués (à l’UNSTIM ou à l’international), ou Master en Génie Électrique pour ceux qui veulent aller plus loin techniquement.' where slug='genie-electrique-et-informatique-electronique-et-electrotechnique';
update public.filieres set accroche='Éviter la panne, ou la réparer avant midi.', description='Une usine arrêtée perd de l’argent chaque minute. Le bon technicien ne court pas après les pannes : il les voit venir. À l’INSTI, tu apprends la mécanique, l’électricité et l’art du diagnostic.', programme_resume='Mécanique et électrotechnique sur des équipements d’atelier, puis diagnostic et maintenance préventive planifiée.', competences_visees='- Démonter et remonter une machine
- Planifier un entretien
- Trouver la vraie cause d’un arrêt', conseil='Un carnet où tu notes chaque panne et sa solution : tous les bons techniciens en ont un.', debouches='Pour qui ? Un problème t’énerve moins qu’il ne te stimule.
Le secteur qui recrute le plus : les industries de transformation (agroalimentaire, textile, cimenteries), qui ont besoin de techniciens de maintenance qualifiés.
### Techniciens des industries de transformation et Unités de production alimentaire
Entretenir les machines d’usine avant la panne, et les réparer quand elle arrive quand même.
### Auditeurs/Conseils en Entreprises ou Sociétés de TP
Inspecter le matériel d’une entreprise de travaux et dire quoi réparer, quoi remplacer, quoi garder.
### Responsable service après-vente
Répondre aux clients dont la machine est en panne et leur envoyer la bonne personne.
### Évoluer dans sa carrière
Responsable maintenance d’une usine, ou consultant en fiabilité industrielle.
### Poursuivre ses études
Cycle ingénieur en Maintenance Industrielle, ou Master en Génie Industriel.' where slug='maintenance-des-systemes-maintenance-industrielle';
update public.filieres set accroche='Une grande école d’ingénieurs, au Maroc.', description='À Casablanca, l’École Centrale forme des ingénieurs capables de passer d’un sujet à l’autre : énergie, numérique, entreprise. Quelques places sont réservées chaque année aux bacheliers du Bénin.', programme_resume='Le cursus est celui de l’école marocaine : un socle scientifique large, des projets, puis une orientation. Demande le détail à l’école.', competences_visees='- Aborder un problème complexe
- Travailler dans une équipe internationale
- Passer d’un domaine à l’autre', conseil='Très peu de places. Prépare toujours un deuxième choix au Bénin.', debouches='Pour qui ? Tu es parmi les meilleurs en sciences, et vivre à l’étranger t’excite.
Les métiers d’ingénieur généraliste dans des secteurs variés.
### Ingénieur généraliste
Travailler dans l’énergie, l’usine ou le conseil, au Maroc, au Bénin ou plus loin.
### Consultant en ingénierie et stratégie
Passer quelques mois dans une entreprise, trouver ce qui bloque, proposer une solution, puis changer de client.
### Évoluer dans sa carrière
Directeur technique, ou dirigeant d’entreprise industrielle.
### Poursuivre ses études
Cursus intégré à l’École Centrale de Casablanca ; nombreuses possibilités de spécialisation et de double-diplôme à l’international.' where slug='toutes-les-filieres-6';
update public.filieres set accroche='Imaginer une pièce, puis la produire en série.', description='Avant la machine, il y a un dessin sur l’écran. À l’INSTI, tu passes de l’un à l’autre : tu conçois, tu usines, tu vérifies, puis tu cherches comment faire plus vite et mieux.', programme_resume='Mécanique, tournage, fraisage et dessin sur ordinateur, puis production moderne et contrôle qualité.', competences_visees='- Modéliser une pièce en 3D
- Régler une machine-outil
- Contrôler une série', conseil='Des logiciels gratuits de dessin 3D existent. Une pièce modélisée par semaine, et tu arrives avec de l’avance.', debouches='Pour qui ? Tu fabriques des trucs avec ce que tu trouves.
Le secteur qui recrute le plus : les industries mécaniques et le secteur de la maintenance industrielle.
### Maintenance industrielle
Entretenir les machines d’une usine et réparer vite, car chaque heure d’arrêt coûte cher.
### Fabrication mécanique, parcs machines
Fabriquer des pièces en métal et garder l’atelier en bon état.
### Méthodes et contrôle de la qualité
Chercher comment fabriquer une pièce plus vite sans perdre en qualité, puis contrôler le résultat.
### Maintenance des engins agricoles
Réparer tracteurs et moissonneuses, souvent directement au bord du champ.
### Évoluer dans sa carrière
Responsable de production, ou ingénieur méthodes en industrie.
### Poursuivre ses études
Cycle ingénieur en Génie Mécanique et Productique.' where slug='genie-mecanique-et-productique';
update public.filieres set accroche='Installer et piloter des centrales solaires.', description='Du petit kit de maison à la grande ferme solaire, il faut des techniciens pour calculer, poser et surveiller. Cette option de l’INSTI forme à la pratique des énergies propres et de leurs systèmes.', programme_resume='Production d’énergie, solaire et systèmes énergétiques. L’INSTI te donnera la liste des cours et des ateliers.', competences_visees='- Dimensionner un système solaire
- Installer des panneaux et des batteries
- Suivre un rendement', conseil='C’est l’approche technicien. À la FAST, l’énergie est abordée plus en théorie.', debouches='Pour qui ? Monter sur un toit pour poser un panneau ne te dérange pas.
### Installation solaire
Tu étudies les besoins d’une maison ou d’un commerce, puis tu poses et raccordes le système.
### Exploitation et maintenance
Tu surveilles une installation, tu nettoies, tu mesures et tu interviens dès que la production baisse.
### Bureau d’études en énergie
Tu calcules et compares les solutions avant le chantier.' where slug='genie-energetique-energies-renouvelables';
update public.filieres set accroche='Le froid et la clim, version technicien de l’INSTI.', description='Un hôtel de cent chambres ne se rafraîchit pas avec un petit appareil. Il faut calculer la chaleur à évacuer, choisir l’équipement et veiller à ce qu’il ne gaspille pas l’électricité. Voilà ton domaine.', programme_resume='Production de froid, climatisation et maîtrise de l’énergie. Les cours détaillés sont à demander à l’INSTI.', competences_visees='- Calculer la puissance d’une climatisation
- Installer un équipement
- Réduire une facture d’électricité', conseil='L’ENSGEP propose aussi cette spécialité. Compare les lieux et le nombre de places.', debouches='Pour qui ? Tu aimes que ça marche, et que ça consomme peu.
### Installateur en froid et climatisation
Tu poses et mets en service des équipements chez des particuliers, dans des bureaux ou des hôtels.
### Technicien de maintenance
Tu entretiens les appareils et tu interviens quand le froid s’arrête.
### Chaîne du froid
Tu veilles sur les chambres froides qui gardent les aliments ou les médicaments à bonne température.' where slug='genie-energetique-froid-et-climatisation';
update public.filieres set accroche='La prépa qui mène aux écoles d’ingénieurs de l’UNSTIM.', description='Deux ans la tête dans les maths et la physique, avec un but précis : réussir le concours. L’INSPEI prépare notamment à l’INSTI, à l’ENSGEP et à l’ENSTP. C’est exigeant, mais tu en sors avec une vraie méthode de travail.', programme_resume='Maths, physique-chimie et sciences de l’ingénieur à rythme soutenu, puis concours blancs et préparation aux épreuves.', competences_visees='- Gérer son temps en épreuve
- Relier les maths à la technique
- Se relever après une mauvaise note', conseil='Tes premières notes vont sans doute baisser. C’est normal en prépa, ne juge pas ta valeur là-dessus.', debouches='Pour qui ? Tu travailles mieux quand l’objectif est haut et la date fixée.
Il n’y a pas de métier direct à la sortie : l’essentiel des étudiants poursuivent immédiatement vers un cycle ingénieur.
### Entrée dans les écoles d’ingénieurs de l’UNSTIM
Entrer à l’INSTI, à l’ENSGEP ou à l’ENSTP pour trois ans, selon ton rang au concours.
### Poursuites à l’international
Tenter les concours communs qui ouvrent des écoles d’autres pays.
### Ce que tu deviens au final
Ingénieur, mais plus tard. La spécialité, bâtiment, énergie ou industrie, se décide à l’entrée de l’école suivante.
### Le vrai enjeu de cette filière
Apprendre à tenir un rythme élevé et à travailler seul. C’est ce que tu garderas, même si tu changes de voie.' where slug='sciences-et-techniques-de-lingenieur';
update public.filieres set accroche='Devenir professeur de maths dans le Nord.', description='Un bon prof de maths peut changer l’avenir d’une classe. À l’ENS de Natitingou, tu renforces ton niveau, puis tu apprends à faire comprendre, pas seulement à faire calculer.', programme_resume='Algèbre, analyse, géométrie, algorithmique, puis didactique : préparer un cours, tenir une classe, évaluer.', competences_visees='- Décomposer une notion difficile
- Repérer où l’élève s’est perdu
- Utiliser l’ordinateur en cours de maths', conseil='Donne quelques cours de soutien cette année. Tu sauras vite si tu aimes ça.', debouches='Pour qui ? Tu trouves toujours une deuxième façon d’expliquer.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement des mathématiques dans le Nord-Bénin.
### Professeur Adjoint de Maths
Enseigner les maths au collège et au lycée. Dans le Nord, les professeurs manquent.
### Évoluer dans sa carrière
Professeur certifié, ou formateur pédagogique en mathématiques.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou spécialisation académique en mathématiques.' where slug='mathematiques-et-informatique-mi';
update public.filieres set accroche='Devenir professeur de PCT, expériences à l’appui.', description='Une bougie, un verre, de l’eau : même sans grand labo, on peut étonner une classe. L’ENS de Natitingou t’apprend la physique et la chimie, et à monter des expériences sûres avec peu de moyens.', programme_resume='Mécanique, électricité, optique et chimie en laboratoire, puis conception de séances pour le secondaire et sécurité.', competences_visees='- Improviser une expérience avec du matériel simple
- Protéger ses élèves des accidents
- Corriger une idée fausse', conseil='Deux matières à maîtriser. Si la chimie est ton point faible, c’est le moment de la travailler.', debouches='Pour qui ? Tu fais des expériences à la maison, au grand désespoir de ta famille.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement de la physique-chimie dans le Nord-Bénin.
### Professeur Adjoint de PCT
Faire des expériences avec les élèves du Nord, même avec peu de matériel.
### Évoluer dans sa carrière
Professeur certifié, ou formateur pédagogique en sciences physiques.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou spécialisation académique en physique ou chimie.' where slug='physique-chimie-et-technologie-pct';
update public.filieres set accroche='Devenir professeur de SVT, entre la classe et la nature.', description='Autour de Natitingou, les montagnes de l’Atacora sont un manuel à ciel ouvert. À l’ENS, tu apprends la biologie et la géologie, puis à emmener des élèves les observer pour de vrai.', programme_resume='Biologie, physiologie humaine et sciences de la terre, avec labo et sorties, puis didactique et sécurité.', competences_visees='- Préparer une sortie pédagogique
- Faire observer au microscope
- Parler du corps et de la santé avec justesse', conseil='Commence une petite collection : feuilles, roches, photos d’insectes. Tes futurs élèves adoreront.', debouches='Pour qui ? Tu montres les plantes et les insectes à ceux qui marchent avec toi.
Le secteur qui recrute le plus, quasi exclusivement : l’enseignement des SVT dans le Nord-Bénin.
### Professeur Adjoint de SVT
Enseigner les SVT dans le Nord, où savane et parcs sont un laboratoire à ciel ouvert.
### Évoluer dans sa carrière
Professeur certifié, ou formateur pédagogique en SVT.
### Poursuivre ses études
Master en Sciences de l’Éducation, ou spécialisation académique en biologie.' where slug='sciences-de-la-vie-et-de-la-terre-svt';
update public.filieres set accroche='Mettre au point les tests qui révèlent les maladies.', description='Un test rapide tient dans la main, mais des mois de laboratoire se cachent derrière. À l’ENSBBA, tu apprends la biologie moléculaire et les techniques de diagnostic, avec l’envie d’améliorer l’existant.', programme_resume='Biochimie et biologie moléculaire à la paillasse, puis diagnostic avancé et contrôle qualité.', competences_visees='- Réaliser une analyse moléculaire
- Valider une méthode
- Tenir un cahier de laboratoire', conseil='Proche de l’Analyse biomédicale de la FSS, mais plus tournée vers la recherche.', debouches='Pour qui ? Faire l’analyse ne te suffit pas : tu veux savoir comment le test a été inventé.
Le secteur qui recrute le plus : les laboratoires de diagnostic et de recherche biomédicale.
### Techniciens sup. Labo diagnostic biomédicaux et contrôle qualité des analyses
Chercher dans une goutte de sang la trace d’une maladie, avec des machines très précises.
### Techniciens sup. Labo recherche universitaire ou privés
Participer à la mise au point de nouveaux tests ou traitements.
### Technicien sup. production de bioproduits
Fabriquer vaccins, sérums ou réactifs à partir d’organismes vivants, dans une propreté absolue.
### Auto-emploi
Ouvrir un jour ton propre laboratoire d’analyses spécialisées, une fois l’expérience et les autorisations réunies.
### Évoluer dans sa carrière
Responsable d’un laboratoire de biotechnologie médicale, ou chercheur senior.
### Poursuivre ses études
Master en Biotechnologie Médicale, ou en Sciences Biomédicales, avec possibilité de doctorat.' where slug='biotechnologie-medicale';
update public.filieres set accroche='Tirer des plantes des médicaments et des cosmétiques.', description='Une feuille utilisée par ta grand-mère contient peut-être une vraie molécule active. Il faut l’extraire, la tester, puis fabriquer un produit sûr. L’ENSBBA t’apprend ce chemin.', programme_resume='Chimie pharmaceutique et extraction de substances naturelles, puis fabrication de médicaments et cosmétiques et contrôle qualité.', competences_visees='- Extraire une substance d’une plante
- Formuler une crème
- Contrôler un lot de fabrication', conseil='Ce diplôme ne fait pas de toi un pharmacien. Pour tenir une officine, il faut la filière Pharmacie.', debouches='Pour qui ? Les remèdes traditionnels t’intriguent, et tu veux des preuves.
Le secteur qui recrute le plus : les industries pharmaceutiques et cosmétiques, et les laboratoires de recherche.
### Techniciens sup. valorisation des ressources naturelles et industries pharmaceutiques et cosmétiques
Préparer les séances de travaux pratiques à l’université : matériel, produits, sécurité des étudiants.
### Techniciens sup. Labo fabrication de bioproduits pharmaceutiques et cosmétiques
Préparer les séances de travaux pratiques à l’université : matériel, produits, sécurité des étudiants.
### Techniciens sup. Labo pédagogiques des universités
Préparer les séances de travaux pratiques à l’université : matériel, produits, sécurité des étudiants.
### Auto-emploi
Créer savons, baumes ou tisanes à partir de nos plantes, en respectant les règles sanitaires.
### Évoluer dans sa carrière
Responsable qualité d’une industrie pharmaceutique, ou chercheur en biotechnologie pharmaceutique.
### Poursuivre ses études
Master en Biotechnologie Pharmaceutique, ou en Chimie des Substances Naturelles.' where slug='biotechnologie-pharmaceutique-bp';
update public.filieres set accroche='Utiliser les gènes pour soigner et mieux cultiver.', description='La drépanocytose se transmet de parents à enfants. Un test génétique permet de le savoir à l’avance. À l’ENSBBA, tu étudies ce genre d’applications, pour l’humain comme pour les plantes et les animaux.', programme_resume='Génétique et biologie moléculaire avec marquage en laboratoire, puis sélection et diagnostic génétique.', competences_visees='- Marquer un fragment d’ADN
- Interpréter un test génétique
- Choisir une lignée intéressante', conseil='Réfléchis aussi aux questions qui vont avec : a-t-on le droit de tout savoir, et de tout modifier ?', debouches='Pour qui ? Tu voudrais que la génétique sorte du labo et serve à ta famille.
Le secteur qui recrute le plus : la recherche appliquée en génétique et biotechnologies.
### Recherches en génétique et biotechnologies appliquées
Chercher des plantes qui résistent mieux à la sécheresse ou aux maladies.
### Techniciens en gestion des ressources génétiques
Conserver des graines et des races locales, pour ne pas les perdre le jour où l’on en aura besoin.
### Techniciens en conception de tests génétiques des maladies génétiques
Mettre au point des tests qui détectent une maladie transmise des parents aux enfants.
### Entrepreneuriat et sélections végétales et animales
Vendre des plants ou des animaux choisis pour leurs qualités, après plusieurs générations de tri.
### Évoluer dans sa carrière
Chercheur senior en génétique, ou responsable d’un laboratoire spécialisé.
### Poursuivre ses études
Master en Génétique, en Biotechnologies, avec possibilité de doctorat.' where slug='genetique-biotechnologies-et-applications';
update public.filieres set accroche='Faire travailler des cellules à la place des machines.', description='Dans une grande cuve, des levures fabriquent sans relâche. À toi de régler la chaleur, l’air et la nourriture pour qu’elles donnent le meilleur. L’ENSBBA marie ici biologie et ingénierie.', programme_resume='Microbiologie industrielle et génie des procédés, avec des fermentations à petite échelle, puis rendement et bioprocédés avancés.', competences_visees='- Conduire une fermentation
- Passer du flacon à la cuve
- Améliorer un rendement', conseil='L’industrie biotechnologique débute au Bénin. Pense aussi aux brasseries, aux laboratoires et à ta propre activité.', debouches='Pour qui ? Tu es à la fois biologiste et bricoleur.
Le secteur qui recrute le plus : les laboratoires de recherche appliquée et les industries utilisant des bioprocédés.
### Techniciens sup. Labo d’analyse de recherche collective ou de recherche appliquée
Tester en laboratoire comment des microbes peuvent fabriquer quelque chose d’utile.
### Techniciens sup. dans les centres de recherche/instituts de recherche biologique appliquée
Faire passer une découverte de l’éprouvette à la cuve d’usine.
### Assistant de recherche dans les instituts de recherche biologique
Rejoindre un institut et mener des expériences sous la conduite d’un chercheur confirmé.
### Auto-emploi
Produire et vendre des ferments, des engrais ou des produits naturels contre les insectes.
### Évoluer dans sa carrière
Responsable d’une unité de production biotechnologique, ou chercheur senior.
### Poursuivre ses études
Master en Génie des Procédés Biologiques, ou en Biotechnologie Industrielle.' where slug='genie-biologique-et-bioprocedes-gbb';
update public.filieres set accroche='Vérifier ce qu’on mange et apprendre à mieux manger.', description='Ce jus vendu au bord de la route est-il sain ? Et convient-il à un diabétique ? À l’ENSBBA, tu réponds aux deux questions, au laboratoire puis auprès des gens.', programme_resume='Biochimie de la nutrition et contrôle des aliments en laboratoire, puis conseil et évaluation de l’état nutritionnel.', competences_visees='- Analyser un aliment
- Évaluer l’alimentation d’une personne
- Composer les menus d’une cantine', conseil='Comparée à celle de la FSS, cette filière passe plus de temps au laboratoire.', debouches='Pour qui ? Tu lis la liste des ingrédients avant d’acheter.
Le secteur qui recrute le plus : les structures de santé et les sociétés de restauration collective.
### Technicien sup. en diététique
Adapter l’assiette d’un malade à son diabète, à sa tension ou à son opération.
### Technicien sup. en contrôle de qualité des aliments
Tester les aliments avant la vente : sont-ils sains, bien dosés, bien étiquetés ?
### Techniciens sup. des sociétés de restauration collective des centres hospitaliers et des maisons de repos
Prévoir les menus de tout un hôpital, en tenant compte de chaque régime.
### Conseiller en éducation nutritionnelle et alimentaire
Montrer aux familles comment bien manger avec les produits du marché, souvent dans un programme de santé.
### Auto-emploi
Recevoir tes propres clients et leur préparer des repas adaptés : diabète, tension, sport.
### Évoluer dans sa carrière
Responsable d’un service de nutrition, ou consultant reconnu en diététique.
### Poursuivre ses études
Master en Nutrition Humaine, ou en Sécurité Sanitaire des Aliments.' where slug='dietetique-des-aliments-et-nutrition';
update public.filieres set accroche='Les maths et l’informatique à la FAST de Natitingou.', description='Tu veux une licence scientifique sans descendre au Sud ? Natitingou te la propose. Tu apprends à raisonner, à programmer, puis tu choisis entre la classe et la technique.', programme_resume='Algèbre, analyse et algorithmique, puis maths appliquées avec une voie au choix : enseignement ou informatique et télécoms.', competences_visees='- Démontrer et programmer
- Résoudre un problème par étapes
- Préparer un concours d’enseignant ou d’ingénieur', conseil='Le Bapes et le Capes se préparent après la licence. Demande au plus tôt comment y accéder.', debouches='Pour qui ? Tu cherches une bonne base scientifique, et rester dans le Nord te convient.
Le secteur qui recrute le plus : l’enseignement des mathématiques et les télécommunications.
### Cadres de télécommunications optiques et des nouvelles technologies de l’information et de la communication
Aider un opérateur téléphonique du Nord à dimensionner son réseau : combien d’appels, combien de données.
### Enseignants des lycées et collèges (BAPES et CAPES en Maths)
Enseigner les maths avec un diplôme de professeur en plus : BAPES pour le collège, CAPES pour le lycée.
### Accès aux écoles d’ingénieurs
Avec un bon dossier, continuer en école d’ingénieurs après la licence.
### Accès à un master recherche ou professionnel en mathématique ou en informatique
Choisir un master, puis une thèse si la recherche t’attire. Une thèse, c’est trois ans ou plus sur une seule question.
### Évoluer dans sa carrière
Professeur certifié, ingénieur télécoms, ou chercheur en mathématiques appliquées.
### Poursuivre ses études
Master en Mathématiques, en Informatique, ou en Télécommunications.' where slug='mathematiques-informatiques';
update public.filieres set accroche='La physique et la chimie, avec la météo en prime.', description='Prévoir la pluie, fabriquer un savon, comprendre un éclair : c’est la même science. À la FAST de Natitingou, tu poses les bases en laboratoire, puis tu choisis un métier, de l’enseignement à la météorologie.', programme_resume='Mécanique, électricité, thermodynamique et chimie, puis préparation à l’enseignement, aux écoles d’ingénieurs ou aux métiers techniques.', competences_visees='- Analyser des mesures
- Mener une synthèse chimique simple
- Expliquer un phénomène du quotidien', conseil='La météorologie demande souvent une formation en plus. Renseigne-toi dès la deuxième année.', debouches='Pour qui ? Tu regardes les nuages en essayant de deviner la suite.
Le secteur qui recrute le plus : l’enseignement, suivi par des métiers plus spécialisés en météorologie et industrie chimique.
### Cadres de télécommunications optiques et des nouvelles technologies de l’information et de la communication
Travailler sur la fibre optique, ce fil de verre qui transporte internet sous forme de lumière.
### Cadres en Météorologie, océanographie et balistique
Prévoir le temps ou étudier la mer dans un service public. Les postes sont peu nombreux.
### Enseignants des lycées et collèges (BAPES et CAPES en Physique)
Devenir professeur de physique, avec un BAPES ou un CAPES, les diplômes des enseignants.
### Accès aux écoles d’ingénieurs
Se présenter aux écoles d’ingénieurs avec un solide bagage de laboratoire.
### Cadres des industries chimiques (cosmétique, parfumerie et cimenterie), agroalimentaires et pharmaceutiques
Contrôler ou améliorer un savon, un ciment, un médicament dans l’usine qui le fabrique.
### Évoluer dans sa carrière
Professeur certifié, chercheur, ou cadre d’une industrie chimique.
### Poursuivre ses études
Master en Physique, en Chimie, ou spécialisation en météorologie.' where slug='physique-chimie-2';
update public.filieres set accroche='Installer et dépanner le froid, côté atelier.', description='En pleine chaleur, un climatiseur en panne et ton téléphone sonne. À l’ENSGEP, pas de cours de pédagogie : tu te concentres sur le geste technique, des petits appareils aux grandes chambres froides.', programme_resume='Thermodynamique, fluides et circuits réels, puis installations de grande capacité et pannes complexes.', competences_visees='- Mettre un équipement en service
- Manipuler les gaz en sécurité
- Établir un devis', conseil='Beaucoup finissent à leur compte. Apprends aussi à tenir une petite caisse.', debouches='Pour qui ? Travailler de tes mains et rencontrer des clients te va très bien.
Le secteur qui recrute le plus : les entreprises d’installation et de maintenance de systèmes de froid et climatisation.
### Technicien supérieur en Installation, mise en service et maintenance d’équipements de froid et climatisation
Installer et dépanner le froid d’un hôtel, d’une poissonnerie ou d’un hôpital.
### Évoluer dans sa carrière
Responsable technique d’une entreprise de climatisation, ou entrepreneur dans ce secteur.
### Poursuivre ses études
Cycle ingénieur en Génie Frigorifique, ou Master en Génie Énergétique.' where slug='froid-et-climatisation-2';
update public.filieres set accroche='Garder en marche les engins, les pompes et les moteurs.', description='Pelleteuse, groupe électrogène, presse : tous vivent de moteurs, d’huile sous pression et d’air comprimé. À l’ENSGEP, tu apprends à les installer, à les écouter et à les remettre en route.', programme_resume='Mécanique, hydraulique et pneumatique sur de vrais équipements, puis diagnostic et gestion d’un parc de matériel.', competences_visees='- Réparer un circuit hydraulique
- Entretenir un moteur
- Suivre l’état d’un parc d’engins', conseil='L’hydraulique et la pneumatique sont peu connues du grand public. Regarde quelques vidéos de démonstration avant de te décider.', debouches='Pour qui ? La graisse sur les mains ne t’a jamais dérangé.
Le secteur qui recrute le plus : la maintenance industrielle et les entreprises utilisant des équipements motorisés.
### Technicien supérieur en Installation et maintenance des matériels
Monter un groupe électrogène ou un moteur d’usine, puis l’entretenir.
### Electromécanicien
Réparer des machines où le moteur et l’électricité travaillent ensemble.
### Installation et maintenance de matériels hydrauliques et pneumatiques
Entretenir des machines qui poussent ou soulèvent grâce à l’huile ou à l’air sous pression, comme les vérins d’une pelleteuse.
### Maintenance des systèmes hydrauliques et pneumatiques
Chercher la fuite d’huile ou d’air qui empêche une machine de soulever sa charge.
### Évoluer dans sa carrière
Responsable maintenance, ou chef d’atelier technique.
### Poursuivre ses études
Cycle ingénieur en Génie Mécanique, ou Master en Maintenance Industrielle.' where slug='equipements-motorises';
update public.filieres set accroche='Contrôler, mesurer et mener les travaux publics.', description='Route, caniveau, école : avant la livraison, quelqu’un vérifie que tout est conforme. À l’ENSGEP, tu apprends à suivre un chantier de près, jusqu’aux essais en laboratoire.', programme_resume='Matériaux, calcul de structures, plans et métré, puis suivi de chantier et contrôle de la qualité.', competences_visees='- Tester un béton ou un sol
- Contrôler des travaux
- Tenir un journal de chantier', conseil='Le contrôle demande du caractère : il faut parfois faire recommencer. Es-tu prêt à le dire ?', debouches='Pour qui ? Tu ne laisses pas passer un travail bâclé.
Le secteur qui recrute le plus : le BTP, en plein essor avec les grands projets d’infrastructures publiques.
### Assistants dans les bureaux d’études
Dessiner les plans et faire les premiers calculs aux côtés d’un ingénieur.
### Techniciens contrôleurs de travaux du Génie Civil (routes, bâtiments, ouvrages d’art, assainissement) et de Mairies
Contrôler routes et bâtiments pour la mairie ou l’entreprise qui paie les travaux.
### Techniciens dans les laboratoires hydrauliques et géotechniques
Tester la terre et l’eau d’un terrain avant d’y poser des fondations.
### Assistants des Experts Routiers, géotechniciens
Aider à savoir pourquoi une route se creuse et comment la réparer pour de bon.
### Entrepreneur, chef de chantier ou conducteur de travaux
Diriger les ouvriers, commander les matériaux et tenir les délais, d’abord pour un patron, puis peut-être à ton compte.
### Évoluer dans sa carrière
Ingénieur travaux, directeur de chantier, ou entrepreneur en BTP.
### Poursuivre ses études
Cycle ingénieur en Génie Civil, ou Master en Structures et Construction.' where slug='genie-civil-4';
update public.filieres set accroche='Mesurer le terrain avant que les machines arrivent.', description='On ne trace pas une route à l’œil. Le géomaticien relève les pentes et les distances, parfois avec un drone, et livre un plan précis. L’ENSTP te forme à ce travail pour les travaux publics.', programme_resume='Topographie et géomatique avec relevés sur le terrain, puis SIG avancés, images satellites et drones.', competences_visees='- Faire un relevé topographique
- Traiter des images de drone
- Dessiner un plan de terrain', conseil='Le métier touche au foncier. Une erreur de borne peut diviser une famille, alors la rigueur est obligatoire.', debouches='Pour qui ? Tu aimes marcher dehors et finir le travail sur écran.
Le secteur qui recrute le plus : les bureaux d’études et projets d’infrastructures nécessitant des données géospatiales.
### Assistants des Experts Géomètres, des architectes, agents immobiliers et notaires
Mesurer des parcelles avec un géomètre, pour savoir où finit un terrain et où commence l’autre.
### Techniciens en Système d’Information Géographique (SIG)
Croiser cartes, photos satellites et chiffres sur ordinateur. Cet outil s’appelle un SIG.
### Technicien-Cartographes
Dessiner la carte précise dont un chantier a besoin pour commencer.
### Assistants dans les bureaux d’études
Préparer cartes et relevés pour un bureau d’études avant la construction d’une route ou d’un lotissement.
### Évoluer dans sa carrière
Responsable SIG d’un bureau d’études, ou géomètre-expert (avec certification complémentaire).
### Poursuivre ses études
Cycle ingénieur en Géomatique, ou Master en Systèmes d’Information Géographique.' where slug='genie-geomatique-appliquee';
update public.filieres set accroche='Dessiner des bâtiments et des villes où l’on respire.', description='Une maison bien orientée reste fraîche sans climatiseur. Voilà le genre d’idée simple qu’un bon architecte apprend. À l’ENSTP, tu dessines, tu fais des plans, puis tu penses à l’échelle du quartier.', programme_resume='Dessin architectural et bases de l’urbanisme, puis planification urbaine et règles de construction.', competences_visees='- Dessiner un plan complet
- Penser l’air et la lumière
- Contrôler un aménagement urbain', conseil='Tu deviens technicien, pas encore architecte inscrit. Pour cela, l’EAMAU de Lomé est une voie connue.', debouches='Pour qui ? Tu dessines des maisons depuis l’enfance, avec les meubles dedans.
Le secteur qui recrute le plus : les cabinets d’architecture et les services d’urbanisme des collectivités.
### Techniciens Architectes-Urbanistes
Dessiner des maisons et des quartiers au sein d’une équipe d’architectes.
### Techniciens Contrôleurs de chantiers de bâtiments
Passer sur le chantier avec le plan en main et vérifier que le mur est au bon endroit.
### Techniciens Contrôleurs des travaux d’aménagements urbains
Contrôler les travaux de la ville : trottoirs, places, éclairage, caniveaux.
### Assistants des experts aménagistes
Préparer cartes et enquêtes pour ceux qui imaginent la ville de demain.
### Assistants dans les Cabinets d’Architecture, agences immobilières et notaires
Dessiner des plans, préparer un dossier de permis ou visiter un bien, aux côtés d’un architecte, d’une agence ou d’un notaire.
### Assistants dans les services décentrés et Mairies
Dessiner des plans, préparer un dossier de permis ou visiter un bien, aux côtés d’un architecte, d’une agence ou d’un notaire.
### Évoluer dans sa carrière
Architecte (avec certification complémentaire), ou responsable d’un service d’urbanisme communal.
### Poursuivre ses études
Cycle ingénieur en Architecture, ou Master en Urbanisme.' where slug='architecture-et-urbanisme';
update public.filieres set accroche='Construire et entretenir les réseaux d’eau.', description='Barrages, pompes, conduites, stations d’épuration : à l’ENSTP, l’eau est une affaire de travaux publics. Tu apprends à suivre ces chantiers et à analyser l’eau qui en sort.', programme_resume='Hydraulique et assainissement urbain, avec analyses au laboratoire, puis adduction d’eau et traitement des eaux usées.', competences_visees='- Suivre la pose d’un réseau
- Analyser une eau de boisson
- Exploiter une station de traitement', conseil='L’INE propose la même spécialité, avec un regard sur la ressource. Ici, on pense d’abord ouvrage.', debouches='Pour qui ? Tu veux un chantier dont tout le quartier profite.
Le secteur qui recrute le plus : les projets d’adduction d’eau et d’assainissement, un des domaines les plus financés par les bailleurs internationaux.
### Techniciens en Hydraulique et Assainissement
Préparer un projet d’eau ou d’égouts, de la mesure du terrain au dernier tuyau.
### Techniciens des Laboratoires d’analyse d’eau
Dire, analyses à l’appui, si l’on peut boire cette eau.
### Techniciens Contrôleurs des travaux d’Adduction d’Eaux (barrages, pompages, etc.)
Visiter barrages et stations de pompage en construction, et signaler ce qui ne respecte pas les plans.
### Techniciens dans les stations d’épuration des eaux usées et de traitement de l’eau pour boisson
Surveiller la station qui rend l’eau potable, ou celle qui nettoie l’eau sale avant de la rejeter.
### Assistants des experts hydrauliciens, hydrologues et en gestion des eaux
Épauler un ingénieur sur un gros ouvrage, comme un barrage ou une station de pompage.
### Évoluer dans sa carrière
Ingénieur hydraulicien, ou responsable d’un programme national d’accès à l’eau.
### Poursuivre ses études
Cycle ingénieur en Hydraulique, ou Master en Gestion des Ressources en Eau.' where slug='hydraulique-et-assainissement-2';
update public.filieres set accroche='Élever des poissons, des crabes et des huîtres.', description='La pêche ne suffit plus à remplir les assiettes. Alors on élève. À l’UNA, tu t’entraînes dans des bassins-écoles : nourrir, trier, surveiller l’eau, faire naître des alevins.', programme_resume='Biologie et nutrition des espèces aquatiques en bassin, puis gestion de grandes fermes et production d’alevins.', competences_visees='- Lancer un élevage de tilapias ou de silures
- Fabriquer un aliment pour poissons
- Surveiller la qualité de l’eau', conseil='Un bassin en toile dans une cour suffit pour débuter. Beaucoup d’éleveurs ont commencé ainsi.', debouches='Pour qui ? Te lever tôt pour nourrir des poissons ne te pose aucun problème.
Le secteur qui recrute le plus : les entreprises aquacoles et les projets de développement de la pisciculture, en expansion au Bénin.
### Entreprises aquacoles
Faire tourner une ferme de poissons ou de crevettes, des bassins jusqu’aux clients.
### Production de poissons, crabes, huîtres et de moules
Élever poissons, crabes ou huîtres, en surveillant l’eau de près chaque jour.
### Conception et fabrication des aliments pour les espèces aquacoles
Préparer la nourriture des poissons : trouver la bonne recette, au bon prix, pour qu’ils grossissent bien.
### Conception, fabrication et entretien de semences aquacoles
Faire naître et grandir des alevins, ces bébés poissons que les autres fermes achètent.
### Conseiller/Assistant en aquaculture
Conseiller quelqu’un qui veut se lancer : où creuser, quel poisson choisir, combien dépenser.
### Évoluer dans sa carrière
Responsable technique d’une grande ferme aquacole, ou expert en développement de l’aquaculture pour des projets internationaux.
### Poursuivre ses études
Master en Aquaculture, ou en Gestion des Ressources Halieutiques.' where slug='aquaculture';
update public.filieres set accroche='Légumes, fruits et fleurs, du potager au jardin public.', description='Le même savoir fait pousser des tomates et embellir un rond-point. À l’EHAEV, tu apprends à cultiver, à irriguer et à dessiner des espaces où l’on a envie de s’asseoir.', programme_resume='Maraîchage, arbres fruitiers, fleurs et irrigation sur parcelles, puis espaces verts urbains et cultures hydroponiques.', competences_visees='- Produire des plants sains
- Aménager un jardin
- Cultiver hors sol', conseil='Commence par un pot de piment sur le rebord de la fenêtre. Sérieusement.', debouches='Pour qui ? Tu as la main verte et un œil pour les belles choses.
Le secteur qui recrute le plus : les entreprises horticoles et les projets d’aménagement urbain, en expansion.
### Techniciens gestion des entreprises horticoles (cultures maraîchères, fruitières et ornementales)
Diriger une exploitation de légumes, de fruits ou de fleurs, pour un patron ou pour toi.
### Conseiller des exploitations des secteurs horticoles
Aider un maraîcher à mieux récolter avec moins d’eau et moins de produits.
### Technicien en aménagement des Espaces Verts
Dessiner un jardin public ou celui d’un hôtel, le planter et le garder beau.
### Technicien en production de semences et plants horticoles
Produire de jeunes plants solides que d’autres feront pousser.
### Technicien en installation et gestion des systèmes d’irrigation en horticulture
Poser un arrosage goutte à goutte qui donne à chaque plant juste l’eau qu’il lui faut.
### Technicien en cultures hydroponiques
Faire pousser salades et tomates sans terre, les racines dans l’eau nourrie.
### Évoluer dans sa carrière
Responsable technique d’une grande exploitation horticole, ou consultant en aménagement paysager.
### Poursuivre ses études
Master en Horticulture, ou en Aménagement Paysager.' where slug='horticulture-et-amenagement-des-espaces-verts';
update public.filieres set accroche='Tout commence par une bonne semence.', description='Une mauvaise graine, et la saison est perdue avant d’avoir commencé. À l’EGPVS, tu apprends à choisir, produire et contrôler des semences sur lesquelles les paysans peuvent compter.', programme_resume='Agronomie et sélection variétale sur parcelles semencières, puis contrôle des semences et protection des plantes.', competences_visees='- Produire une semence pure
- Tester un taux de germination
- Analyser la fertilité d’un sol', conseil='Fais germer dix graines sur un coton humide et compte celles qui lèvent. C’est un vrai test de semencier.', debouches='Pour qui ? Tu as la patience d’attendre une récolte entière pour vérifier une idée.
Le secteur qui recrute le plus : les entreprises et coopératives de production semencière.
### Entrepreneur en production végétale
Produire des semences ou des cultures sur ta terre, et en vivre.
### Technicien en production de semences
Reconnaître l’insecte ou le champignon qui attaque une culture, et choisir le traitement le plus doux possible.
### Technicien en analyse de la fertilité des sols
Analyser la terre d’un champ et dire ce qui lui manque avant de semer.
### Assistants en élaboration de plans d’entreprise de production végétale et de semences
Aider quelqu’un à chiffrer son projet de champ : surface, dépenses, récolte espérée.
### Technicien en protection des végétaux
Reconnaître l’insecte ou le champignon qui attaque une culture, et choisir le traitement le plus doux possible.
### Assistant de recherche agricole
Suivre des parcelles d’essai pour comparer plusieurs variétés.
### Évoluer dans sa carrière
Responsable technique d’une entreprise semencière, ou expert en production végétale.
### Poursuivre ses études
Master en Agronomie, ou en Production Semencière.' where slug='gestion-et-production-vegetale-et-semenciere';
update public.filieres set accroche='Transformer nos récoltes en produits qui nourrissent et se vendent.', description='L’ananas pourrit vite, le jus d’ananas voyage. À l’ESTCTPA, tu apprends à transformer viande, céréales ou poisson, tout en gardant ce qui est bon pour la santé.', programme_resume='Procédés de transformation et biochimie de la nutrition sur des produits locaux, puis contrôle qualité et nutrition appliquée.', competences_visees='- Mettre au point un produit transformé
- Respecter une norme alimentaire
- Conseiller sur la valeur nutritive', conseil='Choisis un produit de ta région et cherche sous quelles formes on le vend ailleurs. L’idée est peut-être là.', debouches='Pour qui ? Tu imagines déjà ta marque sur une étagère de supermarché.
Le secteur qui recrute le plus : les industries agroalimentaires, en croissance avec la volonté de transformer davantage sur place.
### Technicien supérieur en industrie des produits agricoles carnés, céréaliers, halieutiques
Suivre une chaîne qui transforme viande, céréales ou fruits en produits prêts à vendre.
### Producteur et conservateur de produits agroalimentaires
Lancer ta marque de jus, de farine ou de fruits séchés, de la recette jusqu’à la vente.
### Contrôleur de la qualité des produits agricoles et normes agroalimentaires
Contrôler goût, propreté et étiquette avant que le produit parte en magasin.
### Conseiller/Assistant en transformation des produits agricoles
Aider un groupement de femmes à passer du chaudron au petit atelier.
### Technicien en éducation nutritionnelle
Aider une ONG à lutter contre la malnutrition des enfants, avec des conseils simples et des démonstrations de cuisine.
### Enseignant dans les lycées techniques agricoles
Enseigner la transformation des aliments, avec beaucoup de travaux pratiques.
### Évoluer dans sa carrière
Responsable qualité d’une industrie agroalimentaire, ou consultant en transformation agricole.
### Poursuivre ses études
Master en Technologie Alimentaire, ou en Nutrition et Sécurité Alimentaire.' where slug='industrie-des-produits-agro-alimentaires-et-nutrition-humaine-ipa-nh';
update public.filieres set accroche='Faire du savon, de l’huile ou du biogaz avec ce que d’autres jettent.', description='Coques, noix, feuilles, résidus : rien n’est perdu pour qui connaît la chimie. À l’ESTCTPA, tu extrais, tu mélanges, tu fabriques, de l’huile essentielle à l’aliment pour bétail.', programme_resume='Chimie des substances naturelles et extraction au laboratoire, puis fabrication de cosmétiques, de biogaz et d’aliments pour animaux.', competences_visees='- Extraire une huile végétale
- Fabriquer un savon stable
- Produire du gaz à partir de résidus', conseil='Essaie une recette de savon avec un adulte qui connaît : la soude brûle, la sécurité passe d’abord.', debouches='Pour qui ? Devant un tas de déchets agricoles, tu vois une matière première.
Le secteur qui recrute le plus : les petites industries de transformation de bio-ressources, un secteur entrepreneurial en développement.
### Industrie cosmétique et de parfumerie (savons, lotions, huiles essentielles)
Créer savons, crèmes et parfums avec le karité, le coco ou les plantes d’ici.
### Producteur de biogaz
Transformer déchets de cuisine et fumier en gaz pour cuisiner ou s’éclairer.
### Fabricant d’huiles végétales et de corps gras
Presser l’arachide ou la noix de palme, et obtenir une huile propre qui se garde longtemps.
### Fabricant d’aliments pour bétail domestique
Transformer le son, les tourteaux ou les épluchures en nourriture pour les bêtes.
### Conseiller en gestion des procédés post-récoltes
Montrer comment sécher et stocker, pour que la récolte ne pourrisse pas.
### Enseignant dans les lycées techniques agricoles
Montrer à des lycéens comment tirer du neuf de ce que l’on jette d’habitude.
### Évoluer dans sa carrière
Entrepreneur reconnu dans la valorisation de bio-ressources, ou consultant en économie circulaire agricole.
### Poursuivre ses études
Master en Valorisation des Bio-ressources, ou en Chimie des Substances Naturelles.' where slug='industrie-des-bio-ressources-ibr';
update public.filieres set accroche='Emballer et stocker pour ne plus perdre les récoltes.', description='Une bonne part de ce qu’on récolte s’abîme avant d’être mangée. Un silo bien conçu ou un emballage adapté peut tout changer. L’ESTCTPA t’apprend à concevoir les deux, étiquette comprise.', programme_resume='Techniques de conditionnement et matériaux d’emballage sur des produits locaux, puis structures de stockage et contrôle qualité.', competences_visees='- Concevoir un emballage
- Construire un grenier efficace
- Prolonger la durée de vie d’un produit', conseil='Garde les emballages qui te plaisent et demande-toi pourquoi ils fonctionnent. Tu te formes l’œil.', debouches='Pour qui ? Tu détestes le gaspillage et tu aimes les objets bien pensés.
Le secteur qui recrute le plus : les industries agroalimentaires et les projets de réduction des pertes post-récoltes.
### Technicien en génie du conditionnement-emballages et stockage des produits agroalimentaires
Trouver comment emballer le gari, le jus ou le miel pour qu’il voyage sans s’abîmer.
### Technicien en contrôle de qualité et normes des produits agroalimentaires
Vérifier qu’un emballage protège bien l’aliment et ne le rend pas dangereux.
### Concepteur d’étiquettes, d’emballages et conditionnements alimentaires
Imaginer le sachet, le bocal et l’étiquette qui protègent le produit et donnent envie de l’acheter.
### Concepteur de structures de stockage de conservation (greniers, cribs, silos, magasins/entrepôts)
Dessiner des greniers et des entrepôts où le maïs reste sec et à l’abri des insectes.
### Conseiller en emballages divers pour le conditionnement agricole
Conseiller un petit producteur : bouteille ou sachet, quelle taille, à quel coût ?
### Enseignant dans les lycées techniques agricoles
Enseigner l’art de conserver et d’emballer dans un lycée agricole.
### Évoluer dans sa carrière
Responsable conditionnement d’une industrie agroalimentaire, ou consultant en réduction des pertes post-récoltes.
### Poursuivre ses études
Master en Génie du Conditionnement, ou en Technologie Alimentaire.' where slug='genie-de-conditionnement-et-emballages-et-stockage-des-produits-alimentaires-gce';
update public.filieres set accroche='Concevoir et réparer le matériel des agriculteurs.', description='Une égreneuse adaptée au maïs d’ici vaut mieux qu’une grosse machine importée. À l’EGR, tu travailles sur du matériel réel pour concevoir, installer et entretenir ce dont les fermes ont besoin.', programme_resume='Mécanique agricole et systèmes motorisés en atelier, puis conception d’équipements et gestion de parcs.', competences_visees='- Concevoir un petit équipement agricole
- Dépanner un tracteur
- Installer une unité de transformation', conseil='L’EPAC a une filière voisine, le Machinisme agricole. Ici, tu es au milieu d’une université entièrement agricole.', debouches='Pour qui ? Tu as déjà amélioré un outil pour qu’il fatigue moins le dos.
Le secteur qui recrute le plus : les entreprises de fabrication et maintenance de matériel agricole, en développement.
### Entreprise de conception et de fabrication des machines agricoles
Inventer ou fabriquer un semoir, un pressoir ou un séchoir adapté à nos champs.
### Société de maintenance des engins et équipements agricoles
Entretenir les machines d’une grande ferme, pour qu’aucune ne tombe en panne en pleine récolte.
### Entrepreneur de motoriste
Tu possèdes un tracteur ou un motoculteur, et tu laboures les champs de ceux qui n’en ont pas, contre paiement.
### Entreprise d’installation et de maintenance d’équipements de production agroindustriels
Monter puis réparer les moulins, presses et décortiqueuses d’une petite usine de transformation.
### Sociétés de maintenance de Tracteurs et de machines agricoles
Réparer tracteurs et gros moteurs, dans un garage spécialisé, une huilerie ou une brasserie.
### Évoluer dans sa carrière
Responsable technique d’une société de matériel agricole, ou consultant en mécanisation agricole.
### Poursuivre ses études
Master en Machinisme Agricole, ou en Génie Mécanique Appliqué à l’Agriculture.' where slug='agroequipement';
update public.filieres set accroche='Apporter la lumière là où le réseau n’arrive pas.', description='Avec l’électricité, un village garde ses vaccins au frais, moud son grain et étudie le soir. L’EGR t’apprend à bâtir ces petits réseaux autonomes, au solaire ou au biogaz.', programme_resume='Électrotechnique et solaire, avec dimensionnement d’installations, puis réseaux ruraux et montage de projets d’énergie.', competences_visees='- Concevoir un mini-réseau de village
- Installer un biodigesteur
- Défendre un projet d’électrification', conseil='Demande-toi aussi qui paiera et entretiendra l’installation. C’est souvent là que les projets échouent.', debouches='Pour qui ? Tu sais ce que c’est que réviser à la lampe, et tu veux que ça change.
Le secteur qui recrute le plus : les projets d’électrification rurale et les entreprises d’énergies renouvelables, en forte expansion.
### Industries de transformation et Unités de Production utilisant du biogaz ou autres énergies renouvelables
Faire tourner une usine avec du biogaz ou du solaire, et surveiller sa consommation.
### Entreprises travaillant dans le secteur des énergies vertes
Installer et surveiller des panneaux solaires dans des villages.
### Projets d’électrification rurale
Amener la lumière là où les poteaux électriques ne vont pas.
### Fermes et entreprises agropastorales
Équiper une ferme en énergie pour pomper l’eau, garder le lait au frais ou éclairer un poulailler.
### Entrepreneuriat sur les énergies vertes et le développement durable
Ouvrir ta société de kits solaires, de pompes ou de lampes.
### Évoluer dans sa carrière
Responsable de programme d’électrification rurale, ou entrepreneur reconnu en énergies renouvelables.
### Poursuivre ses études
Master en Énergies Renouvelables, ou en Électrification Rurale.' where slug='electrification-rurale-et-energies-renouvelables-erer';
update public.filieres set accroche='Pistes, ponts et eau propre pour les villages.', description='Quand la piste est coupée, la récolte pourrit sur place et le malade attend. À l’EGR, tu apprends à construire des ouvrages simples et solides qui tiennent pendant la saison des pluies.', programme_resume='Génie rural et hydraulique agricole sur des chantiers-écoles, puis infrastructures et assainissement.', competences_visees='- Tracer une piste praticable
- Construire un petit ouvrage d’eau
- Travailler avec les services d’une mairie', conseil='Les chantiers sont loin et les saisons commandent. L’organisation compte autant que la technique.', debouches='Pour qui ? Tu veux construire là où une route change vraiment la vie.
Le secteur qui recrute le plus : les entreprises de travaux publics et les projets de développement rural.
### Entreprise de travaux de constructions d’ouvrages, réseaux hydrauliques ou hydro-agricoles
Creuser les canaux qui amènent l’eau au champ, et ceux qui l’évacuent quand il pleut trop.
### Entreprise de travaux d’irrigation et de drainage
Creuser les canaux qui amènent l’eau au champ, et ceux qui l’évacuent quand il pleut trop.
### Entreprise d’aménagement hydro-agricole
Aménager des champs arrosés, avec leurs canaux et leurs vannes.
### Sociétés d’eau et d’assainissement
Amener l’eau potable au village et y construire des latrines qui durent.
### Services Techniques des Mairies
Suivre pour la mairie l’état des pistes, des puits et des bâtiments communaux.
### Évoluer dans sa carrière
Responsable technique d’une entreprise de travaux ruraux, ou consultant en génie rural.
### Poursuivre ses études
Master en Génie Rural, ou en Infrastructures et Aménagement.' where slug='infrastructures-rurales-et-assainissement';
update public.filieres set accroche='Gérer un élevage moderne à l’UNA.', description='Lapins, bœufs d’embouche, poules pondeuses : chaque élevage a ses règles. À l’EGESE, tu apprends en ferme-école à produire régulièrement et à prévenir la maladie plutôt que la subir.', programme_resume='Zootechnie et santé animale en ferme-école, puis élevage intensif et prévention sanitaire.', competences_visees='- Conduire un atelier de pondeuses
- Engraisser du bétail
- Mettre en place un plan de vaccination', conseil='Démarre petit : cinq poules bien suivies t’apprendront plus que cinquante mal surveillées.', debouches='Pour qui ? Tu rêves d’une ferme bien tenue, avec un cahier à jour.
Le secteur qui recrute le plus : les exploitations d’élevage et les structures agro-vétérinaires.
### Techniciens des fermes d’embouche de bovins, ovins et caprins, lapins et autres élevages
Engraisser bœufs, moutons, chèvres ou lapins dans de bonnes conditions, jusqu’à la vente.
### Technicien en production des œufs de consommation et des vaches
Conduire un élevage de poules pondeuses ou de vaches laitières, et suivre la production chaque jour.
### Agent technique clinique et pharmacie vétérinaire
Épauler le vétérinaire : préparer les soins, tenir la pharmacie, conseiller les éleveurs.
### Entrepreneur en fabrication des aliments bétail
Mélanger maïs, soja et minéraux pour vendre un aliment complet aux éleveurs.
### Assistant des Fermes Agro-Vétérinaire
Suivre à la fois les bêtes, les soins et les cahiers d’une ferme.
### Enseignant des lycées techniques agricoles
Former de futurs éleveurs au lycée agricole, à l’étable autant qu’au tableau.
### Évoluer dans sa carrière
Responsable technique d’une grande exploitation d’élevage, ou expert en santé animale.
### Poursuivre ses études
Master en Production Animale, ou passerelle vers les études vétérinaires complètes.' where slug='productions-et-sante-animales';
update public.filieres set accroche='Trouver l’argent qui manque aux agriculteurs.', description='Le paysan a besoin d’argent en avril et ne sera payé qu’en décembre. Peu de banques acceptent ce décalage. À l’EAPA, tu apprends à financer l’agriculture en tenant compte de son rythme et de ses risques.', programme_resume='Économie agricole et finance, avec lecture de bilans d’exploitations, puis crédit, assurance agricole et gestion des risques.', competences_visees='- Évaluer un projet agricole
- Adapter un prêt aux saisons
- Gérer les finances d’une coopérative', conseil='Interroge un producteur sur ses dépenses, mois par mois. Le problème te sautera aux yeux.', debouches='Pour qui ? Tu comprends aussi bien un bilan qu’un calendrier de cultures.
Le secteur qui recrute le plus : les institutions financières et de microfinance spécialisées en agriculture.
### Entrepreneur agricole
Créer ta ferme en sachant dès le départ ce qu’elle coûte et quand elle rapportera.
### Gestionnaire d’entreprises agricoles et agro-industrielles
Tenir l’argent d’une ferme ou d’une usine qui transforme les récoltes.
### Gestionnaire de coopératives et associations de producteurs
Gérer la caisse commune d’un groupement de producteurs, avec des comptes que tous peuvent lire.
### Évoluer dans sa carrière
Responsable financier d’une grande exploitation, ou expert en financement agricole pour une institution de microfinance.
### Poursuivre ses études
Master en Finance Agricole, ou en Gestion des Risques Agricoles.' where slug='finance-agricole-fa';
update public.filieres set accroche='Diriger une ferme comme une vraie entreprise.', description='Quoi produire, à quel moment, pour quel client ? Une ferme prospère répond à ces questions avant de semer. L’EAPA te forme à décider, vendre et compter dans l’agroalimentaire.', programme_resume='Économie et gestion agricoles sur des cas concrets, puis étude de marché et management d’entreprise agroalimentaire.', competences_visees='- Planifier une production selon la demande
- Négocier avec un acheteur
- Mesurer la rentabilité d’une ferme', conseil='Tu y verras moins de technique agricole qu’ailleurs. Complète avec du temps passé dans une exploitation.', debouches='Pour qui ? Tu as le sens du commerce et tu viens de la terre, ou tu veux y aller.
Le secteur qui recrute le plus : les entreprises agricoles et agro-industrielles, en croissance au Bénin.
### Analyste du marché des produits agricoles et agro-industriels
Suivre le prix du maïs ou de l’anacarde pour dire quand vendre.
### Mercatique d’entreprises agricoles et agro-industriels
Trouver le nom, le prix et la publicité d’un produit de la ferme.
### Agent commercial d’entreprise agricole
Vendre semences, engrais ou récoltes en allant à la rencontre des producteurs.
### Banquier agricole
Étudier la demande de prêt d’un producteur, visite du champ comprise.
### Assureur agricole
Proposer un contrat qui rembourse l’agriculteur quand la pluie ne vient pas.
### Évoluer dans sa carrière
Directeur d’une entreprise agroalimentaire, ou consultant en gestion agricole.
### Poursuivre ses études
Master en Agrobusiness, ou en Gestion des Entreprises Agroalimentaires.' where slug='gestion-des-exploitations-agricoles-et-agroalimentaires-geaea';
update public.filieres set accroche='Vendre les bons produits aux agriculteurs, et les récoltes au bon prix.', description='Un engrais mal conseillé, c’est de l’argent perdu et un sol abîmé. Le bon vendeur connaît le champ de son client. À l’EAPA, tu apprends à conseiller, distribuer et trouver des débouchés aux récoltes.', programme_resume='Marketing et étude de filières agricoles, puis conseil aux producteurs et circuits de distribution.', competences_visees='- Étudier le marché d’un intrant
- Conseiller un usage sans danger
- Organiser un réseau de points de vente', conseil='Attention aux produits contrefaits, fréquents dans ce secteur. Ta réputation reposera sur ton honnêteté.', debouches='Pour qui ? Vendre te plaît, mais seulement ce qui est utile.
Le secteur qui recrute le plus : les institutions de financement agricole et les entreprises de distribution d’intrants.
### Analyste d’institutions de financement agricole
Estimer combien il faut prêter à un producteur pour ses engrais et ses semences.
### Gestionnaire d’institutions et d’études socioéconomiques et agroindustrielles
Étudier comment se vendent les récoltes pour aider une institution à mieux agir.
### Assistant en gestion d’entreprises agricoles et agroindustrielles
Aider l’État à faire arriver engrais et semences à temps dans chaque commune.
### Conseiller en gestion d’entreprises agricoles
Aider un producteur à acheter ses engrais moins cher et à vendre au bon prix.
### Assistant en gestion des politiques de développement agricole
Aider l’État à faire arriver engrais et semences à temps dans chaque commune.
### Enseignant de collèges et lycées agricoles
Apprendre à des lycéens à vendre une récolte au bon moment et au bon prix.
### Évoluer dans sa carrière
Responsable commercial d’une entreprise de distribution agricole, ou consultant en politiques agricoles.
### Poursuivre ses études
Master en Marketing Agricole, ou en Politiques de Développement Agricole.' where slug='marketing-des-intrants-et-produits-agricoles-mipa';
update public.filieres set accroche='Accompagner les villages qui veulent changer leurs pratiques.', description='On ne change pas l’habitude d’un paysan avec une affiche. On discute, on essaie sur un bout de champ, on compare. À l’ESRVA, tu apprends cette patience, avec des séjours dans des villages partenaires.', programme_resume='Sociologie rurale et enquête en village, puis vulgarisation et appui aux organisations paysannes.', competences_visees='- Mettre en place un champ d’essai
- Animer un groupement de femmes
- Régler un différend dans une coopérative', conseil='Apprends à résumer une idée technique en deux phrases, dans une langue que le village parle.', debouches='Pour qui ? Tu passes du temps avec les gens avant de leur donner un conseil.
Le secteur qui recrute le plus : les structures de vulgarisation agricole et les instituts de recherche.
### Technicien supérieur des entreprises agricoles
S’occuper des ouvriers, des voisins et des partenaires d’une entreprise agricole.
### Technicien supérieur en Vulgarisateur/conseil agricole
Expliquer une technique nouvelle avec des mots simples, au bord du champ. C’est le cœur du métier.
### Technicien de recherche dans les institutions de recherche nationales et internationales
Enquêter dans les villages pour un institut de recherche.
### Conseiller technique en gestion des organisations paysannes et syndicats paysans
Aider un syndicat de paysans à tenir ses réunions, sa caisse et ses négociations.
### Fonctionnaire des organisations de développement international (PNUD, Banque Mondiale, SNV, USAID)
Rejoindre une grande organisation internationale. On y arrive surtout après un master et quelques années de terrain.
### Évoluer dans sa carrière
Responsable régional de vulgarisation agricole, ou expert en développement rural pour une organisation internationale.
### Poursuivre ses études
Master en Sociologie Rurale, ou en Vulgarisation et Communication Agricole.' where slug='sociologie-rurale-et-vulgarisation-agricole';
update public.filieres set accroche='Des forêts à planter, à surveiller et parfois à survoler.', description='Le forestier d’aujourd’hui marche, compte, plante et pilote même un drone. À l’EForT, tu apprends à gérer une forêt, sa faune et son bois, sans la vider de sa vie.', programme_resume='Foresterie et écologie tropicale avec inventaires sur le terrain, puis faune, aires protégées, drones et imagerie.', competences_visees='- Reboiser une parcelle
- Suivre des animaux sauvages
- Cartographier une forêt avec un drone', conseil='Les Eaux et Forêts recrutent sur concours et exigent une bonne condition physique.', debouches='Pour qui ? Le bruit de la forêt la nuit te rend curieux.
Le secteur qui recrute le plus : les structures publiques et internationales de gestion forestière et de conservation.
### Forestier Gestionnaire des ressources naturelles (forêts, Eaux et Chasse)
Gérer une forêt entière : ce qu’on y coupe, ce qu’on y chasse, ce qu’on y replante.
### Forestier Gestionnaire des réserves de faune et des aires protégées
Protéger un parc et ses animaux : patrouilles, comptages, accueil des visiteurs.
### Sylviculteur (planteur de bois d’œuvre, de service et mangrove et reboisement)
Planter du teck, des palétuviers ou des arbres de village, et les suivre jusqu’à l’âge adulte.
### Opérateur pilote de drones pour les relevés de données en forêt
Faire voler un drone au-dessus de la forêt pour repérer les coupes, les feux et les arbres malades.
### Ébéniste et designer, producteur de bois de dendroénergie
Transformer le bois en meubles, ou produire du bois de chauffe sans vider la forêt.
### Spécialiste de la domestication et élevage de gibiers
Élever des animaux sauvages comme l’aulacode, pour que l’on chasse moins en brousse.
### Fonctionnaire dans les Ministères (MCVDD, MAEP) et ONG
Travailler dans un ministère ou une ONG qui décide des règles de protection des forêts.
### Évoluer dans sa carrière
Responsable d’une réserve forestière, ou expert international en gestion durable des forêts tropicales.
### Poursuivre ses études
Master en Foresterie Tropicale, ou en Gestion de la Biodiversité.' where slug='foresterie-tropicale';
update public.filieres set accroche='Monter des projets utiles à tous, et les financer.', description='Mutuelles, coopératives, associations : ces structures gagnent de l’argent pour servir leurs membres. À l’UADC, tu apprends à en écrire le projet, à convaincre un financeur et à prouver que cela a servi.', programme_resume='Gestion de projet et économie sociale, puis dossiers de financement et mesure d’impact.', competences_visees='- Rédiger une demande de financement
- Suivre des activités sur le terrain
- Évaluer les effets d’un projet', conseil='Un bon dossier raconte une histoire avec des preuves. Entraîne-toi à écrire court.', debouches='Pour qui ? Tu rassembles les bonnes volontés et tu les fais avancer.
Le secteur qui recrute le plus : les entreprises publiques, privées et les ONG ayant des projets à dimension sociale.
### Chef de projets des entreprises publiques, privées et des ONG
Conduire un projet utile à la société, pour une ONG, une entreprise ou l’État.
### Gestionnaire et superviseur de projets
Répartir les tâches, tenir les délais et raconter honnêtement ce qui a marché.
### Analyste et évaluateur de projets
Répondre à une question simple : ce projet a-t-il vraiment aidé quelqu’un ?
### Consultant free-lance ou entrepreneur
Lancer ta propre structure utile aux autres, ou conseiller ceux qui en montent une.
### Évoluer dans sa carrière
Directeur de projets, ou expert en économie sociale et solidaire pour une organisation internationale.
### Poursuivre ses études
Master en Gestion de Projets, ou en Économie Sociale et Solidaire.' where slug='entreprenariat-et-gestion-des-projets-de-leconomie-sociale';
update public.filieres set accroche='Gérer une coopérative où chaque voix compte.', description='Dans une coopérative, le plus gros producteur vote autant que le plus petit. C’est beau, et c’est difficile à gérer. À l’UADC, tu apprends à tenir les comptes, à préparer les assemblées et à garder la confiance.', programme_resume='Économie coopérative et gestion associative, puis gouvernance partagée et financement collectif.', competences_visees='- Animer une assemblée générale
- Tenir des comptes transparents
- Rédiger des statuts', conseil='Observe une tontine qui marche : règles claires, confiance, sanctions. Tu as déjà un modèle sous les yeux.', debouches='Pour qui ? Tu sais faire parler ceux qui n’osent pas.
Le secteur qui recrute le plus : les coopératives et fédérations, ainsi que les ONG travaillant sur le développement communautaire.
### Gestionnaire d’entreprises coopératives
Diriger une entreprise qui appartient à ses membres, et leur rendre des comptes.
### Dirigeants des Unions et Fédérations des Coopératives
Faire avancer ensemble plusieurs coopératives réunies en union, et parler en leur nom.
### Chargé de projet/programme
Suivre un projet qui aide des coopératives à naître ou à se renforcer.
### Animateur/facilitateur communautaire
Aider un groupe de femmes, de pêcheurs ou d’artisans à s’organiser : règles, caisse, réunions.
### Évoluer dans sa carrière
Directeur d’une fédération de coopératives, ou expert en économie coopérative.
### Poursuivre ses études
Master en Économie Sociale et Solidaire, ou en Gestion des Coopératives.' where slug='economie-et-gestion-des-organisations-cooperatives-et-associatives';
update public.filieres set accroche='Contrôler et faire vivre les caisses de microcrédit.', description='Quand une caisse locale ferme, ce sont des économies de toute une vie qui disparaissent. À l’UADC, tu apprends le microcrédit, et surtout la surveillance : règles, audit, gestion saine.', programme_resume='Finance et microfinance, puis analyse du risque et réglementation des institutions.', competences_visees='- Inspecter une caisse
- Repérer un prêt dangereux
- Former les gérants d’une caisse villageoise', conseil='L’ENEAM forme plutôt au contact avec le client. Ici, l’accent est mis sur le contrôle.', debouches='Pour qui ? Tu veux que l’épargne des petits soit protégée comme celle des grands.
Le secteur qui recrute le plus : les institutions de microfinance (IMF), très présentes dans tout le pays.
### Inspecteurs des Finances, option Micro Finance
Contrôler pour l’État les caisses qui prêtent aux petits commerçants.
### Agent des Systèmes Financiers Décentralisés (SFD)
Tenir le guichet et les dossiers d’une caisse de microcrédit. On les appelle aussi SFD.
### Animateur/Facilitateur Communautaire
Aller de marché en marché expliquer l’épargne et le crédit à des personnes qui n’ont jamais eu de compte.
### Gestionnaire des caisses communautaires
Gérer la caisse d’épargne d’un village, où tout le monde se connaît.
### Chef cabinets d’Audit financier
Contrôler les comptes d’une caisse de crédit et vérifier que l’argent prêté existe bien.
### Évoluer dans sa carrière
Directeur régional d’une IMF, ou expert en régulation de la microfinance.
### Poursuivre ses études
Master en Microfinance, ou en Régulation des Institutions Financières.' where slug='micro-finance';
update public.filieres set accroche='Quelques pièces par mois pour se soigner sans se ruiner.', description='Une hospitalisation peut endetter une famille pour des années. Si tout le village cotise un peu, personne ne coule. L’UADC t’apprend à créer et à gérer ces mutuelles de santé.', programme_resume='Gestion des mutuelles et microfinance sociale, puis accompagnement des communautés et dispositifs de couverture santé.', competences_visees='- Calculer une cotisation juste
- Convaincre un village de cotiser
- Négocier avec un centre de santé', conseil='Le plus dur est d’expliquer pourquoi payer quand on n’est pas malade. Trouve ta réponse.', debouches='Pour qui ? La solidarité te paraît une affaire d’organisation autant que de cœur.
Le secteur qui recrute le plus : les mutuelles de santé et les programmes de couverture sanitaire universelle.
### Inspecteurs d’Action Sanitaire
Contrôler que les mutuelles de santé remboursent bien leurs membres et gardent des comptes clairs.
### Agent d’Agences pour le Renforcement du Capital Humain
Aider les familles pauvres à profiter des programmes publics de santé et d’école.
### Facilitateur communautaire d’accès aux soins de santé
Passer de maison en maison expliquer comment cotiser un peu pour être soigné sans s’endetter.
### Gérant de mutuelles de santé
Diriger une mutuelle : collecter les cotisations et payer les soins des membres.
### Évoluer dans sa carrière
Responsable régional de programme de couverture santé, ou expert en micro-assurance santé pour une organisation internationale.
### Poursuivre ses études
Master en Économie de la Santé, ou en Protection Sociale.' where slug='gestion-des-structures-de-micro-assurance-sante';
update public.filieres set accroche='Aider les communes à prendre leur avenir en main.', description='Depuis la décentralisation, la mairie décide de beaucoup de choses, mais manque souvent de bras formés. À l’UADC, tu apprends comment fonctionne une commune et comment y associer les habitants.', programme_resume='Gouvernance locale et économie du territoire, puis projets décentralisés et méthodes participatives.', competences_visees='- Préparer un plan de développement communal
- Organiser une consultation d’habitants
- Épauler un service technique', conseil='Demande un stage dans ta propre commune. Tu connais déjà ses problèmes et ses gens.', debouches='Pour qui ? Tu crois qu’une bonne décision se prend avec ceux qui la vivront.
Le secteur qui recrute le plus : les collectivités locales, en plein renforcement de leurs capacités depuis la décentralisation.
### Inspecteurs du développement local et de décentralisation
Vérifier que les communes appliquent bien les règles, et les aider quand ce n’est pas le cas.
### Agent des collectivités locales (Secrétaires Généraux, régisseurs)
Travailler à la mairie : dossiers des habitants, budget, réunions du conseil.
### Chefs services techniques
Suivre les travaux de la commune, de la salle de classe au forage.
### Responsables des Projets de développement local
Mener à bien la construction d’un marché, d’un puits ou d’une maternité avec la commune.
### Agent des Projets de développement décentralisées
Suivre l’argent et les travaux d’un projet payé par un partenaire étranger.
### Évoluer dans sa carrière
Secrétaire général d’une mairie, ou expert en développement local pour une organisation internationale.
### Poursuivre ses études
Master en Développement Local, ou en Gestion des Collectivités Territoriales.' where slug='developpement-local-et-decentralisation';
update public.filieres set accroche='Donner les mêmes chances aux femmes et aux hommes.', description='Un projet offre des charrues, mais seuls les hommes possèdent la terre : la moitié du village est oubliée. L’approche genre évite cette erreur. À l’UADC, tu apprends à la repérer et à la corriger.', programme_resume='Études de genre et développement communautaire, puis intégration du genre dans les projets et les politiques.', competences_visees='- Voir qui un projet laisse de côté
- Animer une discussion délicate
- Soutenir un groupe de femmes entrepreneures', conseil='La filière est ouverte à tous. Les hommes qui s’y engagent sont utiles, surtout pour parler aux autres hommes.', debouches='Pour qui ? Les « c’est comme ça » ne t’ont jamais suffi.
Le secteur qui recrute le plus : les ONG et projets de développement, où l’intégration du genre est désormais une exigence quasi systématique des bailleurs.
### Motivateur/leadership genre
Encourager des femmes à prendre la parole et des responsabilités dans leur village.
### Animateur communautaire genre
Parler d’égalité entre filles et garçons, dans les écoles comme sous l’arbre à palabres.
### Agent des Projets de développement décentralisées
Vérifier qu’un projet local sert autant les femmes que les hommes.
### Responsable de Projets de développement
Diriger un projet dont l’égalité est l’un des buts. Beaucoup de financeurs l’exigent aujourd’hui.
### Évoluer dans sa carrière
Expert genre pour une organisation internationale, ou responsable de programme sur l’autonomisation des femmes.
### Poursuivre ses études
Master en Études de Genre, ou en Développement et Inclusion Sociale.' where slug='genre-et-developpement';
update public.filieres set accroche='L’agriculture par la pratique, pour travailler vite.', description='Moins d’amphi, plus de champ. À l’IUEP, tu apprends en faisant : semer, élever, réparer, gérer. L’objectif est clair, être utile dans une exploitation dès la sortie.', programme_resume='Culture agricole générale, cultures, élevage et sciences appliquées, puis longue pratique en exploitation et gestion au jour le jour.', competences_visees='- Mener plusieurs cultures
- S’occuper d’un élevage
- Gérer une journée de ferme', conseil='C’est un concours. Parle de ce que tu as déjà fait aux champs, même en famille.', debouches='Pour qui ? Tu apprends mieux avec tes mains qu’avec un cahier.
Le secteur qui recrute le plus : les exploitations agricoles et structures d’appui à l’agriculture, à la recherche de profils immédiatement opérationnels.
### Métiers de l’agriculture (polyvalence de terrain)
Savoir un peu tout faire dans une ferme : semer, élever, vendre. Pratique quand on veut s’installer.
### Entrepreneuriat agricole
Cultiver ou élever à ton compte dès la sortie de la formation.
### Technicien polyvalent en exploitation agricole
Seconder le propriétaire d’une ferme au quotidien, du planning des ouvriers à l’état des clôtures.
### Évoluer dans sa carrière
Responsable technique d’une exploitation, ou entrepreneur agricole reconnu.
### Poursuivre ses études
Possibilité de poursuivre vers une licence agronomique classique (FSA, FA) pour approfondir un domaine de spécialisation, ou intégrer directement le monde professionnel.' where slug='metiers-de-lagriculture';
update public.filieres set accroche='Un parcours pro en agriculture, avec l’appui aux producteurs.', description='Trois ans pour devenir opérationnel, sans année de plus. Cette formation de l’IUEP mise sur les travaux pratiques, et sur l’accompagnement de groupements : tu apprends à produire et à aider les autres à mieux le faire.', programme_resume='Culture agricole, végétal, animal et sciences utiles à la ferme, puis exploitation et groupements, avec un stage prolongé.', competences_visees='- Produire en équipe
- Accompagner un groupement
- S’adapter à n’importe quelle ferme', conseil='Le guide présente deux entrées sous ce nom. Demande à l’IUEP laquelle est ouverte cette année.', debouches='Pour qui ? Tu veux un métier de la terre et travailler avec d’autres producteurs.
Le secteur qui recrute le plus : les exploitations agricoles et les structures d’appui à l’agriculture, à la recherche de profils immédiatement opérationnels.
### Métiers de l’agriculture (polyvalence de terrain)
Passer de la production au conseil selon les saisons et les besoins du village.
### Entrepreneuriat agricole
Monter ta ferme petit à petit : une parcelle d’abord, un poulailler ensuite.
### Technicien polyvalent en exploitation agricole
Être celui ou celle que l’on appelle quand une pompe lâche, qu’une bête est malade ou qu’une parcelle jaunit.
### Conseiller technique auprès de coopératives agricoles
Passer d’un groupement à l’autre avec des conseils simples et utilisables le jour même.
### Évoluer dans sa carrière
Responsable technique d’une exploitation, ou entrepreneur agricole reconnu.
### Poursuivre ses études
Possibilité de poursuivre vers une licence agronomique classique (FSA, FA) pour approfondir un domaine de spécialisation, ou intégrer directement le monde professionnel.' where slug='metiers-de-lagriculture-2';
update public.filieres set accroche='Devenir vétérinaire, à Dakar.', description='L’EISMV réunit des étudiants de nombreux pays d’Afrique autour des animaux. Le Bénin y a des places réservées. Le parcours est long et très sélectif, et il se fait loin de la maison.', programme_resume='Études vétérinaires suivant le règlement de l’école sénégalaise. Durée et cours sont à confirmer auprès d’elle.', competences_visees='- Diagnostiquer un animal qui ne peut pas parler
- Opérer et vacciner
- Garantir des aliments d’origine animale sûrs', conseil='Calcule le coût de la vie à Dakar et vérifie ce que la bourse couvre avant de t’engager.', debouches='Pour qui ? Tu veux soigner les animaux pour de bon, quitte à partir plusieurs années.
Le métier de vétérinaire.
### Médecin vétérinaire
Soigner bêtes de ferme et animaux de compagnie, en clinique ou pour l’État.
### Santé animale et sécurité sanitaire des aliments
Contrôler la viande à l’abattoir ou les produits qui partent à l’étranger.
### Recherche vétérinaire
Étudier les maladies animales, surtout celles qui passent à l’être humain.
### Évoluer dans sa carrière
Vétérinaire de référence, directeur d’une clinique vétérinaire, ou expert en santé animale pour des organisations internationales.
### Poursuivre ses études
Cursus long et intégré directement à l’EISMV ; spécialisations possibles ensuite en santé publique vétérinaire ou en recherche.' where slug='toutes-les-filieres';
update public.filieres set accroche='Étudier l’architecture et l’urbanisme à Lomé.', description='Chez nos voisins togolais, l’EAMAU forme les architectes et les urbanistes de toute la région. On y dessine beaucoup, on y dort parfois peu, et on apprend à construire pour nos climats et nos villes.', programme_resume='Le programme est propre à l’école togolaise : projets de dessin, construction, ville. Elle t’en donnera le contenu exact.', competences_visees='- Concevoir un projet de bâtiment
- Penser un quartier entier
- Présenter une maquette', conseil='L’admission passe par un concours. Exerce-toi au dessin à main levée, pas seulement sur écran.', debouches='Pour qui ? Tu vois un terrain vide et tu imagines déjà ce qui pourrait y vivre.
Les métiers d’architecte et d’urbaniste.
### Architecte
Imaginer un bâtiment, le dessiner et le suivre jusqu’à la remise des clés.
### Urbaniste
Penser une ville qui grandit vite : transports, logements, eau, ombre.
### Bureaux d’études en architecture et urbanisme
Travailler en équipe sur un stade, un hôpital ou un quartier entier.
### Évoluer dans sa carrière
Architecte associé, directeur d’un cabinet d’urbanisme, ou expert en aménagement urbain pour des organisations internationales.
### Poursuivre ses études
Cursus intégré à l’EAMAU ; spécialisations possibles en urbanisme durable ou en architecture patrimoniale.' where slug='toutes-les-filieres-2';
update public.filieres set accroche='Les télécoms, dans une école de référence à Dakar.', description='Fibre, antennes, réseaux mobiles : quelqu’un doit les imaginer et les faire tenir. L’ESMT réunit des étudiants de plusieurs pays pour cela, et réserve des places au Bénin.', programme_resume='Télécommunications et numérique, selon le cursus de l’école sénégalaise. Vérifie avec elle la durée et les spécialités.', competences_visees='- Concevoir un réseau télécom
- Superviser une infrastructure
- Conseiller un opérateur', conseil='Le secteur évolue vite. Choisis ta spécialité en regardant ce que les opérateurs installent aujourd’hui.', debouches='Pour qui ? Les réseaux te passionnent, et étudier avec d’autres nationalités te tente.
Les métiers des télécommunications et du multimédia.
### Ingénieur télécoms
Faire fonctionner et grandir le réseau d’un opérateur, au Bénin ou ailleurs en Afrique.
### Spécialiste multimédia et réseaux
Faire circuler le son, l’image et les données sur un même réseau.
### Consultant en télécommunications
Conseiller une entreprise ou un État sur ses réseaux et leur coût.
### Évoluer dans sa carrière
Directeur technique d’un opérateur télécom, ou expert international en télécommunications.
### Poursuivre ses études
Cursus intégré à l’ESMT ; spécialisations possibles en réseaux, sécurité des télécommunications, ou management des télécoms.' where slug='toutes-les-filieres-3';
update public.filieres set accroche='Se spécialiser en démographie, à Yaoundé.', description='Naissances, migrations, vieillissement : l’IFORD étudie les populations d’Afrique depuis le Cameroun. Le Bénin y dispose de places pour ceux que ces questions passionnent.', programme_resume='Démographie et sciences de la population, selon les règles de l’institut. Le niveau exigé à l’entrée est à vérifier auprès de lui.', competences_visees='- Analyser un recensement
- Projeter une population
- Conseiller une politique publique', conseil='Assure-toi que le bac suffit pour postuler l’année où tu candidates : ces règles peuvent changer.', debouches='Pour qui ? Tu veux comprendre l’Afrique par ses habitants, chiffres à l’appui.
L’expertise démographique appliquée aux politiques publiques.
### Démographe
Étudier combien nous sommes, où nous vivons et comment cela change.
### Expert en planification démographique
Prévoir les besoins de demain en écoles, en soins et en emplois.
### Chercheur en démographie
Faire avancer la connaissance sur les familles, les migrations ou la fécondité.
### Évoluer dans sa carrière
Expert senior en démographie pour une organisation internationale, ou directeur d’un institut de statistique national.
### Poursuivre ses études
Cursus intégré à l’IFORD ; spécialisations possibles en doctorat sur des thématiques démographiques spécifiques.' where slug='toutes-les-filieres-4';
update public.filieres set accroche='La voie des grandes écoles africaines de statistique.', description='Abidjan, Yaoundé, Dakar : les écoles de statistique y sont réputées et leurs concours redoutés. Le CAPESA aide les écoles africaines du domaine, et des places sont prévues pour des bacheliers béninois.', programme_resume='Mathématiques et statistique appliquée, en lien avec les écoles de la région. Demande précisément quelle école t’accueillerait.', competences_visees='- Résoudre un problème de probabilités
- Analyser de grandes séries de données
- Travailler sous pression de concours', conseil='Procure-toi les annales des concours de statistique. Elles sont le meilleur aperçu du niveau.', debouches='Pour qui ? Tu vises haut en maths, et partir ne t’effraie pas.
L’expertise statistique appliquée à l’économie et aux politiques publiques.
### Statisticien
Produire des chiffres sur lesquels un pays ou une entreprise peut compter.
### Analyste de données économiques
Chercher dans les chiffres ce qui explique une hausse des prix ou une baisse des ventes.
### Chercheur en statistique appliquée
Inventer ou améliorer des méthodes pour tirer du vrai de données imparfaites.
### Évoluer dans sa carrière
Statisticien en chef d’une institution nationale, ou expert international en statistique.
### Poursuivre ses études
Cursus préparatoire ou intégré vers l’ENSEA (Abidjan) ou l’ISSEA (Yaoundé), grandes écoles régionales de statistique.' where slug='toutes-les-filieres-5';
update public.filieres set accroche='Dessiner des objets, des logos et des lieux qui marchent.', description='Le design ne sert pas qu’à faire joli : une bonne chaise se remarque à peine tellement elle est confortable. À Africa Design School, tu testes, tu rates, tu recommences, jusqu’au portfolio qui te ressemble.', programme_resume='Design graphique, produit et espace par projets, puis une spécialité au choix et un projet final, souvent avec une vraie marque.', competences_visees='- Créer une identité visuelle
- Fabriquer un prototype
- Défendre ses choix devant un client', conseil='Les écoles de Sèmè City sont payantes. Demande le tarif exact avant de rêver trop fort.', debouches='Pour qui ? Tu refais dans ta tête les affiches et les emballages mal conçus.
Le secteur qui recrute le plus : les agences de communication et les entreprises qui investissent dans leur identité visuelle.
### Designer graphique
Créer le logo, l’affiche et les couleurs qui font reconnaître une marque.
### Designer produit
Imaginer une chaise, une lampe ou un emballage, beau et facile à fabriquer.
### Designer d’espace
Repenser une boutique, un salon ou une salle d’exposition pour que l’on s’y sente bien.
### Freelance et entrepreneuriat créatif
Travailler à ton compte, avec tes propres clients et tes propres horaires. « Freelance » veut dire indépendant.
### Évoluer dans sa carrière
Directeur artistique, ou fondateur de ton propre studio de design.
### Poursuivre ses études
Master en Design, dans des écoles spécialisées internationales, avec possibilité de double-diplôme selon les partenariats de l’école.' where slug='licence-en-design';
update public.filieres set accroche='Apprendre à coder en faisant des projets, à EPITECH.', description='Peu de cours magistraux, beaucoup de projets. Tu apprends en cherchant, en te trompant et en demandant à ton voisin. Cette méthode plaît beaucoup, ou pas du tout.', programme_resume='Développement, gestion de projets numériques et bases de l’entrepreneuriat, puis spécialité technique et grand projet final.', competences_visees='- Apprendre une technologie en autonomie
- Livrer un projet à plusieurs
- Présenter un prototype', conseil='Si tu as besoin d’un professeur qui guide chaque étape, l’IFRI offre un cadre plus classique.', debouches='Pour qui ? Tu te débrouilles seul avec un tutoriel, et tu finis ce que tu commences.
Le secteur qui recrute le plus : les entreprises tech et startups, un secteur en forte croissance en Afrique de l’Ouest.
### Développeur logiciel
Programmer des applis dans une entreprise ou une start-up.
### Chef de projet numérique
Tenir ensemble l’équipe, le budget et le calendrier d’un projet informatique.
### Entrepreneuriat tech
Fonder ta start-up, c’est-à-dire une jeune entreprise qui teste une idée nouvelle.
### Consultant en transformation digitale
Aider un commerce qui note tout sur papier à passer au numérique.
### Évoluer dans sa carrière
CTO (directeur technique) d’une entreprise, ou fondateur d’une startup tech reconnue.
### Poursuivre ses études
Master en Informatique ou spécialisations proposées par le réseau international EPITECH, avec possibilité de mobilité internationale.' where slug='licence-en-metier-de-linformatique';

update public.ecoles set description='Le CAPESA aide les écoles africaines de statistique et leurs futurs étudiants. Si tu aimes les maths et que tu vises une grande école de statistique du continent, c’est par là que passe la demande. Renseigne-toi bien sur l’école et le pays qui t’accueilleraient.' where slug='centre-dappui-aux-ecoles-africaines-de-statistique-capesa';
update public.ecoles set description='À Lomé, au Togo, l’EAMAU forme des architectes et des urbanistes venus de nombreux pays africains. Le Bénin y a des places réservées chaque année. On y entre par concours, et on y vit loin de la maison, avec des étudiants de partout.' where slug='ecole-africaine-des-metiers-de-larchitecture-et-de-lurbanisme-eamau';
update public.ecoles set description='C’est une grande école d’ingénieurs au Maroc, bâtie sur le modèle des écoles centrales françaises. On y forme des ingénieurs généralistes, à l’aise sur plusieurs sujets. Les places pour le Bénin sont rares et vont à d’excellents bacheliers scientifiques.' where slug='ecole-centrale-de-casablanca';
update public.ecoles set description='L’EISMV, à Dakar, est l’école où plusieurs pays d’Afrique envoient leurs futurs vétérinaires. On y apprend à soigner les animaux et à protéger ceux qui consomment leurs produits. Les études sont longues et suivent un règlement propre à l’école.' where slug='ecole-inter-etats-des-sciences-et-de-medecine-veterinaires-eismv';
update public.ecoles set description='Installée à Dakar, l’ESMT appartient à plusieurs États africains qui l’ont créée ensemble pour former leurs spécialistes des télécoms. Réseaux mobiles, internet, numérique : tout ce qui nous relie s’y étudie.' where slug='ecole-superieure-multinationale-de-telecommunications-esmt';
update public.ecoles set description='Combien serons-nous demain, et où vivrons-nous ? L’IFORD, à Yaoundé au Cameroun, forme ceux qui répondent à ces questions. L’institut accueille des étudiants de toute l’Afrique francophone.' where slug='institut-de-formation-et-de-recherche-demographique-iford';
update public.ecoles set description='Une formation agricole de l’IUEP où l’on passe plus de temps dehors qu’en amphi. Elle s’adresse à ceux qui veulent un métier de la terre en trois ans, sans détour.' where slug='metiers-de-lagriculture';
update public.ecoles set description='Ici, l’IUEP mise sur la pratique et sur le travail avec des groupements de producteurs. Le guide officiel la présente à part de l’autre formation du même nom : demande à l’institut ce qui change entre les deux.' where slug='metiers-de-lagriculture-iuep';
update public.ecoles set description='Une école de création à Sèmè City, où l’on apprend en fabriquant. Logos, objets, espaces : tu passes de l’idée au prototype, tu montres, on te critique, tu améliores.' where slug='africa-design-school';
update public.ecoles set description='EPITECH est connue pour une chose : on y apprend l’informatique par projets, avec peu de cours magistraux. À Sèmè City, elle attire ceux qui aiment chercher par eux-mêmes et travailler en équipe.' where slug='ecole-de-linnovation-et-de-lexpertise-en-informatique-epitech';
update public.ecoles set description='Le CEFORP étudie comment la population grandit et se déplace, pour aider à prévoir routes, écoles et hôpitaux. On y trouve aussi, plus surprenant, une formation au commerce entre pays.' where slug='centre-de-formation-et-de-recherche-en-population-et-planification-regionale-cef';
update public.ecoles set description='Son nom est long, son idée est simple : protéger la nature protège aussi notre santé. Le CIFRED réunit des enseignants de plusieurs facultés autour de l’eau, des déchets et de l’hygiène.' where slug='centre-inter-facultaire-de-formation-et-de-recherche-en-environnement-pour-le-de';
update public.ecoles set description='Musées, palais, objets sacrés, traditions : l’EPA apprend à les conserver et à les faire connaître. C’est l’école de ceux qui veulent que l’histoire du continent reste vivante.' where slug='ecole-du-patrimoine-africain-epa';
update public.ecoles set description='L’ENA prépare aux métiers de l’État : diriger un service, gérer l’argent public, tenir un secrétariat, conserver des archives. Attention, le diplôme ne remplace pas le concours d’entrée dans la fonction publique.' where slug='ecole-nationale-dadministration-ena';
update public.ecoles set description='Banque, assurance, marketing, informatique, transport, statistique : l’ENEAM couvre presque tous les métiers de l’entreprise. C’est l’école de l’UAC qui propose le plus de filières, alors prends le temps de les comparer.' where slug='ecole-nationale-deconomie-appliquee-et-de-management-eneam';
update public.ecoles set description='Micro, caméra, carnet de notes : l’ENSTIC forme les journalistes et les techniciens de l’audiovisuel. Les deux filières se croisent souvent, l’une cherche l’information, l’autre la met en images. Entrée sur concours.' where slug='ecole-nationale-des-sciences-et-techniques-de-la-communication-enstic';
update public.ecoles set description='Une école normale, c’est une école qui forme des professeurs. Celle de Porto-Novo prépare aux langues, au français, à la philosophie et à l’histoire-géographie. Une filière fait exception : l’entrepreneuriat social.' where slug='ecole-normale-superieure-porto-novo-ens';
update public.ecoles set description='« Polytechnique » veut dire plusieurs techniques sous un même toit. À l’EPAC, on construit des bâtiments, on répare des appareils d’hôpital, on prend des images du corps, on fabrique des aliments et on protège l’environnement.' where slug='ecole-polytechnique-dabomey-calavi-epac';
update public.ecoles set description='La FADESP est l’adresse des futurs avocats, magistrats, juristes et diplomates à Calavi. Le droit y attire énormément de monde : il faut savoir s’organiser et travailler sans attendre qu’on te le demande.' where slug='faculte-de-droit-et-de-science-politique-fadesp';
update public.ecoles set description='Près de Porto-Novo, cette faculté évite à beaucoup d’étudiants de l’Ouémé et du Plateau d’aller jusqu’à Calavi. On y étudie les territoires, les sociétés et l’anglais.' where slug='faculte-des-lettres-arts-et-sciences-humaines-adjarra-flash-adjarra';
update public.ecoles set description='À la FLLAC, on vit entouré de langues : anglais, allemand, espagnol, français. On y apprend à écrire, à traduire et à communiquer, dans plusieurs cultures à la fois.' where slug='faculte-des-lettres-arts-langues-et-communications-fllac';
update public.ecoles set description='Comment nourrir le pays sans épuiser la terre ? La FSA de Calavi travaille sur cette question par tous les bouts : plantes, animaux, forêts, machines, alimentation, entreprise.' where slug='faculte-des-sciences-agronomiques-fsa';
update public.ecoles set description='C’est ici que se forment médecins, pharmaciens et kinésithérapeutes à l’UAC. La FSS prépare aussi à des métiers de santé moins connus : laboratoire, nutrition, assistance sociale.' where slug='faculte-des-sciences-de-la-sante-fss';
update public.ecoles set description='La FASEG de Calavi part d’une base commune en économie, puis mène vers les comptes et l’audit ou vers les modèles mathématiques. Un bon choix si tu veux comprendre comment circule l’argent.' where slug='faculte-des-sciences-economiques-et-de-gestion-faseg';
update public.ecoles set description='Au centre de cette faculté, il y a l’être humain : ce qu’il pense, comment il apprend, où il vit, ce que ses ancêtres ont laissé. Sept filières, de la psychologie à l’archéologie.' where slug='faculte-des-sciences-humaines-et-sociales-fashs-calavi';
update public.ecoles set description='La FAST de Calavi est la maison des sciences : maths, physique, chimie, biologie, énergie. On y reste souvent jusqu’au master, ou on s’en sert de tremplin vers l’enseignement ou une école d’ingénieurs.' where slug='faculte-des-sciences-techniques-fast';
update public.ecoles set description='Acheter, vendre et transporter d’un pays à l’autre : HERCI ne fait que ça, et c’est sa force. Le port de Cotonou lui sert d’exemple grandeur nature.' where slug='haute-ecole-regionale-de-commerce-international-herci';
update public.ecoles set description='C’est le lieu où l’on apprend le chinois à l’UAC, pour travailler avec des entreprises ou pour l’enseigner. On y découvre aussi la culture qui va avec, de l’écriture aux fêtes.' where slug='institut-confucius';
update public.ecoles set description='L’IFRI est l’institut d’informatique de l’UAC. Tous les étudiants partagent d’abord les mêmes bases, puis chacun suit sa spécialité : logiciels, sites et vidéo, intelligence artificielle, objets connectés ou sécurité.' where slug='institut-de-formation-et-de-recherche-en-informatique-ifri';
update public.ecoles set description='L’ILACI enseigne la langue arabe et l’histoire du monde musulman comme on étudie n’importe quelle langue ou civilisation à l’université. On peut y venir par curiosité, pas seulement par foi.' where slug='institut-de-langue-arabe-et-culture-islamique-ilaci';
update public.ecoles set description='L’IMSP accueille des passionnés de maths et de physique prêts à travailler dur. Ses classes préparatoires durent deux ans et visent les grandes écoles d’ingénieurs.' where slug='institut-de-mathematiques-et-de-sciences-physiques-imsp';
update public.ecoles set description='Où construire, comment garder un quartier propre, que faire quand la mer avance ? L’IGATE forme des gens capables de répondre, carte en main, aux côtés des communes.' where slug='institut-du-cadre-de-vie-igate';
update public.ecoles set description='Le sport est partout à l’INJEPS, mais il mène à des métiers très différents : professeur, entraîneur, animateur, formateur d’adultes, organisateur de loisirs.' where slug='institut-national-de-la-jeunesse-de-leducation-physique-et-sportive-injeps';
update public.ecoles set description='Tout un institut pour une seule ressource, la plus précieuse. À l’INE, on cherche l’eau, on la mesure, on la nettoie, on la partage, et on se prépare quand elle déborde ou quand elle manque.' where slug='institut-national-de-leau-ine';
update public.ecoles set description='Scène, atelier, studio, plateau de tournage : l’INMAAC forme les artistes, et aussi ceux qui organisent leur travail. On y arrive avec une passion, on y ajoute une technique.' where slug='institut-national-des-metiers-darts-darcheologie-et-de-la-culture-inmaac';
update public.ecoles set description='L’INMeS forme les infirmiers et les sages-femmes. La théorie y passe vite à l’hôpital, car les stages prennent une grande place. Il faut réussir un concours pour y entrer.' where slug='institut-national-medico-sanitaire-inmes';
update public.ecoles set description='À l’IRSP, on ne soigne pas une personne, on protège une population. Vaccination, hygiène, suivi des maladies : l’institut travaille sur ce qui évite d’arriver à l’hôpital.' where slug='institut-regional-de-sante-publique-irsp';
update public.ecoles set description='UFR veut dire « unité de formation et de recherche » : c’est un autre nom pour une petite faculté. Celle-ci s’intéresse aux communes et à l’égalité entre les femmes et les hommes.' where slug='ufr-developpement-ufr-gd';
update public.ecoles set description='Peut-on faire tourner une activité sans que quelqu’un s’enrichisse seul ? Cette unité de l’UADC répond oui, et montre comment monter des projets qui profitent à tout un groupe.' where slug='ufr-economie-et-gestion-cooperatives-ufr-egc';
update public.ecoles set description='Petits crédits, caisses villageoises, mutuelles de santé, coopératives : cette unité de l’UADC s’occupe de l’argent quand il est mis en commun ou prêté en petites sommes.' where slug='ufr-financement-et-micro-financement-ufr-fmf';
update public.ecoles set description='« Agrobusiness », c’est le commerce autour de l’agriculture. L’EAPA apprend moins à cultiver qu’à financer, gérer et vendre ce que la terre produit.' where slug='ecole-dagrobusiness-et-de-politiques-agricoles-eapa';
update public.ecoles set description='L’aquaculture, c’est l’élevage dans l’eau. L’EAq y consacre toute son énergie : poissons, crevettes, coquillages, et les bassins où ils grandissent.' where slug='ecole-daquaculture-eaq';
update public.ecoles set description='Planter, protéger, exploiter sans détruire : l’EForT forme les gardiens des forêts. On y apprend aussi à suivre la faune et à utiliser des drones.' where slug='ecole-de-foresterie-tropicale-efort';
update public.ecoles set description='L’EGR équipe les campagnes. Une filière s’occupe des machines, une autre de l’électricité, la troisième des pistes et de l’eau.' where slug='ecole-de-genie-rural-egr';
update public.ecoles set description='Avant le champ, il y a la graine. L’EGPVS est l’école de ceux qui produisent des semences sûres et cultivent avec méthode.' where slug='ecole-de-gestion-et-de-production-vegetale-et-semenciere-egpvs';
update public.ecoles set description='Volailles, bœufs, chèvres, lapins : à l’EGESE, on apprend à mener un élevage du matin au soir, avec la santé des animaux comme priorité.' where slug='ecole-de-gestion-et-dexploitation-des-systemes-delevage-egese';
update public.ecoles set description='« Vulgariser », c’est rendre un savoir accessible à tous. L’ESRVA forme des personnes capables de l’apporter aux producteurs, et surtout de les écouter d’abord.' where slug='ecole-de-sociologie-rurale-et-de-vulgarisation-agricole-esrva';
update public.ecoles set description='Que devient la récolte après le champ ? À l’ESTCTPA, on la transforme, on l’emballe et on la conserve, pour vendre mieux et gaspiller moins.' where slug='ecole-des-sciences-et-techniques-de-conservation-et-transformation-des-produits-';
update public.ecoles set description='Potagers, vergers, fleurs et jardins publics : l’EHAEV cultive l’utile et le beau. On y passe beaucoup de temps les mains dans la terre.' where slug='ecole-dhorticulture-et-damenagement-des-espaces-verts-ehaev';
update public.ecoles set description='Chantiers, engins, chambres froides : l’ENSGEP forme des techniciens qui aiment le concret et n’ont pas peur de se salir. Trois filières, trois ateliers très différents.' where slug='ecole-nationale-superieure-de-genie-energetique-et-procedes-ensgep';
update public.ecoles set description='À l’ENSBBA, le vivant devient un outil. Des cellules, des plantes ou des microbes servent à créer des tests, des médicaments et des aliments. On y porte la blouse presque tous les jours.' where slug='ecole-nationale-superieure-des-biosciences-et-biotechnologies-appliquees-ensbba';
update public.ecoles set description='Routes, bâtiments, réseaux d’eau : les travaux publics, c’est tout ce que l’on construit pour la collectivité. L’ENSTP apprend à les mesurer, à les dessiner et à les suivre.' where slug='ecole-nationale-superieure-des-travaux-publics-enstp';
update public.ecoles set description='L’ENSET forme les professeurs des lycées techniques et agricoles. Tu y apprends un vrai métier manuel ou de bureau, puis la façon de l’enseigner. Quatorze spécialités, toutes sur concours.' where slug='ecole-normale-superieure-de-lenseignement-technique-enset';
update public.ecoles set description='Au nord du pays, cette école prépare les professeurs de maths, de physique-chimie et de SVT dont les collèges et lycées ont grand besoin.' where slug='ecole-normale-superieure-de-natitingou-ens-nati';
update public.ecoles set description='Pour étudier les maths, l’informatique ou la physique-chimie sans quitter le Nord, c’est l’adresse à connaître. Les études y sont générales et laissent plusieurs suites possibles.' where slug='faculte-des-sciences-et-techniques-de-natitingou-fast-natitingou';
update public.ecoles set description='L’INSTI fait tourner l’industrie : électricité, mécanique, froid, énergie, chantier, maintenance. Ses étudiants deviennent des techniciens qui interviennent sur le terrain, pas des enseignants.' where slug='institut-national-superieur-de-technologie-industrielle-insti';
update public.ecoles set description='À l’INSPEI, on ne vient pas chercher un diplôme final mais un niveau. Deux années de maths et de sciences intensives ouvrent ensuite la porte des écoles d’ingénieurs.' where slug='institut-national-superieur-des-classes-preparatoires-aux-etudes-dingenieurs-ins';
update public.ecoles set description='L’ENATSE forme les vigies de la santé à Parakou : ceux qui remarquent une maladie qui se propage et préviennent avant tout le monde.' where slug='ecole-nationale-de-formation-des-techniciens-superieurs-en-sante-publique-et-sur';
update public.ecoles set description='Des chiffres pour décider : voilà le travail de l’ENSPD. Une filière apprend à les produire, l’autre à vérifier que les projets donnent vraiment des résultats.' where slug='ecole-nationale-de-statistique-de-planification-et-de-demographie-enspd';
update public.ecoles set description='La faculté d’agronomie de Parakou connaît les terres du Nord : coton, céréales, grands troupeaux, sols fragiles. Elle forme ceux qui veulent y travailler, et souvent y rester.' where slug='faculte-dagronomie-fa';
update public.ecoles set description='Tu veux faire du droit sans partir à Calavi ? La FDSP de Parakou te laisse choisir dès le départ entre les affaires des particuliers, celles de l’État et la politique internationale.' where slug='faculte-de-droit-et-sciences-politiques-fdsp';
update public.ecoles set description='Cette faculté forme des médecins à Parakou, avec l’espoir que beaucoup s’installeront dans le Nord, où il en manque. Les études y sont aussi longues qu’à Cotonou.' where slug='faculte-de-medecine-fm';
update public.ecoles set description='Sept façons d’étudier l’argent : celui des paysans, des mairies, des entreprises, des pays voisins. La FASEG de Parakou garde toujours un œil sur l’économie du Nord.' where slug='faculte-de-sciences-economiques-et-de-gestion-faseg';
update public.ecoles set description='Langues, littérature, géographie, société : la FLASH de Parakou étudie ce que les gens disent, écrivent et vivent. L’enseignement est le débouché le plus fréquent.' where slug='faculte-des-lettres-arts-et-sciences-humaines-flash';
update public.ecoles set description='À Parakou, l’IFSIO prépare des infirmiers et des sages-femmes capables de travailler avec peu de moyens, y compris loin des grandes villes. L’entrée se fait par concours.' where slug='institut-de-formation-en-soins-infirmiers-et-obstetricaux-ifsio';
update public.ecoles set description='Un IUT forme à des métiers précis plutôt qu’à la recherche. Celui de Parakou prépare aux métiers de l’entreprise : vendre, compter, transporter, recruter, programmer.' where slug='institut-universitaire-de-technologie-iut';
commit;
