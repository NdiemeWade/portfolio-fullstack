// Génère les scripts SQL qui reportent le contenu de content/ dans Supabase.
// Usage : node scripts/generate-projects-sql.mjs
import fs from 'node:fs'

const read = (path) => new URL(path, import.meta.url)
const projects = JSON.parse(fs.readFileSync(read('../content/projects.json'), 'utf8'))

// Fiches retirées du portfolio.
const removed = ['d78e5488-5641-4343-b99a-69bc304308f3']

const upsert = (project) => {
  const columns = Object.keys(project)
  const updates = columns.filter((c) => c !== 'id').map((c) => `  ${c} = excluded.${c}`)
  // « stack » est l'ancienne liste de technologies, remplacée par « technologies ».
  updates.push('  stack = null')

  const json = JSON.stringify(project, null, 2)
  if (json.includes('$json$')) throw new Error(`Contenu incompatible : ${project.title}`)

  return `-- ${project.title}
insert into public.projects (${columns.join(', ')})
select ${columns.join(', ')}
from jsonb_populate_record(null::public.projects, $json$${json}$json$::jsonb)
on conflict (id) do update set
${updates.join(',\n')};
`
}

const sql = `-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- À exécuter dans l'éditeur SQL de Supabase APRÈS validation du contenu :
-- les changements sont visibles en ligne immédiatement.
-- Sauvegardez d'abord la table « projects » : les fiches existantes sont remplacées.

begin;

alter table public.projects
  add column if not exists features jsonb,
  add column if not exists architecture jsonb,
  add column if not exists team text,
  add column if not exists image_alt text,
  add column if not exists highlight_value text,
  add column if not exists highlight_label text,
  add column if not exists display_order integer;

${projects.map(upsert).join('\n')}
${removed.map((id) => `delete from public.projects where id = '${id}';`).join('\n')}
commit;
`

fs.mkdirSync(read('../supabase/'), { recursive: true })
fs.writeFileSync(read('../supabase/projects.sql'), sql)
console.log(`supabase/projects.sql généré (${projects.length} projets)`)

// Compétences à ajouter : une compétence déjà présente n'est pas modifiée.
const skills = JSON.parse(fs.readFileSync(read('../content/skills.json'), 'utf8'))

const insert = (skill) => {
  const columns = Object.keys(skill)
  const json = JSON.stringify(skill)
  if (json.includes('$json$')) throw new Error(`Contenu incompatible : ${skill.name}`)

  return `insert into public.skills (${columns.join(', ')})
select ${columns.map((c) => `new.${c}`).join(', ')}
from jsonb_populate_record(null::public.skills, $json$${json}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
`
}

fs.writeFileSync(
  read('../supabase/skills.sql'),
  `-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- Vérifiez les niveaux dans content/skills.json avant de l'exécuter dans Supabase.

begin;

${skills.map(insert).join('')}
commit;
`,
)
console.log(`supabase/skills.sql généré (${skills.length} compétences)`)

// Expériences : les ajouts ne remplacent rien ; seuls l'ordre et le lien du stage changent.
const experiences = JSON.parse(fs.readFileSync(read('../content/experiences.json'), 'utf8'))

const addExperience = (experience) => {
  const columns = Object.keys(experience)
  const json = JSON.stringify(experience, null, 2)
  if (json.includes('$json$')) throw new Error(`Contenu incompatible : ${experience.title}`)

  return `-- ${experience.title}
insert into public.experiences (${columns.join(', ')})
select ${columns.join(', ')}
from jsonb_populate_record(null::public.experiences, $json$${json}$json$::jsonb)
on conflict (id) do nothing;
`
}

const updateExperience = (changes) => {
  const columns = Object.keys(changes).filter((c) => c !== 'id')
  const json = JSON.stringify(changes, null, 2)
  if (json.includes('$json$')) throw new Error(`Contenu incompatible : ${changes.id}`)

  return `update public.experiences as e set
${columns.map((c) => `  ${c} = new.${c}`).join(',\n')}
from jsonb_populate_record(null::public.experiences, $json$${json}$json$::jsonb) as new
where e.id = new.id;
`
}

fs.writeFileSync(
  read('../supabase/experiences.sql'),
  `-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- À exécuter dans l'éditeur SQL de Supabase.

begin;

alter table public.experiences
  add column if not exists github_url text,
  add column if not exists project_id text,
  add column if not exists publications jsonb;

${experiences.additions.map(addExperience).join('')}
${experiences.updates.map(updateExperience).join('')}
commit;
`,
)
console.log(`supabase/experiences.sql généré (${experiences.additions.length} ajouts)`)

// Un seul fichier à exécuter : projets, compétences puis expériences.
const parts = ['projects', 'skills', 'experiences'].map((name) =>
  fs.readFileSync(read(`../supabase/${name}.sql`), 'utf8'),
)
fs.writeFileSync(read('../supabase/tout.sql'), parts.join('\n'))
console.log('supabase/tout.sql généré')
