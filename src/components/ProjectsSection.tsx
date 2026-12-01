import ProjectCard from '@/components/ProjectCard'
import SectionHeader from '@/components/SectionHeader'
import type { Project } from '@/types/project'

export default function ProjectsSection({ projects }: { projects: Project[] }) {
  return (
    <div className="container-page space-y-8">
      <SectionHeader
        eyebrow="Réalisations"
        title="Projets à la une"
        href="/projects"
        linkLabel="Tous les projets"
      />
      <div className="grid grid-cols-1 gap-6 md:grid-cols-2">
        {projects.map((project) => (
          <ProjectCard key={project.id} project={project} />
        ))}
      </div>
    </div>
  )
}
