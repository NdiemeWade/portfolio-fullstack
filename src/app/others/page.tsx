import Link from 'next/link'
import { supabase } from '@/lib/supabase'
import { SITE } from '@/lib/site'

export const revalidate = 0

export const metadata = {
  title: 'Langues et centres d’intérêt | Ndiémé Wade',
}

interface Info {
  id: string
  category?: string | null
  title: string
  subtitle?: string | null
  description?: string | null
  icon?: string | null
}

// Les textes saisis en base peuvent contenir des espaces ou des retours en trop.
const tidy = (value?: string | null) =>
  (value ?? '').replace(/\s+/g, ' ').replace(/ \./g, '.').trim()

function Section({ title, intro, children }: { title: string; intro: string; children: React.ReactNode }) {
  return (
    <section className="space-y-5">
      <div className="border-b border-line pb-3">
        <h2 className="font-serif text-2xl font-bold sm:text-3xl">{title}</h2>
        <p className="mt-1 text-sm text-muted">{intro}</p>
      </div>
      {children}
    </section>
  )
}

function InfoCard({ item }: { item: Info }) {
  return (
    <article className="card flex h-full flex-col gap-3 p-6">
      <div className="flex items-center gap-3">
        {item.icon && (
          <span aria-hidden="true" className="grid h-11 w-11 shrink-0 place-items-center rounded-2xl bg-rose-soft text-xl">
            {item.icon}
          </span>
        )}
        <h3 className="font-serif text-lg font-bold leading-snug">{item.title}</h3>
      </div>
      {tidy(item.subtitle) && <p className="tag self-start">{tidy(item.subtitle)}</p>}
      {tidy(item.description) && (
        <p className="text-sm leading-relaxed text-muted">{tidy(item.description)}</p>
      )}
    </article>
  )
}

export default async function OthersPage() {
  const { data, error } = await supabase
    .from('other_info')
    .select('*')
    .order('display_order', { ascending: true })

  const items = (data ?? []) as Info[]
  const matching = (pattern: RegExp) => items.filter((item) => pattern.test(item.category ?? ''))

  const languages = matching(/langue/i)
  const mobility = matching(/mobilit|permis/i)
  const interests = matching(/passion|loisir|intérêt/i)
  const placed = new Set([...languages, ...mobility, ...interests])
  const others = items.filter((item) => !placed.has(item))

  return (
    <main className="min-h-screen pb-16 pt-12">
      <div className="container-page space-y-14">
        <header className="space-y-3">
          <span className="eyebrow">Au-delà du code</span>
          <h1 className="font-serif text-4xl font-bold sm:text-5xl">
            Langues & intérêts<span className="text-rose-bright">.</span>
          </h1>
          <p className="max-w-2xl leading-relaxed text-muted">
            Les langues que je parle, les lieux où je peux travailler et ce qui m’anime en dehors de
            mes projets.
          </p>
        </header>

        {(error || items.length === 0) && (
          <p className="card p-6 text-sm text-muted">
            {error ? 'Erreur lors du chargement des informations.' : 'Contenu à venir.'}
          </p>
        )}

        {languages.length > 0 && (
          <Section title="Langues" intro="Pour échanger au quotidien comme dans un cadre professionnel.">
            <div className="grid grid-cols-1 gap-5 md:grid-cols-3">
              {languages.map((item) => (
                <InfoCard key={item.id} item={item} />
              ))}
            </div>
          </Section>
        )}

        {mobility.length > 0 && (
          <Section title="Mobilité" intro="Où et quand me retrouver.">
            {mobility.map((item) => (
              <article key={item.id} className="card flex flex-col gap-4 p-6 sm:p-8">
                <p className="font-serif text-2xl font-bold">
                  <span aria-hidden="true">{item.icon} </span>
                  {tidy(item.subtitle) || item.title}
                </p>
                {tidy(item.description) && <p className="text-sm text-muted">{tidy(item.description)}</p>}
                <ul className="flex flex-wrap gap-2">
                  {[SITE.availableFrom, ...SITE.searchDetails].map((detail) => (
                    <li key={detail} className="tag">
                      {detail}
                    </li>
                  ))}
                </ul>
              </article>
            ))}
          </Section>
        )}

        {interests.length > 0 && (
          <Section title="Centres d’intérêt" intro="Ce que j’aime découvrir et pratiquer.">
            <div className="grid grid-cols-1 gap-5 md:grid-cols-3">
              {interests.map((item) => (
                <InfoCard key={item.id} item={item} />
              ))}
            </div>
          </Section>
        )}

        {others.length > 0 && (
          <Section title="Engagements" intro="Transmettre et partager.">
            <div className="grid grid-cols-1 gap-5 md:grid-cols-2">
              {others.map((item) => (
                <InfoCard key={item.id} item={item} />
              ))}
              <Link
                href="/experiences"
                className="card flex flex-col justify-center gap-2 p-6 transition hover:border-rose-bright"
              >
                <span className="font-serif text-lg font-bold">Mes engagements en détail →</span>
                <span className="text-sm text-muted">
                  Elles Bougent, forums d’orientation, interviews et gouvernement scolaire.
                </span>
              </Link>
            </div>
          </Section>
        )}
      </div>
    </main>
  )
}
