import ContactForm from '@/app/contact/ContactForm'
import { SITE } from '@/lib/site'

/** Section de contact, utilisée sur l'accueil et sur la page /contact. */
export default function Contact({ asPage = false }: { asPage?: boolean }) {
  const Title = asPage ? 'h1' : 'h2'

  const details = [
    { label: 'E-mail', value: SITE.email, href: `mailto:${SITE.email}` },
    { label: 'LinkedIn', value: 'Voir mon profil', href: SITE.linkedin },
    { label: 'GitHub', value: 'NdiemeWade', href: SITE.github },
    { label: 'Localisation', value: SITE.location },
  ]

  return (
    <section id="contact" className="border-t border-line bg-surface py-16">
      <div className="container-page grid grid-cols-1 items-start gap-12 lg:grid-cols-12">
        <div className="space-y-5 lg:col-span-5">
          <span className="eyebrow">Prenons contact</span>
          <Title className="font-serif text-3xl font-bold sm:text-5xl">
            Contact<span className="text-rose-bright">.</span>
          </Title>
          <p className="leading-relaxed text-muted">
            Vous proposez un stage ou une alternance en IA, data ou développement ? Écrivez-moi.
          </p>
          <p className="text-sm font-semibold text-rose">{SITE.availability}.</p>

          <dl className="space-y-3 pt-2">
            {details.map(({ label, value, href }) => (
              <div key={label} className="rounded-2xl border border-line bg-paper p-4">
                <dt className="text-xs font-bold text-rose">{label}</dt>
                <dd className="break-words text-sm font-semibold">
                  {href ? (
                    <a
                      href={href}
                      target={href.startsWith('http') ? '_blank' : undefined}
                      rel="noopener noreferrer"
                      className="hover:underline"
                    >
                      {value}
                    </a>
                  ) : (
                    value
                  )}
                </dd>
              </div>
            ))}
          </dl>
        </div>

        <div className="rounded-3xl border border-line bg-paper p-6 shadow-sm sm:p-8 lg:col-span-7">
          <ContactForm />
        </div>
      </div>
    </section>
  )
}
