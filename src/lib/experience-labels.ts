const LABELS: Record<string, string> = {
  INTERNSHIP: 'Stage',
  LEADERSHIP: 'Engagement',
  'PROJET INTERNATIONAL': 'Voyage d’études',
  HACKATHON: 'Hackathon remporté',
}

/** Libellé affiché pour le type d'une expérience : seul un stage est une expérience en entreprise. */
export const experienceLabel = (type: string) => LABELS[type.toUpperCase()] ?? type
