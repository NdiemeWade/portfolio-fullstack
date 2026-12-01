import SectionHeader from '@/components/SectionHeader'

interface Skill {
  id: string | number
  name?: string
  Nom?: string
  category?: string
  Categorie?: string
  display_order?: number
}

// Les domaines liés à l'objectif IA / Data passent en premier.
const CATEGORY_ORDER = ['DATA & AI', 'PROGRAMMING', 'DATABASE', 'BACKEND', 'FRONTEND', 'TOOLS']
const CATEGORY_LABELS: Record<string, string> = {
  'DATA & AI': 'Data & IA',
  PROGRAMMING: 'Langages',
  DATABASE: 'Bases de données',
  BACKEND: 'Back-end',
  FRONTEND: 'Front-end',
  TOOLS: 'Outils',
}

const rank = (category: string) => {
  const index = CATEGORY_ORDER.indexOf(category)
  return index === -1 ? CATEGORY_ORDER.length : index
}

export default function Skills({ skills }: { skills: Skill[] }) {
  const groups = new Map<string, string[]>()

  for (const skill of skills) {
    const category = skill.category || skill.Categorie || 'Autres'
    const name = skill.name || skill.Nom
    if (!name) continue
    groups.set(category, [...(groups.get(category) ?? []), name])
  }

  const ordered = [...groups].sort(([a], [b]) => rank(a) - rank(b))

  return (
    <div className="container-page space-y-8">
      <SectionHeader
        eyebrow="Compétences"
        title="Compétences techniques"
        href="/skills"
        linkLabel="Niveaux détaillés"
      />

      <div className="grid grid-cols-1 gap-5 sm:grid-cols-2 lg:grid-cols-3">
        {ordered.map(([category, names]) => (
          <div key={category} className="card space-y-4 p-6">
            <h3 className="eyebrow">{CATEGORY_LABELS[category] ?? category}</h3>
            <ul className="flex flex-wrap gap-2">
              {names.map((name) => (
                <li key={name} className="tag">
                  {name}
                </li>
              ))}
            </ul>
          </div>
        ))}
      </div>
    </div>
  )
}
