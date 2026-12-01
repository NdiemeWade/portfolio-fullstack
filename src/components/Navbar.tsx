'use client'

import { useState } from 'react'
import Link from 'next/link'
import { usePathname } from 'next/navigation'
import { Menu, X } from 'lucide-react'
import { SITE } from '@/lib/site'
import LinkedInButton from '@/components/LinkedInButton'
import ThemeToggle from '@/components/ThemeToggle'

// Les certifications restent accessibles depuis le pied de page.
const NAV_LINKS = [
  { name: 'Accueil', href: '/' },
  { name: 'À propos', href: '/about' },
  { name: 'Compétences', href: '/skills' },
  { name: 'Projets', href: '/projects' },
  { name: 'Expériences', href: '/experiences' },
  { name: 'Formation', href: '/education' },
  { name: 'Langues & intérêts', href: '/others' },
  { name: 'Contact', href: '/contact' },
]

export default function Navbar() {
  const [isOpen, setIsOpen] = useState(false)
  const pathname = usePathname()

  const isActive = (path: string) =>
    path === '/' ? pathname === '/' : pathname.startsWith(path)

  const links = (className: string) =>
    NAV_LINKS.map((link) => (
      <Link
        key={link.href}
        href={link.href}
        onClick={() => setIsOpen(false)}
        aria-current={isActive(link.href) ? 'page' : undefined}
        className={`${className} whitespace-nowrap font-medium transition ${
          isActive(link.href)
            ? 'bg-rose-soft font-bold text-rose'
            : 'text-muted hover:bg-rose-soft/50 hover:text-ink'
        }`}
      >
        {link.name}
      </Link>
    ))

  const actions = (
    <>
      <LinkedInButton className="!px-4 !py-2" />
      <a
        href={SITE.github}
        target="_blank"
        rel="noopener noreferrer"
        className="btn btn-secondary !px-4 !py-2"
      >
        GitHub
      </a>
      <a href={SITE.cv} target="_blank" rel="noopener noreferrer" className="btn btn-primary !px-4 !py-2">
        CV
      </a>
    </>
  )

  return (
    <header className="sticky top-0 z-50 border-b border-line bg-paper/90 backdrop-blur-md">
      <div className="mx-auto flex h-16 max-w-7xl items-center justify-between gap-4 px-4 sm:px-8">
        <Link href="/" className="font-serif text-xl font-bold tracking-tight">
          Ndiémé<span className="text-rose-bright">.</span>
        </Link>

        <nav aria-label="Navigation principale" className="hidden items-center gap-1 xl:flex">
          {links('rounded-full px-2.5 py-1.5 text-sm')}
        </nav>

        <div className="hidden items-center gap-2 xl:flex">
          {actions}
          <ThemeToggle />
        </div>

        <ThemeToggle className="ml-auto xl:hidden" />

        <button
          type="button"
          onClick={() => setIsOpen(!isOpen)}
          aria-label={isOpen ? 'Fermer le menu' : 'Ouvrir le menu'}
          aria-expanded={isOpen}
          aria-controls="menu-mobile"
          className="rounded-xl p-2 hover:bg-rose-soft xl:hidden"
        >
          {isOpen ? <X className="h-6 w-6" /> : <Menu className="h-6 w-6" />}
        </button>
      </div>

      {isOpen && (
        <div
          id="menu-mobile"
          className="max-h-[calc(100vh-4rem)] overflow-y-auto border-t border-line bg-surface px-4 pb-6 pt-3 shadow-lg xl:hidden"
        >
          <nav aria-label="Navigation principale" className="flex flex-col gap-1">
            {links('rounded-xl px-4 py-2.5 text-sm')}
          </nav>
          <div className="mt-4 grid grid-cols-3 gap-2 border-t border-line pt-4">{actions}</div>
        </div>
      )}
    </header>
  )
}
