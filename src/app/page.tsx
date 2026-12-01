import Link from 'next/link'
import Hero from '@/components/Hero'
import StatsSection from '@/components/StatsSection'
import ProjectsSection from '@/components/ProjectsSection'
import SectionHeader from '@/components/SectionHeader'
import Skills from '@/components/Skills'
import Contact from '@/components/Contact'
import { getProjects } from '@/lib/projects'
import { getSkills } from '@/lib/skills'
import { supabase } from '@/lib/supabase'
import { toArray } from '@/lib/to-array'

export const revalidate = 0

export default async function Home() {
  const [projects, skills, { data: experiences }] = await Promise.all([
    getProjects(),
    getSkills(),
    supabase.from('experiences').select('*').order('display_order', { ascending: true }),
  ])

  const featured = projects.filter((p) => p.featured)
  const highlighted = (featured.length > 0 ? featured : projects).slice(0, 4)

  // Seuls les stages et alternances comptent comme expérience en entreprise.
  const internships = (experiences ?? []).filter((e) =>
    ['INTERNSHIP', 'STAGE', 'ALTERNANCE'].includes(String(e.type).toUpperCase()),
  )
  const latest = internships[0]
  const technologies = latest ? toArray(latest.technologies) : []

  return (
    <main>
      <Hero />

      <StatsSection projectsCount={projects.length} internshipsCount={internships.length} />

      <section id="projects" className="bg-blush py-16">
        <ProjectsSection projects={highlighted} />
      </section>

      {latest && (
        <section id="experience" className="py-16">
          <div className="container-page space-y-8">
            <SectionHeader
              eyebrow="Parcours professionnel"
              title="Expérience"
              href="/experiences"
              linkLabel="Tout mon parcours"
            />

            <article className="card space-y-4 p-6 sm:p-8">
              <p className="font-mono text-xs font-bold text-rose">{latest.period}</p>
              <div>
                <h3 className="font-serif text-2xl font-bold">{latest.title}</h3>
                <p className="mt-1 text-sm font-semibold text-muted">
                  {latest.company}
                  {latest.location ? ` · ${latest.location}` : ''}
                </p>
              </div>
              {latest.apercu && (
                <p className="line-clamp-4 max-w-3xl text-sm leading-relaxed text-muted">
                  {latest.apercu}
                </p>
              )}
              {technologies.length > 0 && (
                <ul className="flex flex-wrap gap-2">
                  {technologies.map((tech) => (
                    <li key={tech} className="tag">
                      {tech}
                    </li>
                  ))}
                </ul>
              )}
              <Link
                href={`/experiences/${latest.id}`}
                className="inline-block text-sm font-semibold text-rose hover:underline"
              >
                Voir le détail du stage →
              </Link>
            </article>
          </div>
        </section>
      )}

      <section id="skills" className="border-t border-line bg-blush py-16">
        <Skills skills={skills} />
      </section>

      <Contact />
    </main>
  )
}
