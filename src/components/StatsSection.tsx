interface StatsSectionProps {
  projectsCount: number
  internshipsCount: number
}

export default function StatsSection({ projectsCount, internshipsCount }: StatsSectionProps) {
  const stats = [
    { value: '2e', label: 'année à Epitech Nancy' },
    { value: `${projectsCount}`, label: 'projets présentés' },
    {
      value: `${internshipsCount}`,
      label: internshipsCount > 1 ? 'stages en entreprise' : 'stage en entreprise',
    },
    { value: 'IA & Data', label: 'objectif professionnel' },
  ]

  return (
    <section aria-label="Repères" className="border-y border-line bg-surface">
      <dl className="container-page grid grid-cols-2 gap-6 py-8 md:grid-cols-4">
        {stats.map((stat) => (
          <div key={stat.label} className="flex flex-col-reverse text-center">
            <dt className="mt-1 font-mono text-xs text-rose">{stat.label}</dt>
            <dd className="font-serif text-3xl font-bold">{stat.value}</dd>
          </div>
        ))}
      </dl>
    </section>
  )
}
