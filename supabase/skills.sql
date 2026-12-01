-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- Vérifiez les niveaux dans content/skills.json avant de l'exécuter dans Supabase.

begin;

insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c01","name":"PyTorch","category":"DATA & AI","level":"Learning","display_order":22}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c02","name":"OpenCV","category":"DATA & AI","level":"Learning","display_order":23}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c03","name":"Matplotlib","category":"DATA & AI","level":"Learning","display_order":24}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c04","name":"NLTK","category":"DATA & AI","level":"Learning","display_order":25}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c05","name":"spaCy","category":"DATA & AI","level":"Learning","display_order":26}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c06","name":"Jupyter","category":"DATA & AI","level":"Learning","display_order":27}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c07","name":"Ollama","category":"DATA & AI","level":"Learning","display_order":28}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c08","name":"Prompt engineering","category":"DATA & AI","level":"Learning","display_order":29}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c09","name":"Java","category":"PROGRAMMING","level":"Learning","display_order":30}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c10","name":"n8n","category":"TOOLS","level":"Learning","display_order":31}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c11","name":"Vitest","category":"TOOLS","level":"Learning","display_order":32}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c12","name":"GitHub Actions","category":"TOOLS","level":"Learning","display_order":33}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));

commit;
