export type ProjectCategory = 'All' | 'Web' | 'AI' | 'Data' | 'Backend' | 'SaaS'

export interface Project {
  id: string
  title: string
  /** Un ou plusieurs domaines séparés par « · » */
  category: string
  shortDescription: string
  image: string
  imageAlt?: string
  technologies: string[]
  githubUrl?: string
  demoUrl?: string

  // Champs pour la vue détaillée
  context?: string
  problem?: string
  solution?: string
  role?: string
  challenges?: string
  learnings?: string
  results?: string
  features: string[]
  architecture: string[]
  learned: string[]
  team?: string
  status?: string
  highlightValue?: string
  highlightLabel?: string
  featured: boolean
  order: number
}
