export const revalidate = 0;

import Link from 'next/link';
import { notFound } from 'next/navigation';
import { supabase } from '@/lib/supabase';

const toArray = (val: unknown): string[] => {
  if (!val) return [];
  if (Array.isArray(val)) return val;
  if (typeof val === 'string') {
    try {
      const parsed = JSON.parse(val);
      if (Array.isArray(parsed)) return parsed;
    } catch {
      if (val.includes('\n')) {
        return val.split('\n').map((s) => s.replace(/^[-•→◆]\s*/, '').trim()).filter(Boolean);
      }
      return val.split(',').map((s) => s.trim()).filter(Boolean);
    }
  }
  return [];
};

export default async function EducationDetailPage({
  params,
}: {
  params: Promise<{ id: string }>;
}) {
  const { id } = await params;

  const { data: edu, error } = await supabase
    .from('education')
    .select('*')
    .eq('id', id)
    .single();

  if (error || !edu) {
    notFound();
  }

  const degree = edu.degree || edu.Diplôme || edu.title;
  const institution = edu.institution || edu.École;
  const location = edu.location || edu.Lieu;
  const period = edu.period || edu.Période;
  const description = edu.description || edu.Description;
  const diplomaUrl = edu.diploma_url || edu.diploma;
  // « degree_status » précise l'état du diplôme (obtenu ou en cours).
  const status = edu.degree_status || edu.status || 'En cours';

  const courses = toArray(edu.courses || edu.skills || edu.Matières);
  const tools = toArray(edu.tools || edu.Outils);
  const keyProjects = toArray(edu.key_projects || edu.projets || edu.projects);

  return (
    <div className="min-h-screen bg-paper text-ink pt-28 pb-16 px-4 sm:px-8">
      <div className="max-w-4xl mx-auto space-y-8">
        
        {/* BOUTON RETOUR À L'ÉDUCATION */}
        <div>
          <Link
            href="/education"
            className="inline-flex items-center gap-2 text-xs font-mono font-bold text-rose border border-line rounded-xl px-4 py-2 bg-surface hover:bg-rose-soft/40 transition-colors shadow-2xs"
          >
            ← Retour aux formations
          </Link>
        </div>

        {/* EN-TÊTE DE LA FORMATION */}
        <div className="bg-surface p-6 sm:p-8 rounded-2xl border border-line shadow-2xs space-y-4">
          <div className="flex flex-wrap items-center justify-between gap-2">
            {period && (
              <span className="uppercase text-[10px] tracking-wider font-mono font-bold px-2.5 py-1 rounded-md bg-rose-soft text-rose border border-line">
                {period}
              </span>
            )}
            <span className="text-xs font-mono text-muted bg-paper px-3 py-1 rounded-full border border-line">
              Statut : {status}
            </span>
          </div>

          <div>
            <h1 className="text-3xl sm:text-4xl font-serif text-ink font-bold">
              {degree}
            </h1>
            <p className="text-base text-muted font-serif mt-1">
              <span className="font-semibold">{institution}</span> {location && `· ${location}`}
            </p>
          </div>

          {/* BOUTON DIPLÔME / ATTESTATION */}
          <div className="pt-2">
            {diplomaUrl && typeof diplomaUrl === 'string' && diplomaUrl.trim().toLowerCase().startsWith('http') ? (
              <a
                href={diplomaUrl}
                target="_blank"
                rel="noopener noreferrer"
                className="inline-flex items-center gap-2 text-xs font-mono font-bold text-rose bg-rose-soft/50 hover:bg-rose-soft px-4 py-2 rounded-xl border border-line transition-all shadow-2xs"
              >
                Voir le diplôme / justificatif ↗
              </a>
            ) : (
              <span className="inline-flex items-center gap-2 text-xs font-mono font-medium text-muted bg-paper px-3.5 py-1.5 rounded-xl border border-line">
                Document à venir
              </span>
            )}
          </div>
        </div>

        {/* DÉTAILS DE LA FORMATION */}
        <div className="bg-surface p-6 sm:p-8 rounded-2xl border border-line shadow-2xs space-y-8">
          
          {/* PRÉSENTATION DU PROGRAMME */}
          {description && (
            <div>
              <h2 className="text-lg font-serif font-bold text-ink mb-3 border-b border-line pb-2">
                Présentation du programme
              </h2>
              <p className="text-sm text-muted leading-relaxed font-light whitespace-pre-line">
                {description}
              </p>
            </div>
          )}

          {/* PROJETS ACADÉMIQUES */}
          {keyProjects.length > 0 && (
            <div>
              <h2 className="text-lg font-serif font-bold text-ink mb-4 border-b border-line pb-2">
                Projets académiques & Réalisations
              </h2>
              <ul className="space-y-2.5">
                {keyProjects.map((proj: string, idx: number) => (
                  <li key={idx} className="flex items-start gap-3 text-sm text-muted font-light bg-paper p-3.5 rounded-xl border border-line">
                    <span aria-hidden="true" className="text-rose-bright font-bold">→</span>
                    <span>{proj}</span>
                  </li>
                ))}
              </ul>
            </div>
          )}

          {/* MATIÈRES & LANGAGES */}
          {courses.length > 0 && (
            <div>
              <h2 className="text-lg font-serif font-bold text-ink mb-4 border-b border-line pb-2">
                Matières & Compétences acquises
              </h2>
              <div className="flex flex-wrap gap-2">
                {courses.map((course: string, idx: number) => (
                  <span
                    key={idx}
                    className="bg-rose-soft/60 text-rose border border-line text-xs font-mono px-3 py-1.5 rounded-lg font-medium"
                  >
                    {course}
                  </span>
                ))}
              </div>
            </div>
          )}

          {/* OUTILS ET TECHNOLOGIES */}
          {tools.length > 0 && (
            <div>
              <h2 className="text-lg font-serif font-bold text-ink mb-4 border-b border-line pb-2">
                Outils & Environnements
              </h2>
              <div className="flex flex-wrap gap-2">
                {tools.map((tool: string, idx: number) => (
                  <span
                    key={idx}
                    className="bg-surface text-muted border border-line text-xs font-mono px-3 py-1.5 rounded-lg font-medium shadow-2xs"
                  >
                    {tool}
                  </span>
                ))}
              </div>
            </div>
          )}

        </div>

        {/* RETOUR BAS DE PAGE */}
        <div className="pt-4">
          <Link
            href="/education"
            className="inline-flex items-center gap-2 border border-line bg-surface hover:bg-rose-soft/40 text-rose text-xs font-mono px-6 py-3 rounded-xl transition-colors shadow-2xs font-bold"
          >
            ← Retour aux formations
          </Link>
        </div>

      </div>
    </div>
  );
}