import type { ReactNode } from 'react'
import Image from 'next/image'
import Link from 'next/link'
import { notFound } from 'next/navigation'
import { getProject } from '@/lib/projects'

export const revalidate = 0 // Force la mise à jour des données Supabase en temps réel

function Block({ title, children }: { title: string; children: ReactNode }) {
  return (
    <section className="space-y-3 border-t border-line pt-6">
      <h2 className="font-serif text-xl font-bold">{title}</h2>
      {children}
    </section>
  )
}

function BulletList({ items }: { items: string[] }) {
  return (
    <ul className="space-y-2">
      {items.map((item) => (
        <li key={item} className="flex gap-3 leading-relaxed text-muted">
          <span aria-hidden="true" className="font-bold text-rose-bright">
            →
          </span>
          <span>{item}</span>
        </li>
      ))}
    </ul>
  )
}

export default async function ProjectDetailPage({
  params,
}: {
  params: Promise<{ id: string }>
}) {
  const { id } = await params
  const project = await getProject(id)

  if (!project) notFound()

  const paragraphs = [
    { title: 'Contexte', value: project.context },
    { title: 'Le problème', value: project.problem },
    { title: 'La solution', value: project.solution },
    { title: 'Mon rôle', value: project.role },
  ]

  const details = [
    { label: 'Domaine', value: project.category },
    { label: 'Équipe', value: project.team },
    { label: 'Statut', value: project.status },
  ]

  return (
    <main className="min-h-screen pb-16">
      <header className="border-b border-line bg-blush py-12">
        <div className="container-page space-y-5">
          <Link href="/projects" className="inline-block text-sm font-semibold text-rose hover:underline">
            ← Retour aux projets
          </Link>
          <p className="eyebrow">{project.category}</p>
          <h1 className="max-w-3xl font-serif text-3xl font-bold sm:text-5xl">
            {project.title}
            <span className="text-rose-bright">.</span>
          </h1>
          {project.shortDescription && (
            <p className="max-w-3xl text-lg leading-relaxed text-muted">
              {project.shortDescription}
            </p>
          )}
        </div>
      </header>

      <div className="container-page grid grid-cols-1 gap-12 pt-10 lg:grid-cols-3">
        <div className="min-w-0 space-y-8 lg:col-span-2">
          {project.image && (
            <figure className="card overflow-hidden !bg-white p-4">
              <Image
                src={project.image}
                alt={project.imageAlt ?? `Aperçu du projet ${project.title}`}
                width={1200}
                height={900}
                unoptimized={project.image.startsWith('http')}
                className="mx-auto h-auto max-h-[460px] w-auto max-w-full"
              />
              {project.imageAlt && (
                <figcaption className="pt-3 text-center text-xs text-[#5c404e]">
                  {project.imageAlt}
                </figcaption>
              )}
            </figure>
          )}

          {paragraphs.map(
            ({ title, value }) =>
              value && (
                <Block key={title} title={title}>
                  <p className="leading-relaxed text-muted">{value}</p>
                </Block>
              ),
          )}

          {project.features.length > 0 && (
            <Block title="Fonctionnalités principales">
              <BulletList items={project.features} />
            </Block>
          )}

          {project.architecture.length > 0 && (
            <Block title="Architecture">
              <ol className="flex flex-wrap items-center gap-2">
                {project.architecture.map((step, index) => (
                  <li key={step} className="flex items-center gap-2">
                    {index > 0 && (
                      <span aria-hidden="true" className="text-rose-bright">
                        ·
                      </span>
                    )}
                    <span className="rounded-xl border border-line bg-surface px-3 py-2 text-sm">
                      {step}
                    </span>
                  </li>
                ))}
              </ol>
            </Block>
          )}

          {project.challenges && (
            <Block title="Difficultés rencontrées">
              <p className="leading-relaxed text-muted">{project.challenges}</p>
            </Block>
          )}

          {project.results && (
            <Block title="Résultats et limites">
              <p className="card p-5 leading-relaxed">{project.results}</p>
            </Block>
          )}

          {(project.learned.length > 0 || project.learnings) && (
            <Block title="Ce que j’ai appris">
              {project.learned.length > 0 ? (
                <BulletList items={project.learned} />
              ) : (
                <p className="leading-relaxed text-muted">{project.learnings}</p>
              )}
            </Block>
          )}
        </div>

        <aside className="space-y-6">
          <div className="card space-y-3 p-6">
            {project.githubUrl ? (
              <a
                href={project.githubUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="btn btn-secondary w-full"
              >
                Code sur GitHub ↗
              </a>
            ) : (
              <p className="text-sm text-muted">Le code de ce projet n’est pas public.</p>
            )}
            {project.demoUrl && (
              <a
                href={project.demoUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="btn btn-primary w-full"
              >
                Démonstration ↗
              </a>
            )}
          </div>

          <dl className="card divide-y divide-line px-6 py-2 text-sm">
            {details.map(
              ({ label, value }) =>
                value && (
                  <div key={label} className="flex justify-between gap-4 py-3">
                    <dt className="text-muted">{label}</dt>
                    <dd className="text-right font-semibold">{value}</dd>
                  </div>
                ),
            )}
          </dl>

          {project.technologies.length > 0 && (
            <div className="card space-y-4 p-6">
              <h2 className="eyebrow">Technologies</h2>
              <ul className="flex flex-wrap gap-2">
                {project.technologies.map((tech) => (
                  <li key={tech} className="tag">
                    {tech}
                  </li>
                ))}
              </ul>
            </div>
          )}
        </aside>
      </div>
    </main>
  )
}
