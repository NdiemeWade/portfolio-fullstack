'use client'

import { useState } from 'react'
import ProjectCard from '@/components/ProjectCard'
import type { Project } from '@/types/project'

const ALL = 'Tous'

const domainsOf = (project: Project) =>
  project.category.split(/[·/]/).map((d) => d.trim()).filter(Boolean)

export default function ProjectExplorer({ projects }: { projects: Project[] }) {
  const [selected, setSelected] = useState(ALL)

  // Les filtres sont déduits des projets : aucun filtre vide.
  const filters = [ALL, ...new Set(projects.flatMap(domainsOf))]
  const visible =
    selected === ALL ? projects : projects.filter((p) => domainsOf(p).includes(selected))

  return (
    <>
      <div className="mb-10 flex flex-wrap gap-2" role="group" aria-label="Filtrer par domaine">
        {filters.map((filter) => (
          <button
            key={filter}
            type="button"
            aria-pressed={selected === filter}
            onClick={() => setSelected(filter)}
            className={`rounded-full border px-4 py-2 text-sm font-semibold transition ${
              selected === filter
                ? 'border-ink bg-ink text-paper'
                : 'border-line bg-surface text-muted hover:border-rose-bright'
            }`}
          >
            {filter}
          </button>
        ))}
      </div>

      {visible.length === 0 ? (
        <p className="text-sm text-muted">Aucun projet à afficher pour le moment.</p>
      ) : (
        <div className="grid grid-cols-1 gap-6 md:grid-cols-2 lg:grid-cols-3">
          {visible.map((project) => (
            <ProjectCard key={project.id} project={project} />
          ))}
        </div>
      )}
    </>
  )
}
