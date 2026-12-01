import Link from 'next/link'
import Image from 'next/image'
import { SITE } from '@/lib/site'

export default function Hero() {
  return (
    <div className="container-page grid grid-cols-1 items-center gap-12 py-14 sm:py-20 lg:grid-cols-12">
      <div className="fade-up space-y-6 lg:col-span-7">
        <p className="inline-flex items-start gap-2.5 rounded-2xl border border-line bg-white px-4 py-2.5 text-sm font-semibold text-rose shadow-sm">
          <span aria-hidden="true" className="mt-1.5 h-2.5 w-2.5 shrink-0 rounded-full bg-rose-bright" />
          {SITE.availability}
        </p>

        <h1 className="font-serif text-4xl font-bold leading-tight sm:text-6xl">
          Étudiante en informatique,{' '}
          <span className="bg-linear-to-r from-rose to-violet-brand bg-clip-text text-transparent">
            cap sur l’IA et la Data.
          </span>
        </h1>

        <p className="max-w-xl text-base leading-relaxed text-muted sm:text-lg">
          Je suis Ndiémé Wade, en 2e année de Bachelor à Epitech Nancy. Je construis des projets de
          Machine Learning, d’IA générative et de développement web, et mon objectif est de devenir
          ingénieure en intelligence artificielle et data. Si mon stage peut se poursuivre en
          alternance, je suis partante.
        </p>

        <div className="flex flex-wrap gap-3 pt-2">
          <Link href="/projects" className="btn btn-primary">
            Voir mes projets →
          </Link>
          <a href={SITE.cv} target="_blank" rel="noopener noreferrer" className="btn btn-secondary">
            Mon CV
          </a>
          <a href={SITE.github} target="_blank" rel="noopener noreferrer" className="btn btn-secondary">
            GitHub
          </a>
          <Link href="/#contact" className="btn btn-secondary">
            Me contacter
          </Link>
        </div>
      </div>

      <div className="fade-up flex justify-center lg:col-span-5 lg:justify-end">
        <div className="relative h-80 w-64 rounded-3xl bg-linear-to-b from-pink-300 via-purple-300 to-pink-100 p-2 shadow-xl sm:h-96 sm:w-72">
          <div className="relative h-full w-full overflow-hidden rounded-2xl bg-white">
            <Image
              src="/profil.jpeg"
              alt="Portrait de Ndiémé Wade"
              fill
              sizes="288px"
              className="object-cover"
              priority
            />
            <div className="absolute inset-x-3 bottom-3 rounded-xl border border-line bg-white/90 p-3 text-center shadow-md backdrop-blur-md">
              <p className="font-serif text-sm font-bold">{SITE.name}</p>
              <p className="font-mono text-[11px] text-rose">Epitech Nancy • France</p>
            </div>
          </div>
        </div>
      </div>
    </div>
  )
}
