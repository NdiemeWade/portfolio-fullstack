import Link from 'next/link'
import ProjectCover from '@/components/ProjectCover'
import type { Project } from '@/types/project'

export default function ProjectCard({ project }: { project: Project }) {
  const hidden = project.technologies.length - 5

  return (
    <Link
      href={`/projects/${project.id}`}
      className="card group flex flex-col overflow-hidden transition hover:-translate-y-1 hover:border-rose-bright hover:shadow-lg"
    >
      <ProjectCover project={project} />

      <div className="flex flex-1 flex-col gap-3 p-6">
        <p className="eyebrow">
          {project.category}
          {project.team && <span className="font-normal text-muted"> — {project.team}</span>}
        </p>
        <h3 className="font-serif text-xl font-bold group-hover:text-rose">{project.title}</h3>
        <p className="line-clamp-3 text-sm leading-relaxed text-muted">{project.shortDescription}</p>

        <ul className="mt-auto flex flex-wrap gap-1.5 pt-2">
          {project.technologies.slice(0, 5).map((tech) => (
            <li key={tech} className="tag">
              {tech}
            </li>
          ))}
          {hidden > 0 && <li className="tag">+{hidden}</li>}
        </ul>

        <span className="pt-2 text-sm font-semibold text-rose">
          Voir la fiche <span aria-hidden="true">→</span>
        </span>
      </div>
    </Link>
  )
}
