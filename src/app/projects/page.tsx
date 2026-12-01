import ProjectExplorer from '@/components/ProjectExplorer'
import { getProjects } from '@/lib/projects'

export const revalidate = 0

export const metadata = {
  title: 'Projets | Ndiémé Wade',
}

export default async function AllProjectsPage() {
  const projects = await getProjects()

  return (
    <main className="container-page min-h-screen py-14">
      <header className="mb-10 space-y-3">
        <span className="eyebrow">Réalisations</span>
        <h1 className="font-serif text-4xl font-bold sm:text-5xl">
          Mes projets<span className="text-rose-bright">.</span>
        </h1>
        <p className="max-w-2xl text-muted">
          Des projets scolaires, individuels ou en équipe. Chaque fiche précise ce que j’ai
          réalisé moi-même et les limites du résultat.
        </p>
      </header>

      <ProjectExplorer projects={projects} />
    </main>
  )
}
