import { NextResponse } from 'next/server'
import { Resend } from 'resend'
import { SITE } from '@/lib/site'

const EMAIL_PATTERN = /^[^\s@]+@[^\s@]+\.[^\s@]+$/

const escapeHtml = (value: string) =>
  value.replace(
    /[&<>"']/g,
    (c) => ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' })[c]!,
  )

const field = (value: unknown) => (typeof value === 'string' ? value.trim() : '')

const fail = (error: string, status: number) => NextResponse.json({ error }, { status })

export async function POST(request: Request) {
  const body = await request.json().catch(() => null)
  if (!body || typeof body !== 'object') return fail('Requête invalide.', 400)

  // Un robot remplit le champ caché : on répond sans rien envoyer.
  if (field(body.website)) return NextResponse.json({ success: true })

  const name = field(body.name)
  const email = field(body.email)
  const message = field(body.message)
  const subject = field(body.subject).replace(/[\r\n]+/g, ' ')

  if (!name || !email || !message) return fail('Tous les champs sont requis.', 400)
  if (!EMAIL_PATTERN.test(email)) return fail('Adresse e-mail invalide.', 400)
  if (name.length > 100 || email.length > 200 || subject.length > 150 || message.length > 5000) {
    return fail('Un des champs est trop long.', 400)
  }

  const unavailable = `Le message n’a pas pu être envoyé. Vous pouvez m’écrire à ${SITE.email}.`

  if (!process.env.RESEND_API_KEY) {
    console.error('RESEND_API_KEY est absente.')
    return fail(unavailable, 500)
  }

  try {
    const resend = new Resend(process.env.RESEND_API_KEY)
    // Resend renvoie l'erreur dans la réponse, sans lever d'exception.
    const { error } = await resend.emails.send({
      from: 'Portfolio Contact <onboarding@resend.dev>',
      to: SITE.email,
      replyTo: email,
      subject: subject
        ? `Portfolio — ${subject}`
        : `Nouveau message de ${name.replace(/[\r\n]+/g, ' ')} via le portfolio`,
      html: `
        <div style="font-family: sans-serif; padding: 20px; color: #2C1820;">
          <h2 style="color: #BE185D;">Nouveau message depuis ton portfolio</h2>
          <p><strong>Nom :</strong> ${escapeHtml(name)}</p>
          <p><strong>Email de l'expéditeur :</strong> ${escapeHtml(email)}</p>
          <p><strong>Sujet :</strong> ${escapeHtml(subject || '—')}</p>
          <hr style="border: none; border-top: 1px solid #F472B6; margin: 20px 0;" />
          <p><strong>Message :</strong></p>
          <p style="white-space: pre-wrap; background-color: #FAF7F8; padding: 15px; border-radius: 8px;">${escapeHtml(message)}</p>
        </div>
      `,
    })

    if (error) {
      console.error('Erreur Resend :', error)
      return fail(unavailable, 502)
    }

    return NextResponse.json({ success: true })
  } catch (error) {
    console.error("Erreur d'envoi e-mail :", error)
    return fail(unavailable, 500)
  }
}
