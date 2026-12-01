-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- À exécuter dans l'éditeur SQL de Supabase.

begin;

alter table public.experiences
  add column if not exists github_url text,
  add column if not exists project_id text;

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

update public.experiences set github_url = 'https://github.com/NdiemeWade/gestion-consignation', project_id = '6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b08' where id = 'bf2ace8f-c670-49fb-af82-a8aea7aabd28';
update public.experiences set display_order = 4 where id = 'c1913f8d-1ed9-4081-ac56-b2a84d184bb6';
update public.experiences set display_order = 5 where id = '5c10a5ca-534d-4de6-a537-3e59586571f2';

commit;
