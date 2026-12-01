import Link from 'next/link'
import { SITE } from '@/lib/site'

const linkClass = 'transition hover:text-rose'

export default function Footer() {
  return (
    <footer className="border-t border-line bg-surface py-10">
      <div className="container-page flex flex-col gap-6 text-sm text-muted md:flex-row md:items-center md:justify-between">
        <p>© {new Date().getFullYear()} {SITE.name}. Tous droits réservés.</p>

        <nav aria-label="Liens complémentaires" className="flex flex-wrap gap-x-6 gap-y-2">
          <Link href="/certifications" className={linkClass}>
            Certifications
          </Link>
          <Link href="/others" className={linkClass}>
            Langues et centres d’intérêt
          </Link>
          <a href={SITE.github} target="_blank" rel="noopener noreferrer" className={linkClass}>
            GitHub
          </a>
          <a href={SITE.linkedin} target="_blank" rel="noopener noreferrer" className={linkClass}>
            LinkedIn
          </a>
          <a href={`mailto:${SITE.email}`} className={linkClass}>
            E-mail
          </a>
          <a href={SITE.cv} target="_blank" rel="noopener noreferrer" className={linkClass}>
            CV
          </a>
        </nav>
      </div>
    </footer>
  )
}
