import Contact from '@/components/Contact'

export const metadata = {
  title: 'Contact | Ndiémé Wade',
}

export default function ContactPage() {
  return (
    <main className="min-h-screen bg-surface">
      <Contact asPage />
    </main>
  )
}
