export const revalidate = 0;

import Link from 'next/link';
import { getExperiences } from '@/lib/experiences';
import { experienceLabel } from '@/lib/experience-labels';

export const metadata = {
  title: 'Expériences | Ndiémé Wade',
};

const toArray = (val: unknown): string[] => {
  if (!val) return [];
  if (Array.isArray(val)) return val;
  if (typeof val === 'string') {
    try {
      const parsed = JSON.parse(val);
      if (Array.isArray(parsed)) return parsed;
    } catch {
      return val.split(',').map((s) => s.trim()).filter(Boolean);
    }
  }
  return [];
};

export default async function ExperiencesPage() {
  const experiencesList = await getExperiences();

  return (
    <main className="bg-paper min-h-screen pt-28 pb-16 px-4 sm:px-8 text-ink">
      <div className="max-w-4xl mx-auto space-y-10">
        <div>
          <Link
            href="/"
            className="inline-flex items-center gap-2 text-xs font-mono font-bold text-rose border border-line rounded-xl px-4 py-2 bg-surface hover:bg-rose-soft transition-colors shadow-sm"
          >
            ← Retour à l’accueil
          </Link>
        </div>

        <div className="text-center space-y-3">
          <span className="uppercase text-[10px] tracking-widest font-mono font-bold px-3 py-1 rounded-full bg-rose-soft text-rose border border-line">
            Mon parcours
          </span>
          <h1 className="text-4xl sm:text-5xl font-serif font-bold text-ink">
            Expériences & engagements<span className="text-rose-bright">.</span>
          </h1>
          <p className="text-sm font-light text-muted max-w-xl mx-auto">
            Mon stage en entreprise, puis mes engagements et expériences hors entreprise.
          </p>
        </div>

        <div className="relative border-l-2 border-line ml-4 sm:ml-32 space-y-12 py-4">
          {experiencesList.length === 0 ? (
            <div className="pl-8 text-xs font-mono text-muted bg-surface p-6 rounded-2xl border border-line shadow-sm">
              Aucune expérience enregistrée pour le moment.
            </div>
          ) : (
            experiencesList.map((item, index) => {
              const title = item.title;
              const company = item.company;
              const location = item.location;
              const period = item.period;
              const type = item.type || 'STAGE';
              const apercu = item.apercu || '';
              const technologies = toArray(item.technologies);

              return (
                <div key={item.id || index} className="relative pl-8 sm:pl-10 group">
                  <div className="absolute -left-[9px] top-1.5 w-4 h-4 rounded-full bg-surface border-2 border-pink-500 group-hover:bg-pink-500 group-hover:scale-125 transition-all duration-200 shadow-sm" />

                  <div className="sm:absolute sm:-left-36 sm:top-1 text-xs font-mono font-bold text-rose mb-1 sm:mb-0 sm:w-28 sm:text-right">
                    {period}
                  </div>

                  <div className="bg-surface p-6 rounded-2xl border border-line shadow-sm space-y-4 transition-all hover:border-pink-300 hover:shadow-md">
                    <div>
                      <div className="flex flex-wrap items-center justify-between gap-2 mb-1">
                        <h2 className="text-xl font-serif font-bold text-ink">
                          {title}
                        </h2>
                        {type && (
                          <span className="uppercase text-[9px] tracking-wider font-mono font-bold px-2.5 py-0.5 rounded-md bg-rose-soft text-rose border border-line">
                            {experienceLabel(type)}
                          </span>
                        )}
                      </div>
                      <div className="flex flex-wrap items-center gap-2 text-xs font-mono text-muted">
                        <span className="font-semibold text-muted">{company}</span>
                        {location && (
                          <>
                            {company && <span>·</span>}
                            <span>📍 {location}</span>
                          </>
                        )}
                      </div>
                    </div>

                    {apercu && (
                      <p className="text-sm text-muted font-light leading-relaxed whitespace-pre-line">
                        {apercu}
                      </p>
                    )}

                    {technologies.length > 0 && (
                      <div className="pt-1 flex flex-wrap gap-2">
                        {technologies.map((tech: string, idx: number) => (
                          <span
                            key={idx}
                            className="bg-rose-soft text-rose border border-line text-[11px] font-mono px-2.5 py-1 rounded-md"
                          >
                            {tech}
                          </span>
                        ))}
                      </div>
                    )}

                    <div className="pt-3 border-t border-line flex flex-wrap justify-end gap-2">
                      {item.certificate_url && (
                        <a
                          href={item.certificate_url}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="inline-flex items-center gap-1.5 text-xs font-mono font-bold text-ink bg-surface hover:text-rose px-3.5 py-2 rounded-xl border border-line hover:border-pink-400 transition-all"
                        >
                          Attestation ↗
                        </a>
                      )}
                      {item.github_url && (
                        <a
                          href={item.github_url}
                          target="_blank"
                          rel="noopener noreferrer"
                          className="inline-flex items-center gap-1.5 text-xs font-mono font-bold text-ink bg-surface hover:text-rose px-3.5 py-2 rounded-xl border border-line hover:border-pink-400 transition-all"
                        >
                          Projet sur GitHub ↗
                        </a>
                      )}
                      <Link
                        href={`/experiences/${item.id}`}
                        className="inline-flex items-center gap-1.5 text-xs font-mono font-bold text-rose hover:text-rose bg-rose-soft hover:bg-rose-soft px-3.5 py-2 rounded-xl border border-line transition-all"
                      >
                        Voir les détails <span className="text-sm">→</span>
                      </Link>
                    </div>
                  </div>
                </div>
              );
            })
          )}
        </div>
      </div>
    </main>
  );
}