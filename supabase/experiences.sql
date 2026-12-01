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
  technologies = new.technologies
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
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  location = new.location,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  period = new.period
from jsonb_populate_record(null::public.experiences, $json${
  "id": "c1913f8d-1ed9-4081-ac56-b2a84d184bb6",
  "display_order": 6,
  "location": "Cotonou, Bénin",
  "apercu": "Learning expedition à Cotonou : une immersion dans l’écosystème numérique béninois, dans un environnement international et multiculturel. Ce voyage d’études m’a permis de découvrir des écosystèmes technologiques africains, d’échanger avec des professionnels et des entrepreneurs du secteur et d’observer les infrastructures numériques locales.\n\nJ’en retiens qu’une solution numérique doit partir des besoins et des contraintes du terrain, et que les rencontres comptent autant que la technique pour faire avancer un projet.",
  "responsabilites": [
    "Immersion au cœur des hubs technologiques",
    "Rencontres avec des professionnels et entrepreneurs du secteur tech",
    "Étude de cas sur la transformation numérique",
    "Observation des infrastructures numériques locales"
  ],
  "ce_que_j_ai_appris": [
    "L'importance de l'adaptation des solutions logicielles aux contextes locaux",
    "La force du networking international",
    "S’adapter à un environnement international et multiculturel",
    "Regarder un besoin dans son contexte avant de proposer une solution"
  ],
  "period": "Février 2024"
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
  technologies = new.technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d01",
  "period": "Janvier 2026",
  "apercu": "Avec mon équipe de quatre, j’ai remporté ce hackathon grâce à Hortus, un projet qui s’appuie sur la donnée pour aider à végétaliser les villes face au changement climatique.",
  "responsabilites": [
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
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  technologies = new.technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d02",
  "apercu": "Membre d’Elles Bougent, je m’engage pour la promotion des femmes dans les métiers de la Tech. Cet engagement part d’une conviction : il est plus facile de se projeter dans un métier quand on voit des femmes qui l’exercent ou qui s’y préparent.\n\nÉtudiante en informatique et tournée vers l’IA et la data, je veux contribuer à rendre ces parcours visibles et montrer aux jeunes filles qu’elles y ont toute leur place.",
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
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  technologies = new.technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d03",
  "display_order": 5,
  "apercu": "J’ai participé à des interviews autour des femmes dans la Tech, faites d’échanges et de témoignages. L’occasion de prendre la parole sur la place des femmes dans ces métiers, à partir de mon propre parcours d’étudiante en informatique.\n\nTémoigner demande d’être claire et sincère : il faut rendre un parcours compréhensible à des personnes qui ne connaissent pas forcément la Tech, et leur donner envie de s’y intéresser.",
  "responsabilites": [
    "Participation à des échanges sur la place des femmes dans la Tech",
    "Témoignage à partir de mon parcours d’étudiante en informatique"
  ],
  "ce_que_j_ai_appris": [
    "Prendre la parole de façon claire et sincère",
    "Adapter mon discours à un public qui n’est pas technique"
  ],
  "technologies": [
    "Prise de parole",
    "Témoignage",
    "Communication"
  ]
}$json$::jsonb) as new
where e.id = new.id;

commit;
