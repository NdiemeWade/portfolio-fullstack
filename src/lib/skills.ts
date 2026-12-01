import { supabase } from '@/lib/supabase'
import addedSkills from '../../content/skills.json'

export interface Skill {
  id: string
  name: string
  category: string
  level: string
  description?: string
  icon_url?: string
}

/**
 * Les compétences viennent de Supabase.
 * Avec CONTENT_SOURCE=local, les ajouts de content/skills.json sont affichés
 * en plus, pour les prévisualiser avant de les écrire en base.
 */
export async function getSkills(): Promise<Skill[]> {
  const { data, error } = await supabase
    .from('skills')
    .select('*')
    .order('display_order', { ascending: true })

  if (error) console.error('Erreur Supabase (compétences) :', error.message)
  const skills = (data ?? []) as Skill[]

  if (process.env.CONTENT_SOURCE !== 'local') return skills

  const known = new Set(skills.map((skill) => skill.name?.toLowerCase()))
  return [...skills, ...addedSkills.filter((skill) => !known.has(skill.name.toLowerCase()))]
}
