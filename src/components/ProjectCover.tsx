import Image from 'next/image'
import type { Project } from '@/types/project'

/** Visuel d'un projet : sa capture si elle existe, sinon un chiffre ou mot clé réel du projet. */
export default function ProjectCover({ project }: { project: Project }) {
  if (project.image) {
    return (
      <div className="relative h-48 w-full overflow-hidden bg-white">
        <Image
          src={project.image}
          alt={project.imageAlt ?? `Aperçu du projet ${project.title}`}
          fill
          sizes="(min-width: 768px) 560px, 100vw"
          // Les images distantes ne passent pas par l'optimiseur.
          unoptimized={project.image.startsWith('http')}
          className="object-contain p-3 transition-transform duration-500 group-hover:scale-[1.03]"
        />
      </div>
    )
  }

  return (
    <div className="flex h-48 w-full flex-col justify-end overflow-hidden bg-linear-to-br from-[#2c1820] via-[#52203a] to-[#7c2d62] p-6 text-white">
      <span className="font-serif text-4xl font-bold leading-none sm:text-5xl">
        {project.highlightValue ?? project.title.charAt(0)}
      </span>
      {project.highlightLabel && (
        <span className="mt-2 font-mono text-xs text-pink-200">{project.highlightLabel}</span>
      )}
    </div>
  )
}
