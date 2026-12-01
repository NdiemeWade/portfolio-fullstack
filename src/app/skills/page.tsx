import Link from 'next/link'
import SkillsSection from '@/components/SkillsSection'
import { getSkills } from '@/lib/skills'

export const metadata = {
  title: 'Compétences | Ndiémé Wade',
}

export const revalidate = 0 // Données Supabase toujours à jour

export default async function SkillsPage() {
  const skills = await getSkills()

  return (
    <main className="bg-paper min-h-screen pt-28 pb-16 px-4 sm:px-8">
      <div className="max-w-6xl mx-auto space-y-6">
        
        {/* BOUTON RETOUR */}
        <div>
          <Link
            href="/"
            className="inline-flex items-center gap-2 text-xs font-mono font-bold text-rose border border-line rounded-xl px-4 py-2 bg-surface hover:bg-rose-soft/40 transition-colors shadow-2xs"
          >
            ← Retour à l’accueil
          </Link>
        </div>

        <SkillsSection skills={skills} />

      </div>
    </main>
  )
}