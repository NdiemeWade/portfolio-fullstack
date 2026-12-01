-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- À exécuter dans l'éditeur SQL de Supabase.

begin;

alter table public.experiences
  add column if not exists github_url text,
  add column if not exists project_id text,
  add column if not exists publications jsonb;

-- Hackathon remporté : « La végétalisation du futur »
insert into public.experiences (id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies)
select id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d01",
  "display_order": 2,
  "title": "Hackathon remporté : « La végétalisation du futur »",
  "company": "Shifters / The Shift Project",
  "location": "",
  "period": "",
  "type": "HACKATHON",
  "apercu": "Projet primé : utiliser la donnée pour agir sur le changement climatique en milieu urbain.",
  "responsabilites": [
    "Utilisation de la donnée sur les îlots de chaleur, l’artificialisation des sols et la pollution de l’air",
    "Proposition d’une solution fondée sur l’analyse de données pour appuyer des décisions urbaines concrètes"
  ],
  "realisations_cles": [],
  "ce_que_j_ai_appris": [],
  "technologies": [
    "Analyse de données"
  ]
}$json$::jsonb)
on conflict (id) do nothing;
-- Membre d’Elles Bougent
insert into public.experiences (id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies)
select id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d02",
  "display_order": 3,
  "title": "Membre d’Elles Bougent",
  "company": "Elles Bougent",
  "location": "",
  "period": "",
  "type": "LEADERSHIP",
  "apercu": "Membre engagée pour la promotion des femmes dans les métiers Tech.",
  "responsabilites": [],
  "realisations_cles": [],
  "ce_que_j_ai_appris": [],
  "technologies": []
}$json$::jsonb)
on conflict (id) do nothing;
-- Interviews autour des femmes dans la Tech
insert into public.experiences (id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies)
select id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d03",
  "display_order": 6,
  "title": "Interviews autour des femmes dans la Tech",
  "company": "",
  "location": "",
  "period": "",
  "type": "LEADERSHIP",
  "apercu": "Participation à des échanges et témoignages.",
  "responsabilites": [],
  "realisations_cles": [],
  "ce_que_j_ai_appris": [],
  "technologies": []
}$json$::jsonb)
on conflict (id) do nothing;
-- Forums d’orientation : Oriaction
insert into public.experiences (id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies)
select id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d04",
  "display_order": 4,
  "title": "Forums d’orientation : Oriaction",
  "company": "Oriaction · représentation d’Epitech",
  "location": "",
  "period": "",
  "type": "LEADERSHIP",
  "apercu": "Lors de forums d’orientation, notamment Oriaction, j’ai représenté Epitech et présenté mon parcours.\n\nCes rendez-vous sont un moment concret de transmission : écouter les questions de personnes qui cherchent leur voie, expliquer simplement la formation et partager ce que je vis en tant qu’étudiante. J’y ai développé ma capacité à communiquer avec des interlocuteurs très différents et à adapter mes réponses à chacun.",
  "responsabilites": [
    "Représentation d’Epitech lors de forums d’orientation",
    "Présentation de la formation et de mon parcours",
    "Échanges avec les personnes en recherche d’orientation"
  ],
  "realisations_cles": [],
  "ce_que_j_ai_appris": [
    "Expliquer simplement une formation technique",
    "Écouter un besoin avant de répondre",
    "Communiquer avec des interlocuteurs variés"
  ],
  "technologies": [
    "Prise de parole",
    "Orientation",
    "Communication"
  ]
}$json$::jsonb)
on conflict (id) do nothing;

update public.experiences as e set
  github_url = new.github_url,
  project_id = new.project_id,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  realisations_cles = new.realisations_cles,
  technologies = new.technologies,
  period = new.period,
  certificate_url = new.certificate_url
