import { supabase } from '@/lib/supabase'
import { toArray } from '@/lib/to-array'
import localProjects from '../../content/projects.json'
import type { Project } from '@/types/project'

/**
 * Les projets viennent de Supabase.
 * Avec CONTENT_SOURCE=local, ils sont lus dans content/projects.json,
 * ce qui permet de prévisualiser le contenu avant de l'écrire en base.
 */
const useLocalContent = process.env.CONTENT_SOURCE === 'local'

type Row = Record<string, unknown>

const text = (...values: unknown[]): string | undefined => {
  const found = values.find((v) => typeof v === 'string' && v.trim() !== '')
  return found ? (found as string).trim() : undefined
}

function normalize(row: Row): Project {
  const image = text(row.image, row.image_url, row.Image) ?? ''
  const technologies = toArray(row.technologies ?? row.Technologies)

  return {
    id: String(row.id),
    title: text(row.title, row.Titre) ?? 'Projet sans titre',
    category: text(row.category, row.Catégorie) ?? 'Web',
    shortDescription: text(row.short_description, row.description) ?? '',
    // L'ancienne image par défaut n'existe pas dans /public.
    image: image === '/placeholder-project.png' ? '' : image,
    imageAlt: text(row.image_alt),
    technologies: technologies.length > 0 ? technologies : toArray(row.stack ?? row.Stack),
    githubUrl: text(row.github_url),
    demoUrl: text(row.demo_url, row.live_url),
    context: text(row.context, row.Contexte),
    problem: text(row.problem, row.Problème),
    solution: text(row.solution, row.Solution),
    role: text(row.role, row.Rôle),
    challenges: text(row.challenges, row.Défis),
    learnings: text(row.learnings),
    results: text(row.results, row.Résultats),
    features: toArray(row.features),
    architecture: toArray(row.architecture),
    learned: toArray(row.what_i_learned),
    team: text(row.team),
    status: text(row.status, row.Statut),
    highlightValue: text(row.highlight_value),
    highlightLabel: text(row.highlight_label),
    featured: Boolean(row.featured),
    order: typeof row.display_order === 'number' ? row.display_order : Number.MAX_SAFE_INTEGER,
  }
}

export async function getProjects(): Promise<Project[]> {
  let rows: Row[] = []

  if (useLocalContent) {
    rows = localProjects as Row[]
  } else {
    const { data, error } = await supabase
      .from('projects')
      .select('*')
      .order('created_at', { ascending: false })

    if (error) console.error('Erreur Supabase (projets) :', error.message)
    rows = data ?? []
  }

  // Le tri est stable : sans display_order, l'ordre par date est conservé.
  return rows.map(normalize).sort((a, b) => a.order - b.order)
}

export async function getProject(id: string): Promise<Project | null> {
  const projects = await getProjects()
  return projects.find((p) => p.id === id) ?? null
}
