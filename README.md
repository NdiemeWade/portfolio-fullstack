# Portfolio de Ndiémé Wade

Portfolio d'une étudiante en 2e année de Bachelor Informatique à Epitech Nancy, orientée vers l'intelligence artificielle et la data.

## Fonctionnalités

- Accueil, à propos, compétences, projets et fiches détaillées, expériences, formation, certifications et contact ;
- contenu géré dans Supabase ;
- filtres des projets par domaine ;
- formulaire de contact envoyé par e-mail avec Resend ;
- affichage adapté au téléphone, à la tablette et à l'ordinateur.

## Technologies

Next.js (App Router), React, TypeScript, Tailwind CSS 4, Supabase, Resend. Déploiement sur Vercel.

## Architecture

```text
content/                brouillon des projets, compétences et expériences
scripts/                génération des scripts SQL et des figures
supabase/               mise à jour des tables Supabase
src/app/                pages et API de contact
src/components/         composants d'interface
src/lib/                accès aux données et réglages du site (coordonnées, disponibilité)
```

## Installation

Prérequis : Node.js 20.9 ou plus.

```bash
npm ci
```

Créez un fichier `.env.local`, qui ne doit jamais être versionné :

```env
NEXT_PUBLIC_SUPABASE_URL=
NEXT_PUBLIC_SUPABASE_ANON_KEY=
RESEND_API_KEY=
```

## Utilisation

```bash
npm run dev      # développement, sur http://localhost:3000
npm run lint
npm run build
npm start
```

## Mettre à jour le contenu

1. Modifiez `content/projects.json` ou `content/skills.json` (ajouts de compétences) ou `content/experiences.json`.
2. Prévisualisez ce contenu sans toucher à la base : ajoutez `CONTENT_SOURCE=local` dans `.env.local`, puis lancez `npm run dev`.
3. Générez les scripts : `node scripts/generate-projects-sql.mjs`.
4. Après relecture, exécutez le script voulu du dossier `supabase/` dans l'éditeur SQL de Supabase. Les changements sont visibles en ligne immédiatement.

Sans `CONTENT_SOURCE=local`, le site lit tout dans Supabase.

## Perspectives d'amélioration

- Ajouter des captures d'écran aux fiches projet ;
- harmoniser le style des pages formation, certifications et expériences ;
- limiter la fréquence d'envoi du formulaire de contact.

## Déploiement

Chaque envoi sur la branche `main` est publié automatiquement par Vercel.
