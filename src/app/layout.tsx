import type { Metadata } from 'next'
import Navbar from '@/components/Navbar'
import Footer from '@/components/Footer'
import './globals.css'

export const metadata: Metadata = {
  // Adresse publique, nécessaire à l'image affichée quand le lien est partagé.
  metadataBase: new URL('https://ndieme-wade-portfolio.vercel.app'),
  title: 'Ndiémé Wade | Étudiante en informatique, IA & Data',
  description:
    'Portfolio de Ndiémé Wade, étudiante en 2e année à Epitech Nancy : projets d’IA, de data et de développement. Recherche un stage de 4 mois à partir d’avril 2027, avec alternance possible en septembre 2027. Mobilité en France et au Luxembourg.',
}

// Exécuté avant l'affichage pour éviter un éclair clair en mode sombre.
const themeScript = `(function(){try{var t=localStorage.getItem('theme');if(t==='dark'||(!t&&matchMedia('(prefers-color-scheme: dark)').matches))document.documentElement.classList.add('dark')}catch(e){}})()`

export default function RootLayout({
  children,
}: {
  children: React.ReactNode
}) {
  return (
    <html lang="fr" data-scroll-behavior="smooth" suppressHydrationWarning>
      <head>
        <script dangerouslySetInnerHTML={{ __html: themeScript }} />
      </head>
      <body className="antialiased">
        <Navbar />
        {children}
        <Footer />
      </body>
    </html>
  )
}
