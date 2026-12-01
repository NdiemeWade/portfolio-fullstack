'use client'

import { useState, type FormEvent } from 'react'
import { SITE } from '@/lib/site'

const fieldClass =
  'w-full rounded-xl border border-line bg-surface px-4 py-3 text-sm text-ink focus:border-rose-bright'
const labelClass = 'mb-1 block text-sm font-semibold'

export default function ContactForm() {
  const [loading, setLoading] = useState(false)
  const [status, setStatus] = useState<{ type: 'success' | 'error'; msg: string } | null>(null)

  const handleSubmit = async (e: FormEvent<HTMLFormElement>) => {
    e.preventDefault()
    const form = e.currentTarget
    setLoading(true)
    setStatus(null)

    try {
      const res = await fetch('/api/contact', {
        method: 'POST',
        headers: { 'Content-Type': 'application/json' },
        body: JSON.stringify(Object.fromEntries(new FormData(form))),
      })
      const data = await res.json()

      if (res.ok && data.success) {
        setStatus({ type: 'success', msg: 'Message envoyé. Merci !' })
        form.reset()
      } else {
        setStatus({ type: 'error', msg: data.error || 'Le message n’a pas pu être envoyé.' })
      }
    } catch {
      setStatus({
        type: 'error',
        msg: `Erreur réseau. Vous pouvez m’écrire à ${SITE.email}.`,
      })
    } finally {
      setLoading(false)
    }
  }

  return (
    <form onSubmit={handleSubmit} className="space-y-4">
      <div className="grid grid-cols-1 gap-4 md:grid-cols-2">
        <div>
          <label htmlFor="name" className={labelClass}>
            Nom complet
          </label>
          <input
            id="name"
            name="name"
            type="text"
            required
            maxLength={100}
            autoComplete="name"
            className={fieldClass}
          />
        </div>
        <div>
          <label htmlFor="email" className={labelClass}>
            Adresse e-mail
          </label>
          <input
            id="email"
            name="email"
            type="email"
            required
            maxLength={200}
            autoComplete="email"
            className={fieldClass}
          />
        </div>
      </div>

      <div>
        <label htmlFor="subject" className={labelClass}>
          Sujet <span className="font-normal text-muted">(facultatif)</span>
        </label>
        <input id="subject" name="subject" type="text" maxLength={150} className={fieldClass} />
      </div>

      <div>
        <label htmlFor="message" className={labelClass}>
          Message
        </label>
        <textarea
          id="message"
          name="message"
          required
          rows={5}
          maxLength={5000}
          className={fieldClass}
        />
      </div>

      {/* Champ piège contre les robots : invisible pour les personnes. */}
      <input
        type="text"
        name="website"
        tabIndex={-1}
        autoComplete="off"
        aria-hidden="true"
        className="hidden"
      />

      <button type="submit" disabled={loading} className="btn btn-primary w-full disabled:opacity-50">
        {loading ? 'Envoi en cours…' : 'Envoyer le message →'}
      </button>

      <p
        role="status"
        className={`min-h-5 text-center text-sm font-semibold ${
          status?.type === 'success' ? 'text-emerald-700' : 'text-red-700'
        }`}
      >
        {status?.msg}
      </p>
    </form>
  )
}
