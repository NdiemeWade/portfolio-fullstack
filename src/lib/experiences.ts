import { supabase } from '@/lib/supabase'
import content from '../../content/experiences.json'

export interface Experience {
  id: string
  display_order?: number
  title: string
  company?: string
  location?: string
  period?: string
  type?: string
  apercu?: string
  responsabilites?: unknown
  realisations_cles?: unknown
  ce_que_j_ai_appris?: unknown
  technologies?: unknown
  github_url?: string
  /** Attestation affichée sur la page de l’expérience. */
  certificate_url?: string | null
  /** Publications liées, par exemple sur LinkedIn. */
  publications?: { title: string; url: string }[] | null
  /** Fiche du portfolio liée à l'expérience. */
  project_id?: string
}

/**
 * Les expériences viennent de Supabase.
 * Avec CONTENT_SOURCE=local, les ajouts de content/experiences.json sont
 * appliqués par-dessus, pour les prévisualiser avant de les écrire en base.
 */
export async function getExperiences(): Promise<Experience[]> {
  const { data, error } = await supabase
    .from('experiences')
    .select('*')
    .order('display_order', { ascending: true })

  if (error) console.error('Erreur Supabase (expériences) :', error.message)
  const experiences = (data ?? []) as Experience[]

  if (process.env.CONTENT_SOURCE !== 'local') return experiences

  const known = new Set(experiences.map((experience) => experience.id))
  return [...experiences, ...content.additions.filter((added) => !known.has(added.id))]
    .map((experience) => ({
      ...experience,
      ...content.updates.find((update) => update.id === experience.id),
    }))
    .sort((a, b) => (a.display_order ?? 0) - (b.display_order ?? 0))
}

export async function getExperience(id: string): Promise<Experience | null> {
  const experiences = await getExperiences()
  return experiences.find((experience) => experience.id === id) ?? null
}