from jsonb_populate_record(null::public.experiences, $json${
  "id": "bf2ace8f-c670-49fb-af82-a8aea7aabd28",
  "github_url": "https://github.com/NdiemeWade/gestion-consignation",
  "project_id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b08",
  "apercu": "Stage d’immersion professionnelle d’un mois au sein du département informatique de LAS (Limak-AIBD-Summa), à l’Aéroport International Blaise Diagne. J’y ai participé au développement d’une application métier de gestion de consignation au sein du service IT, avec une contribution au backend en Node.js et au frontend en Angular. Cette expérience m’a permis de découvrir concrètement le fonctionnement d’un environnement informatique professionnel et aéroportuaire, à travers l’observation des infrastructures IT, des salles serveurs, des équipements télécoms et réseaux ainsi que des systèmes de vidéosurveillance. J’ai également participé à des travaux liés aux bases de données en collaboration avec une autre stagiaire et découvert les exigences particulières liées à la sécurité et à la sûreté dans un environnement aéroportuaire. Cette expérience m’a permis de confronter mes connaissances en informatique à un contexte professionnel réel, de développer ma compréhension des infrastructures informatiques et de renforcer mes compétences professionnelles et relationnelles.",
  "responsabilites": [
    "Participation au développement d’une application métier de gestion de consignation au sein du service IT.",
    "Contribution au développement backend avec Node.js et frontend avec Angular.",
    "Manipulation de données et requêtes SQL sur MySQL via phpMyAdmin.",
    "Intégration au sein du département informatique de LAS et découverte de son fonctionnement dans un environnement professionnel.",
    "Participation à des travaux liés aux bases de données en collaboration avec une autre stagiaire.",
    "Découverte et observation des infrastructures informatiques mises en œuvre dans un environnement aéroportuaire.",
    "Visite des salles serveurs afin de découvrir l’organisation et les équipements composant une infrastructure informatique professionnelle.",
    "Découverte des équipements liés aux réseaux et aux télécommunications utilisés dans l’environnement de l’aéroport.",
    "Observation et découverte des systèmes de vidéosurveillance présents dans l’environnement aéroportuaire.",
    "Découverte des interactions entre les différentes composantes d’une infrastructure informatique : serveurs, réseaux, télécommunications, données et systèmes de surveillance.",
    "Participation à une formation et sensibilisation aux enjeux de sûreté propres à l’environnement aéroportuaire.",
    "Adaptation aux règles, aux contraintes et au fonctionnement d’un environnement professionnel spécifique.",
    "Collaboration avec d’autres stagiaires et échanges avec différents professionnels du département informatique."
  ],
  "realisations_cles": [
    "Contribution à l’application de gestion de consignation (Node.js, Angular, MySQL).",
    "Contribution à un travail autour des bases de données réalisé en collaboration avec une autre stagiaire.",
    "Mise en pratique de connaissances informatiques dans un contexte professionnel réel.",
    "Découverte concrète de l’organisation d’une infrastructure informatique au sein d’un aéroport international.",
    "Découverte des salles serveurs et des équipements informatiques, réseaux et télécoms présents sur le site.",
    "Observation des systèmes de vidéosurveillance et de leur place dans l’environnement technologique de l’aéroport.",
    "Immersion dans un environnement professionnel soumis à des exigences particulières en matière de sécurité et de sûreté.",
    "Développement de ma compréhension du fonctionnement global d’un département informatique au-delà du seul développement logiciel.",
    "Participation à une expérience de travail en équipe avec d’autres stagiaires et échanges avec des professionnels du secteur informatique."
  ],
  "technologies": [
    "Node.js",
    "Angular",
    "MySQL",
    "Bases de données",
    "API",
    "PHPMyAdmin",
    "Infrastructures informatiques",
    "Serveurs",
    "Postman",
    "Github",
    "SQL"
  ],
  "period": "16 juin – 15 juillet 2026",
  "certificate_url": "/documents/attestation-stage.jpg"
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  location = new.location,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  period = new.period,
  company = new.company,
  publications = new.publications
from jsonb_populate_record(null::public.experiences, $json${
  "id": "c1913f8d-1ed9-4081-ac56-b2a84d184bb6",
  "display_order": 6,
  "location": "Cotonou, Bénin",
  "apercu": "Lors de la Learning Expedition au Bénin avec Epitech Afrique, j’ai pris la parole aux côtés d’une autre étudiante pour partager notre vision de l’avenir de la tech dans le pays : une véritable opportunité de développement, d’innovation et d’emploi pour la jeunesse, avec des défis à relever en matière d’infrastructures et de connectivité.\n\nJ’ai notamment visité l’ASIN (Agence des Systèmes d’Information et du Numérique) et l’Open Park de Sèmè City, deux lieux qui montrent concrètement la dynamique d’innovation du pays.\n\nCette expérience a été bien plus qu’un voyage : elle m’a permis de découvrir une autre réalité de la tech, de casser certains préjugés et de rencontrer des personnes inspirantes. Originaire du Sénégal, pays de la teranga, j’y ai surtout retrouvé la place essentielle de l’humain : prendre le temps, écouter vraiment, créer des échanges sincères.",
  "responsabilites": [
    "Prise de parole sur l’avenir de la tech au Bénin, aux côtés d’une autre étudiante",
    "Visite de l’ASIN et de l’Open Park de Sèmè City",
    "Immersion au cœur des hubs technologiques",
    "Rencontres avec des professionnels et entrepreneurs du secteur tech",
    "Étude de cas sur la transformation numérique",
    "Observation des infrastructures numériques locales"
  ],
  "ce_que_j_ai_appris": [
    "L’avenir de la tech en Afrique se construira avec les talents locaux, leur engagement et leur détermination",
    "Dans la tech comme dans les études ou le travail, tout tourne autour de l’humain",
    "L’importance d’adapter les solutions logicielles aux contextes locaux",
    "La force du réseau international"
  ],
  "period": "Février 2026",
  "company": "Epitech Afrique · Learning Expedition",
  "publications": [
    {
      "title": "Ma prise de parole sur l’avenir de la tech au Bénin (avril 2026)",
      "url": "https://lnkd.in/p/e6a3H5q4"
    },
    {
      "title": "Retour sur la Learning Expedition (avril 2026)",
      "url": "https://lnkd.in/p/enQhZX4u"
    },
    {
      "title": "La place de l’humain (avril 2026)",
      "url": "https://lnkd.in/p/exAc_Ziq"
    },
    {
      "title": "Republication : une semaine à Cotonou, racontée par une directrice pédagogique d’Epitech (avril 2026)",
      "url": "https://lnkd.in/p/ejx2u3-v"
    },
    {
      "title": "Republication : le retour d’Epitech International sur l’expédition (avril 2026)",
      "url": "https://lnkd.in/p/eDEGkuBR"
    },
    {
      "title": "La vidéo de la Learning Expedition (YouTube)",
      "url": "https://youtu.be/-2PUw8zTPGE"
    }
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris
from jsonb_populate_record(null::public.experiences, $json${
  "id": "5c10a5ca-534d-4de6-a537-3e59586571f2",
  "display_order": 7,
  "apercu": "Présidente du gouvernement scolaire, j’ai représenté les élèves auprès des équipes pédagogiques et de la direction.\n\nLe rôle demandait d’écouter des attentes différentes, de les porter clairement, puis de transformer les idées en actions : animer les réunions, coordonner les délégués et mener des projets collectifs en gérant les priorités. J’y ai appris à prendre la parole devant des interlocuteurs variés, à résoudre des désaccords et à assumer des responsabilités, des acquis précieux pour le travail en équipe.",
  "responsabilites": [
    "Représentation des élèves auprès des équipes pédagogiques et de la direction",
    "Organisation et animation de réunions, coordination des délégués",
    "Coordination de projets collectifs et gestion des priorités",
    "Organisation d’événements culturels et académiques",
    "Prise de parole en public devant différents interlocuteurs"
  ],
  "ce_que_j_ai_appris": [
    "Le sens des responsabilités, l’écoute active et le leadership inclusif",
    "Défendre une demande avec des arguments clairs",
    "Faire avancer un groupe aux points de vue différents"
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  period = new.period,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  technologies = new.technologies,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  publications = new.publications
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d01",
  "period": "Janvier 2026",
  "apercu": "Hackathon « Data & Climat » organisé à Epitech Nancy avec Les Shifters. L’enjeu : rendre visibles, compréhensibles et comparables les actions environnementales menées par les communes.\n\nAvec mon équipe de quatre, j’ai remporté ce hackathon grâce à Hortus, notre projet qui s’appuie sur la donnée pour aider à végétaliser les villes face au changement climatique.",
  "responsabilites": [
    "Concevoir une plateforme web pour les citoyens en quelques jours",
    "Problèmes visés : îlots de chaleur urbains, artificialisation des sols et pollution de l’air",
    "Solution pensée pour les associations, les urbanistes et les collectivités locales",
    "Stratégie de données de l’équipe : Géoportail, OpenStreetMap, Corine Land Cover, INSEE et data.gouv",
    "Ma contribution : la page de recherche de la maquette web, avec la carte de France"
  ],
  "technologies": [
    "Analyse de données",
    "HTML",
    "CSS",
    "JavaScript"
  ],
  "ce_que_j_ai_appris": [
    "Récupérer et exploiter des données au service d’un projet à impact",
    "Concevoir une interface claire, sobre et accessible",
    "Avancer vite en équipe et présenter une solution à un jury"
  ],
  "publications": [
    {
      "title": "Le hackathon raconté par Epitech Nancy (janvier 2026)",
      "url": "https://lnkd.in/p/enzSakYG"
    }
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  technologies = new.technologies,
  publications = new.publications
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d02",
  "apercu": "Membre d’Elles Bougent, je m’engage pour la mixité dans les métiers scientifiques et technologiques. Ma conviction : la tech n’a pas de genre, et plus ses équipes seront diverses, plus les solutions qu’elles créent seront pertinentes et inclusives.\n\nÉtudiante en informatique tournée vers l’IA et la data, je veux rendre ces parcours visibles : il est plus facile de se projeter dans un métier quand on voit des femmes qui l’exercent ou qui s’y préparent. Si mon témoignage donne à une jeune fille l’envie de se dire « pourquoi pas moi ? », cet engagement aura tout son sens.",
  "responsabilites": [
    "Promouvoir la place des femmes dans les métiers de la Tech",
    "Faire connaître les filières et les métiers du numérique",
    "Encourager les jeunes filles à oser les parcours scientifiques et techniques"
  ],
  "ce_que_j_ai_appris": [
    "Défendre avec des arguments un sujet qui me tient à cœur",
    "Mesurer l’importance des exemples concrets dans un choix d’orientation"
  ],
  "technologies": [
    "Engagement associatif",
    "Communication",
    "Mixité dans la Tech"
  ],
  "publications": [
    {
      "title": "Vidéo pour la Journée internationale des droits des femmes (avril 2026)",
      "url": "https://lnkd.in/p/etc9sRVG"
    }
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  technologies = new.technologies,
  period = new.period,
  company = new.company,
  publications = new.publications
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d03",
  "display_order": 5,
  "apercu": "À l’occasion de la Journée internationale des droits des femmes, j’ai participé à une vidéo avec d’autres étudiantes d’Epitech Nancy pour partager notre expérience dans la tech. Nos parcours et nos motivations sont différents, mais nous avons un point commun : la passion de créer, d’innover et de résoudre des problèmes.\n\nPrendre la parole comptait pour moi, car la tech n’a pas de genre : plus il y aura de diversité dans ce domaine, plus les solutions que nous créons seront pertinentes et inclusives. Et si ce témoignage donne à une jeune fille l’envie de se dire « pourquoi pas moi ? », il aura tout son sens.",
  "responsabilites": [
    "Participation à une vidéo avec d’autres étudiantes d’Epitech Nancy",
    "Témoignage sur mon parcours et mes motivations dans la tech",
    "Message adressé aux jeunes filles qui hésitent à se lancer"
  ],
  "ce_que_j_ai_appris": [
    "Prendre la parole de façon claire et sincère",
    "Adapter mon discours à un public qui n’est pas technique"
  ],
  "technologies": [
    "Prise de parole",
    "Témoignage",
    "Communication"
  ],
  "period": "Mars 2026",
  "company": "Epitech Nancy · Elles Bougent",
  "publications": [
    {
      "title": "Vidéo pour la Journée internationale des droits des femmes (avril 2026)",
      "url": "https://lnkd.in/p/etc9sRVG"
    }
  ]
}$json$::jsonb) as new
where e.id = new.id;

commit;
