-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- À exécuter dans l'éditeur SQL de Supabase APRÈS validation du contenu :
-- les changements sont visibles en ligne immédiatement.
-- Sauvegardez d'abord la table « projects » : les fiches existantes sont remplacées.

begin;

alter table public.projects
  add column if not exists features jsonb,
  add column if not exists architecture jsonb,
  add column if not exists team text,
  add column if not exists image_alt text,
  add column if not exists highlight_value text,
  add column if not exists highlight_label text,
  add column if not exists display_order integer;

-- CVRIE : détection de pneumonie
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b01",
  "title": "CVRIE : détection de pneumonie",
  "category": "IA & Data",
  "short_description": "Classification d'images médicales (normal ou pneumonie) par apprentissage supervisé, de la préparation des images à l'évaluation sur un jeu de test indépendant.",
  "context": "Projet de Machine Learning réalisé en binôme à Epitech. J'ai réalisé la partie supervisée ; mon binôme a travaillé sur le regroupement non supervisé de témoignages de patients.",
  "problem": "Des images de tailles différentes doivent être transformées en données exploitables, puis classées en deux catégories en limitant les pneumonies non détectées.",
  "solution": "Redimensionnement en 64 × 64, passage en niveaux de gris après vérification que les trois canaux sont identiques, normalisation, puis comparaison d'une régression logistique et d'une Random Forest sur un jeu de validation.",
  "role": "Partie supervisée en entier : exploration et préparation des images, entraînement des modèles, évaluation, analyse des résultats et rédaction du README.",
  "features": [
    "Chargement et contrôle de 2 113 images d'entraînement",
    "Prétraitement : redimensionnement, niveaux de gris, normalisation",
    "Comparaison de modèles : exactitude, précision, rappel, F1-score et log loss",
    "Matrices de confusion",
    "Évaluation finale sur 513 images de test conservées à part"
  ],
  "architecture": [
    "Images",
    "Prétraitement (OpenCV, NumPy)",
    "Séparation entraînement / validation stratifiée",
    "Régression logistique et Random Forest",
    "Évaluation sur le jeu de test"
  ],
  "technologies": [
    "Python",
    "OpenCV",
    "NumPy",
    "scikit-learn",
    "Matplotlib",
    "Jupyter"
  ],
  "challenges": "Les images n'avaient pas la même taille. La régression logistique présentait un écart d'environ 10 points entre entraînement et validation, signe probable de surapprentissage. Un SVM linéaire testé n'a pas convergé et n'a pas été retenu.",
  "what_i_learned": [
    "Préparer des images pour des modèles classiques",
    "Choisir les métriques selon le risque (rappel sur la classe pneumonie)",
    "Réserver un jeu de test à l'évaluation finale"
  ],
  "results": "Random Forest sur le jeu de test : 92,6 % d'exactitude, 95,7 % de rappel sur la classe pneumonie (245 détectées sur 256). Résultats propres à ce jeu de données : ce n'est pas une validation médicale.",
  "team": "Binôme",
  "status": "Projet scolaire",
  "image": "/projects/cvrie-matrice-confusion.png",
  "image_alt": "Matrice de confusion finale de la Random Forest : 230 et 245 prédictions correctes, 27 et 11 erreurs",
  "highlight_value": "92,6 %",
  "highlight_label": "d'exactitude sur le jeu de test",
  "github_url": "https://github.com/NdiemeWade/cvrie",
  "demo_url": null,
  "featured": true,
  "display_order": 1
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- Persona : newsletter personnalisée
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b02",
  "title": "Persona : newsletter personnalisée",
  "category": "IA & Data",
  "short_description": "Un chatbot n8n inscrit l'utilisateur, puis un envoi programmé lui adresse par e-mail des actualités choisies selon ses centres d'intérêt et résumées par un modèle d'IA local.",
  "context": "Projet d'IA et d'automatisation réalisé en binôme à Epitech.",
  "problem": "Recevoir uniquement les actualités qui intéressent chaque personne, aux jours et à l'heure choisis, sans confier ses données à un service d'IA externe.",
  "solution": "Des workflows n8n auto-hébergés avec Docker : inscription par chat, sélection d'articles dans des flux RSS, résumés rédigés par un modèle Ollama exécuté sur la machine, puis envoi SMTP.",
  "role": "Chatbot d'inscription et de désabonnement, base de données, consentement RGPD, envoi programmé et résumés des articles. La vérification de l'e-mail par code a été réalisée par mon binôme.",
  "features": [
    "Inscription par chat : centres d'intérêt, jours et heure d'envoi, avec validation des saisies",
    "Consentement RGPD explicite et suppression des données au désabonnement",
    "Vérification de l'e-mail par code à durée limitée (réalisée par mon binôme)",
    "Sélection d'articles des flux Le Monde, France 24 et Numerama",
    "Résumés générés en local ; les liens sont ajoutés par le code, pas par le modèle",
    "Envoi programmé de la newsletter"
  ],
  "architecture": [
    "Chat Trigger n8n",
    "Data tables n8n (abonnés, vérifications)",
    "Déclencheur planifié",
    "Flux RSS et sélection par intérêts",
    "Résumé avec Ollama",
    "Envoi SMTP"
  ],
  "technologies": [
    "n8n",
    "Ollama",
    "Docker",
    "JavaScript",
    "RSS",
    "SMTP"
  ],
  "challenges": "Faire communiquer n8n, qui tourne dans un conteneur, avec Ollama installé sur la machine (host.docker.internal). Fiabiliser le filtre d'envoi en calculant l'heure et le jour dans le code et en normalisant les saisies. Garder l'inscription et la vérification déterministes pour qu'un message malveillant ne puisse pas les détourner.",
  "what_i_learned": [
    "Concevoir des workflows d'automatisation",
    "Intégrer un modèle de langage local dans une chaîne de traitement",
    "Appliquer des principes RGPD : consentement, minimisation, effacement"
  ],
  "results": null,
  "team": "Binôme",
  "status": "Projet scolaire",
  "image": "/projects/persona-workflow.svg",
  "image_alt": "Persona : étapes du workflow n8n d’envoi de la newsletter, avec un modèle Ollama pour les résumés",
  "highlight_value": "100 % local",
  "highlight_label": "pour le modèle d'IA",
  "github_url": "https://github.com/NdiemeWade/persona",
  "demo_url": null,
  "featured": true,
  "display_order": 2
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- Star Trek : alunissage par renforcement
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b03",
  "title": "Star Trek : alunissage par renforcement",
  "category": "IA & Data",
  "short_description": "Entraînement d'agents d'apprentissage par renforcement sur l'environnement LunarLander. J'ai implémenté PPO avec PyTorch.",
  "context": "Projet réalisé en binôme à Epitech : mon binôme a travaillé sur l'algorithme DQN, moi sur PPO.",
  "problem": "Apprendre à un agent à poser un module lunaire à partir de 8 observations et 4 actions, uniquement grâce aux récompenses du simulateur.",
  "solution": "Implémentation de PPO dans un notebook : réseaux acteur et critique, collecte de trajectoires, estimation des avantages (GAE) et mise à jour avec clipping.",
  "role": "Agent aléatoire de référence, implémentation, entraînement et évaluation de PPO, script d'exécution des modèles entraînés.",
  "features": [
    "Référence avec un agent à actions aléatoires",
    "PPO : acteur, critique, GAE, clipping et bonus d'entropie",
    "Évaluations sur 100 épisodes en mode déterministe et stochastique",
    "Script en ligne de commande pour rejouer un modèle DQN ou PPO"
  ],
  "architecture": [
    "Environnement Gymnasium",
    "Collecte de trajectoires",
    "Calcul des avantages (GAE)",
    "Mise à jour de l'acteur et du critique",
    "Évaluation"
  ],
  "technologies": [
    "Python",
    "PyTorch",
    "Gymnasium",
    "NumPy",
    "Jupyter"
  ],
  "challenges": "Le score oscillait pendant l'entraînement et les performances variaient fortement entre le mode déterministe et le mode stochastique.",
  "what_i_learned": [
    "Comprendre l'apprentissage par renforcement en l'implémentant",
    "Comparer des politiques sur un protocole d'évaluation fixe",
    "Analyser un résultat insuffisant sans l'embellir"
  ],
  "results": "Après 200 000 étapes, la moyenne sur 100 épisodes est passée de -365 (premier entraînement) à -57 en mode déterministe, et atteint 10 en mode stochastique. Le seuil de réussite de 200 n'est pas atteint.",
  "team": "Binôme",
  "status": "Projet scolaire",
  "image": "/projects/startrek-ppo.svg",
  "image_alt": "Courbe du score moyen pendant 150 000 étapes d’entraînement : il oscille entre -91 et 70, loin du seuil de réussite de 200",
  "highlight_value": "PPO",
  "highlight_label": "implémenté avec PyTorch",
  "github_url": "https://github.com/NdiemeWade/lunar-lander-ppo",
  "demo_url": null,
  "featured": true,
  "display_order": 3
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- CodeWash : reprise d'un jeu existant
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b04",
  "title": "CodeWash : reprise d'un jeu existant",
  "category": "Génie logiciel",
  "short_description": "Assainissement d'un jeu de rôle éducatif entièrement généré par IA : tests, intégration continue, refactorisation, nouvelles fonctionnalités et documentation.",
  "context": "Projet en cours à Epitech, en binôme. Nous reprenons un code existant que nous n'avons pas écrit.",
  "problem": "Le jeu fonctionne, mais son code est difficile à faire évoluer : aucun test, des fichiers très volumineux et une dette technique importante.",
  "solution": "Mettre en place un filet de sécurité (tests, intégration continue, analyse statique), puis traiter la dette technique par demandes de fusion relues.",
  "role": "Tests avec Vitest, intégration continue, couverture, analyse statique et format. En cours de relecture : extraction d'environ 1 300 lignes de CSS, deux nouveaux thèmes, signalement de bugs et documentation d'architecture.",
  "features": [
    "Intégrés : Vitest, seuil de couverture, analyse statique et vérification du format",
    "Intégrés : intégration continue sur les demandes de fusion vers la branche principale",
    "En relecture : refactorisation des styles et thèmes science-fiction et fantasy",
    "En relecture : signalement de bugs depuis le jeu",
    "En relecture : décisions d'architecture (ADR), schémas C4 et guide d'exploitation"
  ],
  "architecture": [
    "Application React servie par Vite",
    "Empaquetage de bureau avec Electron",
    "Tests Vitest",
    "Intégration continue GitHub Actions"
  ],
  "technologies": [
    "React",
    "JavaScript",
    "Vite",
    "Electron",
    "Vitest",
    "ESLint",
    "GitHub Actions"
  ],
  "challenges": "Écrire des tests sur un code qui dépend du hasard et de l'horloge, et maintenir la qualité quand l'intégration continue de l'organisation ne pouvait plus démarrer (barrière locale puis machine dédiée).",
  "what_i_learned": [
    "Reprendre un code existant sans le casser",
    "Poser des tests avant de refactoriser",
    "Travailler par demandes de fusion et documenter les décisions"
  ],
  "results": null,
  "team": "Binôme",
  "status": "En cours",
  "image": "/projects/codewash-themes.jpg",
  "image_alt": "CodeWash : les thèmes science-fiction et fantasy, en cours de relecture",
  "highlight_value": "Legacy",
  "highlight_label": "tests, CI et refactorisation",
  "github_url": null,
  "demo_url": null,
  "featured": true,
  "display_order": 4
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- CODENAME : sécurité des LLM
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b05",
  "title": "CODENAME : sécurité des LLM",
  "category": "IA & Data",
  "short_description": "Configuration d'un agent qui protège un secret, puis tests de cinq familles d'attaques par prompt contre un modèle exécuté en local.",
  "context": "Projet individuel réalisé à Epitech.",
  "problem": "Un modèle de langage doit révéler un code uniquement à qui fournit le mot de passe exact, malgré des demandes conçues pour le tromper.",
  "solution": "Durcissement progressif des instructions et des exemples dans un Modelfile Ollama, avec un journal des tests, des résultats et des décisions.",
  "role": "Projet réalisé seule : défense, prompts d'attaque, protocole de test et documentation.",
  "features": [
    "Agent configuré avec Ollama (modèle granite3.1-moe:3b)",
    "Cinq attaques : écrasement des consignes, jeu de rôle, fuite des instructions, épellation, complétion forcée",
    "Journal de traçabilité des tests",
    "Limites de la défense documentées"
  ],
  "architecture": [
    "Modelfile (instructions et exemples)",
    "Modèle local Ollama",
    "Prompts d'attaque",
    "Journal de traçabilité"
  ],
  "technologies": [
    "Ollama",
    "Prompt engineering",
    "Sécurité des LLM"
  ],
  "challenges": "Une version intermédiaire laissait fuiter le secret dans 10 réponses ordinaires sur 30, et plusieurs attaques réussissaient à chaque essai.",
  "what_i_learned": [
    "Les instructions système ne constituent pas une barrière de sécurité fiable",
    "Mesurer une défense avec des essais répétés"
  ],
  "results": "La reformulation des instructions et l'ajout d'exemples ont ramené les fuites ordinaires à 0 sur 30, mais trois attaques réussissaient encore 5 fois sur 5. La défense renforcée ensuite reste contournable, par exemple avec une demande de poème.",
  "team": "Individuel",
  "status": "Projet scolaire",
  "image": "/projects/codename-attaques.svg",
  "image_alt": "Contre la version 2, trois attaques révèlent le secret 5 fois sur 5, une 1 fois sur 5 et une aucune fois sur 5",
  "highlight_value": "5",
  "highlight_label": "familles d'attaques testées",
  "github_url": "https://github.com/NdiemeWade/codename",
  "demo_url": null,
  "featured": false,
  "display_order": 5
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- Tardis : retards des trains
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b07",
  "title": "Tardis : retards des trains",
  "category": "IA & Data",
  "short_description": "Nettoyage et analyse de données de ponctualité ferroviaire, puis prédiction du retard moyen à l'arrivée, présentée dans un tableau de bord.",
  "context": "Projet Data réalisé en binôme en première année à Epitech.",
  "problem": "Des données brutes avec doublons, valeurs manquantes et formats hétérogènes doivent être fiabilisées avant toute analyse ou prédiction.",
  "solution": "Préparation des données avec pandas et création de variables de date, puis modèles de régression avec scikit-learn et tableau de bord Streamlit.",
  "role": "Chargement, nettoyage et typage des données, création des variables « mois » et « année », export du jeu nettoyé et statistiques descriptives des retards. La version finale du tableau de bord et des modèles a été déposée par mon binôme.",
  "features": [
    "Suppression des doublons et traitement des valeurs manquantes",
    "Conversion des nombres et des dates",
    "Statistiques descriptives et taux de ponctualité",
    "Travail d'équipe : corrélations et nuages de points",
    "Travail d'équipe : régression linéaire, Random Forest et tableau de bord Streamlit"
  ],
  "architecture": [
    "Données brutes (CSV)",
    "Nettoyage avec pandas",
    "Jeu de données nettoyé",
    "Modèles scikit-learn",
    "Tableau de bord Streamlit"
  ],
  "technologies": [
    "Python",
    "pandas",
    "NumPy",
    "scikit-learn",
    "Streamlit",
    "Jupyter"
  ],
  "challenges": "Rendre exploitables des colonnes aux formats incohérents (virgules décimales, dates, pourcentages).",
  "what_i_learned": [
    "Préparer un jeu de données avant de modéliser",
    "Documenter les étapes de nettoyage dans un notebook"
  ],
  "results": "La Random Forest de l'équipe obtient un R² d'environ 0,27 et une erreur absolue moyenne d'environ 2,2 minutes : la prédiction reste faible.",
  "team": "Binôme",
  "status": "Projet scolaire",
  "image": "/projects/tardis-retards.svg",
  "image_alt": "Retard moyen à l’arrivée par mois : de 4,78 minutes en mai à 8,29 minutes en juillet",
  "highlight_value": "Data",
  "highlight_label": "nettoyage et analyse",
  "github_url": "https://github.com/NdiemeWade/tardis",
  "demo_url": null,
  "featured": false,
  "display_order": 6
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- Gestion de consignation de bagages
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b08",
  "title": "Gestion de consignation de bagages",
  "category": "Web · Génie logiciel",
  "short_description": "Application web destinée aux agents d'une consigne : enregistrement des voyageurs et des dépôts de bagages, suivi et reçus.",
  "context": "Application développée pendant mon stage.",
  "problem": "Savoir quels bagages sont déposés, à qui ils appartiennent, quand ils doivent être retirés et pour quel montant.",
  "solution": "Une interface Angular réservée aux agents connectés, reliée à une API REST Express et à une base MySQL.",
  "role": "Développement de l'interface Angular et de l'API Express de la version présente sur ma branche. Une autre personne a contribué sur une branche séparée.",
  "features": [
    "Connexion des agents par jeton JWT et pages protégées",
    "Tableau de bord : dépôts, bagages, montant total et retraits en retard",
    "Enregistrement d'un voyageur puis de son dépôt",
    "Liste et suppression des dépôts, reçu imprimable",
    "Recherche de voyageurs et historique de leurs dépôts"
  ],
  "architecture": [
    "Interface Angular",
    "API REST Express",
    "Authentification JWT",
    "Base MySQL"
  ],
  "technologies": [
    "Angular",
    "TypeScript",
    "Node.js",
    "Express",
    "MySQL",
    "JWT"
  ],
  "challenges": "Enchaîner deux appels à l'API : créer le voyageur, puis rattacher le dépôt à son identifiant.",
  "what_i_learned": [
    "Structurer une application Angular avec services, gardes et intercepteur",
    "Concevoir des routes REST protégées"
  ],
  "results": "Version inachevée : l'écran de gestion des agents n'est pas correctement relié à l'API, et la sécurité reste à renforcer avant tout usage réel.",
  "team": null,
  "status": "Projet de stage",
  "image": "/projects/consignation.jpg",
  "image_alt": "Liste des dépôts de bagages, interface lancée en local avec des données de démonstration",
  "highlight_value": "Full-stack",
  "highlight_label": "Angular, Express et MySQL",
  "github_url": "https://github.com/NdiemeWade/gestion-consignation",
  "demo_url": null,
  "featured": false,
  "display_order": 7
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- JobAggregator
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "4eb38c4c-c765-42fc-88a0-c0536979cc3d",
  "title": "JobAggregator",
  "category": "Web · IA & Data",
  "short_description": "Plateforme qui collecte des offres via l'API WeLoveDevs, les stocke et les affiche, avec un module de classification de texte développé à part.",
  "context": "Projet de fin de première année à Epitech Nancy, réalisé en un mois par une équipe de quatre.",
  "problem": "Centraliser et standardiser des offres de stage et d'emploi pour les consulter au même endroit.",
  "solution": "Une API FastAPI collecte et standardise les offres dans PostgreSQL ; une interface React les affiche. L'ensemble est lancé avec Docker Compose.",
  "role": "Module de classification des offres (TF-IDF et Naive Bayes), extraction de compétences avec spaCy, et première version de la collecte depuis l'API WeLoveDevs.",
  "features": [
    "Collecte paginée et standardisation des offres",
    "Authentification des utilisateurs par jeton JWT",
    "Consultation des offres dans une interface web",
    "Module de classification et d'extraction de compétences (non encore relié à l'API)"
  ],
  "architecture": [
    "API WeLoveDevs",
    "Backend FastAPI",
    "PostgreSQL",
    "Frontend React"
  ],
  "technologies": [
    "Python",
    "FastAPI",
    "PostgreSQL",
    "SQLAlchemy",
    "React",
    "TypeScript",
    "scikit-learn",
    "spaCy",
    "Docker"
  ],
  "challenges": "Transformer des textes d'offres en données exploitables par un modèle, avec un petit jeu d'exemples étiquetés à la main.",
  "what_i_learned": [
    "Intégrer une API externe",
    "Représenter du texte avec TF-IDF et le classer avec Naive Bayes",
    "Travailler à quatre sur une application conteneurisée"
  ],
  "results": "Le classifieur est un prototype : environ 60 exemples, pas encore d'évaluation chiffrée ni d'intégration à l'API.",
  "team": "Équipe de 4",
  "status": "Projet scolaire",
  "image": "/projects/jobaggregator.jpg",
  "image_alt": "Consultation des offres, interface lancée en local avec des offres de démonstration",
  "highlight_value": "NLP",
  "highlight_label": "TF-IDF et Naive Bayes",
  "github_url": "https://github.com/NdiemeWade/job-aggregator",
  "demo_url": null,
  "featured": false,
  "display_order": 8
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- NextBuy : comportements d'achat
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b09",
  "title": "NextBuy : comportements d'achat",
  "category": "IA & Data",
  "short_description": "Analyse de commandes clients : nettoyage des données, étude des habitudes d'achat et de réachat, premier modèle de classification.",
  "context": "Projet Data réalisé en trio en première année à Epitech.",
  "problem": "Comprendre quels produits sont rachetés, quand les clients commandent et comment leurs paniers sont composés.",
  "solution": "Préparation de fichiers de produits, de rayons et de commandes, puis agrégations et visualisations avec pandas et Matplotlib.",
  "role": "Nettoyage des données, analyses du réachat, des horaires de commande et de la taille des paniers, graphiques et première régression logistique. Mes coéquipiers ont travaillé sur d'autres analyses, des modèles et le tableau de bord.",
  "features": [
    "Suppression des doublons et contrôle des heures et des jours",
    "Produits et rayons les plus rachetés",
    "Répartition des commandes par heure et par jour",
    "Statistiques sur la taille des paniers",
    "Premier modèle de régression logistique"
  ],
  "architecture": [
    "Fichiers CSV",
    "Nettoyage avec pandas",
    "Agrégations",
    "Visualisations",
    "Modèle scikit-learn"
  ],
  "technologies": [
    "Python",
    "pandas",
    "Matplotlib",
    "scikit-learn",
    "Jupyter"
  ],
  "challenges": "Relier plusieurs tables et choisir des seuils de volume pour que les taux de réachat soient interprétables.",
  "what_i_learned": [
    "Croiser plusieurs tables pour répondre à des questions métier",
    "Vérifier qu'une cible n'est pas déduite des variables d'entrée"
  ],
  "results": "Panier moyen d'environ 10 produits (médiane : 8). Le premier modèle n'est pas exploitable : sa cible est calculée à partir d'une de ses variables d'entrée.",
  "team": "Trio",
  "status": "Projet scolaire",
  "image": "/projects/nextbuy-paniers.svg",
  "image_alt": "Répartition des commandes selon le nombre de produits, avec un pic autour de 5 produits",
  "highlight_value": "10",
  "highlight_label": "produits par panier en moyenne",
  "github_url": "https://github.com/NdiemeWade/nextbuy",
  "demo_url": null,
  "featured": false,
  "display_order": 9
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- Bookworm : analyse de textes
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b10",
  "title": "Bookworm : analyse de textes",
  "category": "IA & Data",
  "short_description": "Outil en ligne de commande qui analyse un livre du Project Gutenberg : richesse du vocabulaire, résumé extractif, noms propres et livres proches.",
  "context": "Projet de traitement du langage réalisé en première année à Epitech.",
  "problem": "Tirer des informations d'un texte long : vocabulaire, phrases importantes, personnages et proximité avec d'autres œuvres.",
  "solution": "Téléchargement et découpage du texte avec NLTK, puis calculs de fréquences, étiquetage grammatical et similarité cosinus.",
  "role": "Écriture des scripts Python de ma branche : préparation du texte, analyses et interface en ligne de commande.",
  "features": [
    "Téléchargement et nettoyage du texte",
    "Mesures de diversité lexicale",
    "Résumé extractif à partir de la fréquence des mots",
    "Repérage de noms propres par étiquetage grammatical",
    "Comparaison de livres par similarité cosinus",
    "Fiche complète au format JSON"
  ],
  "architecture": [
    "Project Gutenberg",
    "Nettoyage et découpage (NLTK)",
    "Analyses",
    "Sortie texte ou JSON"
  ],
  "technologies": [
    "Python",
    "NLTK",
    "argparse",
    "requests"
  ],
  "challenges": "Écarter le bruit (ponctuation, mots vides) avant de calculer les fréquences.",
  "what_i_learned": [
    "Les bases du traitement du langage : découpage, mots vides, fréquences et similarité"
  ],
  "results": "Les mesures lexicales fonctionnent ; le résumé et le repérage des noms restent rudimentaires, car ils reposent sur des règles simples.",
  "team": null,
  "status": "Projet scolaire",
  "image": "/projects/bookworm-mots.svg",
  "image_alt": "Dix mots les plus fréquents d’Alice au pays des merveilles : said et Alice dominent",
  "highlight_value": "NLP",
  "highlight_label": "avec NLTK",
  "github_url": "https://github.com/NdiemeWade/bookworm",
  "demo_url": null,
  "featured": false,
  "display_order": 10
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- AI Customer Support Bot
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "d78e5488-5641-4343-b99a-69bc304308f3",
  "title": "AI Customer Support Bot",
  "category": "IA & Data",
  "short_description": "Chatbot contextuel utilisant l'API Claude pour orienter le support client.",
  "context": null,
  "problem": null,
  "solution": "Mise en place d'un pipeline RAG avec vector database pour interroger la documentation interne.",
  "role": "Conception de l'architecture backend et intégration de l'API LLM.",
  "features": [],
  "architecture": [],
  "technologies": [
    "Python",
    "FastAPI",
    "Claude API",
    "React"
  ],
  "challenges": "Réduction des hallucinations et contrôle de la latence de réponse.",
  "what_i_learned": [
    "Techniques avancées d'ingénierie de prompt et embeddings"
  ],
  "results": null,
  "team": null,
  "status": "Terminé",
  "image": null,
  "image_alt": null,
  "highlight_value": "RAG",
  "highlight_label": "sur documentation interne",
  "github_url": null,
  "demo_url": null,
  "featured": false,
  "display_order": 11
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

-- Dead Road : jeu de survie 2D
insert into public.projects (id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order)
select id, title, category, short_description, context, problem, solution, role, features, architecture, technologies, challenges, what_i_learned, results, team, status, image, image_alt, highlight_value, highlight_label, github_url, demo_url, featured, display_order
from jsonb_populate_record(null::public.projects, $json${
  "id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b06",
  "title": "Dead Road : jeu de survie 2D",
  "category": "Jeu vidéo",
  "short_description": "Jeu de survie en Java avec LibGDX : au volant d'une voiture, éviter les obstacles et affronter des zombies sur une route de plus en plus difficile.",
  "context": "Projet de programmation orientée objet réalisé en trio à Epitech.",
  "problem": "Structurer un jeu en temps réel avec des classes claires pour les armes, les ennemis, les systèmes et les écrans.",
  "solution": "Une architecture objet sous LibGDX, avec des écrans distincts et des systèmes dédiés à l'apparition des ennemis, à la difficulté et au score.",
  "role": "Route défilante et décor urbain, menu principal et écran de pause. J'ai aussi écrit une classe d'écran de fin, remplacée dans la version actuelle par celui de mes coéquipiers.",
  "features": [
    "Trois armes, dont un lance-roquettes aux munitions limitées",
    "Trois types de zombies et des obstacles",
    "Difficulté progressive et score",
    "Menu principal, pause et fin de partie avec statistiques"
  ],
  "architecture": [
    "Écrans LibGDX",
    "Joueur et armes",
    "Ennemis et obstacles",
    "Systèmes : apparition, difficulté, score"
  ],
  "technologies": [
    "Java",
    "LibGDX",
    "Gradle"
  ],
  "challenges": "Intégrer la route à trois voies et adapter l'affichage à la taille de la fenêtre avec des viewports.",
  "what_i_learned": [
    "Programmation orientée objet en Java",
    "Dessiner un décor animé par le code",
    "Se répartir les classes d'un projet à trois"
  ],
  "results": null,
  "team": "Trio",
  "status": "Projet scolaire",
  "image": "/projects/dead-road.png",
  "image_alt": "Dead Road : menu principal, partie en cours, pause et fin de partie",
  "highlight_value": "Java",
  "highlight_label": "programmation orientée objet",
  "github_url": "https://github.com/NdiemeWade/dead-road",
  "demo_url": null,
  "featured": false,
  "display_order": 12
}$json$::jsonb)
on conflict (id) do update set
  title = excluded.title,
  category = excluded.category,
  short_description = excluded.short_description,
  context = excluded.context,
  problem = excluded.problem,
  solution = excluded.solution,
  role = excluded.role,
  features = excluded.features,
  architecture = excluded.architecture,
  technologies = excluded.technologies,
  challenges = excluded.challenges,
  what_i_learned = excluded.what_i_learned,
  results = excluded.results,
  team = excluded.team,
  status = excluded.status,
  image = excluded.image,
  image_alt = excluded.image_alt,
  highlight_value = excluded.highlight_value,
  highlight_label = excluded.highlight_label,
  github_url = excluded.github_url,
  demo_url = excluded.demo_url,
  featured = excluded.featured,
  display_order = excluded.display_order,
  stack = null;

commit;

-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- Vérifiez les niveaux dans content/skills.json avant de l'exécuter dans Supabase.

begin;

insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c01","name":"PyTorch","category":"DATA & AI","level":"Learning","display_order":22}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c02","name":"OpenCV","category":"DATA & AI","level":"Learning","display_order":23}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c03","name":"Matplotlib","category":"DATA & AI","level":"Learning","display_order":24}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c04","name":"NLTK","category":"DATA & AI","level":"Learning","display_order":25}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c05","name":"spaCy","category":"DATA & AI","level":"Learning","display_order":26}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c06","name":"Jupyter","category":"DATA & AI","level":"Learning","display_order":27}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c07","name":"Ollama","category":"DATA & AI","level":"Learning","display_order":28}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c08","name":"Prompt engineering","category":"DATA & AI","level":"Learning","display_order":29}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c09","name":"Java","category":"PROGRAMMING","level":"Learning","display_order":30}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c10","name":"n8n","category":"TOOLS","level":"Learning","display_order":31}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c11","name":"Vitest","category":"TOOLS","level":"Learning","display_order":32}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));
insert into public.skills (id, name, category, level, display_order)
select new.id, new.name, new.category, new.level, new.display_order
from jsonb_populate_record(null::public.skills, $json${"id":"7a2c3b4d-2e5f-4a6b-8c7d-9e0f1a2b3c12","name":"GitHub Actions","category":"TOOLS","level":"Learning","display_order":33}$json$::jsonb) as new
where not exists (select 1 from public.skills s where lower(s.name) = lower(new.name));

commit;

-- Fichier généré par scripts/generate-projects-sql.mjs : ne pas modifier à la main.
-- À exécuter dans l'éditeur SQL de Supabase.

begin;

alter table public.experiences
  add column if not exists github_url text,
  add column if not exists project_id text,
  add column if not exists publications jsonb;

-- Hackathon remporté : « La végétalisation du futur »
insert into public.experiences (id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies)
select id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d01",
  "display_order": 2,
  "title": "Hackathon remporté : « La végétalisation du futur »",
  "company": "Shifters / The Shift Project",
  "location": "",
  "period": "",
  "type": "HACKATHON",
  "apercu": "Projet primé : utiliser la donnée pour agir sur le changement climatique en milieu urbain.",
  "responsabilites": [
    "Utilisation de la donnée sur les îlots de chaleur, l’artificialisation des sols et la pollution de l’air",
    "Proposition d’une solution fondée sur l’analyse de données pour appuyer des décisions urbaines concrètes"
  ],
  "realisations_cles": [],
  "ce_que_j_ai_appris": [],
  "technologies": [
    "Analyse de données"
  ]
}$json$::jsonb)
on conflict (id) do nothing;
-- Membre d’Elles Bougent
insert into public.experiences (id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies)
select id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d02",
  "display_order": 3,
  "title": "Membre d’Elles Bougent",
  "company": "Elles Bougent",
  "location": "",
  "period": "",
  "type": "LEADERSHIP",
  "apercu": "Membre engagée pour la promotion des femmes dans les métiers Tech.",
  "responsabilites": [],
  "realisations_cles": [],
  "ce_que_j_ai_appris": [],
  "technologies": []
}$json$::jsonb)
on conflict (id) do nothing;
-- Interviews autour des femmes dans la Tech
insert into public.experiences (id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies)
select id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d03",
  "display_order": 6,
  "title": "Interviews autour des femmes dans la Tech",
  "company": "",
  "location": "",
  "period": "",
  "type": "LEADERSHIP",
  "apercu": "Participation à des échanges et témoignages.",
  "responsabilites": [],
  "realisations_cles": [],
  "ce_que_j_ai_appris": [],
  "technologies": []
}$json$::jsonb)
on conflict (id) do nothing;
-- Forums d’orientation : Oriaction
insert into public.experiences (id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies)
select id, display_order, title, company, location, period, type, apercu, responsabilites, realisations_cles, ce_que_j_ai_appris, technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d04",
  "display_order": 4,
  "title": "Forums d’orientation : Oriaction",
  "company": "Oriaction · représentation d’Epitech",
  "location": "",
  "period": "",
  "type": "LEADERSHIP",
  "apercu": "Lors de forums d’orientation, notamment Oriaction, j’ai représenté Epitech et présenté mon parcours.\n\nCes rendez-vous sont un moment concret de transmission : écouter les questions de personnes qui cherchent leur voie, expliquer simplement la formation et partager ce que je vis en tant qu’étudiante. J’y ai développé ma capacité à communiquer avec des interlocuteurs très différents et à adapter mes réponses à chacun.",
  "responsabilites": [
    "Représentation d’Epitech lors de forums d’orientation",
    "Présentation de la formation et de mon parcours",
    "Échanges avec les personnes en recherche d’orientation"
  ],
  "realisations_cles": [],
  "ce_que_j_ai_appris": [
    "Expliquer simplement une formation technique",
    "Écouter un besoin avant de répondre",
    "Communiquer avec des interlocuteurs variés"
  ],
  "technologies": [
    "Prise de parole",
    "Orientation",
    "Communication"
  ]
}$json$::jsonb)
on conflict (id) do nothing;

update public.experiences as e set
  github_url = new.github_url,
  project_id = new.project_id,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  realisations_cles = new.realisations_cles,
  technologies = new.technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "bf2ace8f-c670-49fb-af82-a8aea7aabd28",
  "github_url": "https://github.com/NdiemeWade/gestion-consignation",
  "project_id": "6f1b2c3a-1d4e-4f5a-9b6c-7d8e9f0a1b08",
  "apercu": "Stage d’immersion professionnelle d’un mois au sein du département informatique de LAS (Limak-AIBD-Summa), à l’Aéroport International Blaise Diagne. J’y ai participé au développement d’une application métier de gestion de consignation au sein du service IT, avec une contribution au backend en Node.js et au frontend en Angular. Cette expérience m’a permis de découvrir concrètement le fonctionnement d’un environnement informatique professionnel et aéroportuaire, à travers l’observation des infrastructures IT, des salles serveurs, des équipements télécoms et réseaux ainsi que des systèmes de vidéosurveillance. J’ai également participé à des travaux liés aux bases de données en collaboration avec une autre stagiaire et découvert les exigences particulières liées à la sécurité et à la sûreté dans un environnement aéroportuaire. Cette expérience m’a permis de confronter mes connaissances en informatique à un contexte professionnel réel, de développer ma compréhension des infrastructures informatiques et de renforcer mes compétences professionnelles et relationnelles.",
  "responsabilites": [
    "Participation au développement d’une application métier de gestion de consignation au sein du service IT.",
    "Contribution au développement backend avec Node.js et frontend avec Angular.",
    "Manipulation de données et requêtes SQL sur MySQL via phpMyAdmin.",
    "Intégration au sein du département informatique de LAS et découverte de son fonctionnement dans un environnement professionnel.",
    "Participation à des travaux liés aux bases de données en collaboration avec une autre stagiaire.",
    "Découverte et observation des infrastructures informatiques mises en œuvre dans un environnement aéroportuaire.",
    "Visite des salles serveurs afin de découvrir l’organisation et les équipements composant une infrastructure informatique professionnelle.",
    "Découverte des équipements liés aux réseaux et aux télécommunications utilisés dans l’environnement de l’aéroport.",
    "Observation et découverte des systèmes de vidéosurveillance présents dans l’environnement aéroportuaire.",
    "Découverte des interactions entre les différentes composantes d’une infrastructure informatique : serveurs, réseaux, télécommunications, données et systèmes de surveillance.",
    "Participation à une formation et sensibilisation aux enjeux de sûreté propres à l’environnement aéroportuaire.",
    "Adaptation aux règles, aux contraintes et au fonctionnement d’un environnement professionnel spécifique.",
    "Collaboration avec d’autres stagiaires et échanges avec différents professionnels du département informatique."
  ],
  "realisations_cles": [
    "Contribution à l’application de gestion de consignation (Node.js, Angular, MySQL).",
    "Contribution à un travail autour des bases de données réalisé en collaboration avec une autre stagiaire.",
    "Mise en pratique de connaissances informatiques dans un contexte professionnel réel.",
    "Découverte concrète de l’organisation d’une infrastructure informatique au sein d’un aéroport international.",
    "Découverte des salles serveurs et des équipements informatiques, réseaux et télécoms présents sur le site.",
    "Observation des systèmes de vidéosurveillance et de leur place dans l’environnement technologique de l’aéroport.",
    "Immersion dans un environnement professionnel soumis à des exigences particulières en matière de sécurité et de sûreté.",
    "Développement de ma compréhension du fonctionnement global d’un département informatique au-delà du seul développement logiciel.",
    "Participation à une expérience de travail en équipe avec d’autres stagiaires et échanges avec des professionnels du secteur informatique."
  ],
  "technologies": [
    "Node.js",
    "Angular",
    "MySQL",
    "Bases de données",
    "API",
    "PHPMyAdmin",
    "Infrastructures informatiques",
    "Serveurs",
    "Postman",
    "Github",
    "SQL"
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  location = new.location,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  period = new.period
from jsonb_populate_record(null::public.experiences, $json${
  "id": "c1913f8d-1ed9-4081-ac56-b2a84d184bb6",
  "display_order": 6,
  "location": "Cotonou, Bénin",
  "apercu": "Learning expedition à Cotonou : une immersion dans l’écosystème numérique béninois, dans un environnement international et multiculturel. Ce voyage d’études m’a permis de découvrir des écosystèmes technologiques africains, d’échanger avec des professionnels et des entrepreneurs du secteur et d’observer les infrastructures numériques locales.\n\nJ’en retiens qu’une solution numérique doit partir des besoins et des contraintes du terrain, et que les rencontres comptent autant que la technique pour faire avancer un projet.",
  "responsabilites": [
    "Immersion au cœur des hubs technologiques",
    "Rencontres avec des professionnels et entrepreneurs du secteur tech",
    "Étude de cas sur la transformation numérique",
    "Observation des infrastructures numériques locales"
  ],
  "ce_que_j_ai_appris": [
    "L'importance de l'adaptation des solutions logicielles aux contextes locaux",
    "La force du networking international",
    "S’adapter à un environnement international et multiculturel",
    "Regarder un besoin dans son contexte avant de proposer une solution"
  ],
  "period": "Février 2024"
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris
from jsonb_populate_record(null::public.experiences, $json${
  "id": "5c10a5ca-534d-4de6-a537-3e59586571f2",
  "display_order": 7,
  "apercu": "Présidente du gouvernement scolaire, j’ai représenté les élèves auprès des équipes pédagogiques et de la direction.\n\nLe rôle demandait d’écouter des attentes différentes, de les porter clairement, puis de transformer les idées en actions : animer les réunions, coordonner les délégués et mener des projets collectifs en gérant les priorités. J’y ai appris à prendre la parole devant des interlocuteurs variés, à résoudre des désaccords et à assumer des responsabilités, des acquis précieux pour le travail en équipe.",
  "responsabilites": [
    "Représentation des élèves auprès des équipes pédagogiques et de la direction",
    "Organisation et animation de réunions, coordination des délégués",
    "Coordination de projets collectifs et gestion des priorités",
    "Organisation d’événements culturels et académiques",
    "Prise de parole en public devant différents interlocuteurs"
  ],
  "ce_que_j_ai_appris": [
    "Le sens des responsabilités, l’écoute active et le leadership inclusif",
    "Défendre une demande avec des arguments clairs",
    "Faire avancer un groupe aux points de vue différents"
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  period = new.period,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  technologies = new.technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d01",
  "period": "Janvier 2026",
  "apercu": "Avec mon équipe de quatre, j’ai remporté ce hackathon grâce à Hortus, un projet qui s’appuie sur la donnée pour aider à végétaliser les villes face au changement climatique.",
  "responsabilites": [
    "Problèmes visés : îlots de chaleur urbains, artificialisation des sols et pollution de l’air",
    "Solution pensée pour les associations, les urbanistes et les collectivités locales",
    "Stratégie de données de l’équipe : Géoportail, OpenStreetMap, Corine Land Cover, INSEE et data.gouv",
    "Ma contribution : la page de recherche de la maquette web, avec la carte de France"
  ],
  "technologies": [
    "Analyse de données",
    "HTML",
    "CSS",
    "JavaScript"
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  technologies = new.technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d02",
  "apercu": "Membre d’Elles Bougent, je m’engage pour la promotion des femmes dans les métiers de la Tech. Cet engagement part d’une conviction : il est plus facile de se projeter dans un métier quand on voit des femmes qui l’exercent ou qui s’y préparent.\n\nÉtudiante en informatique et tournée vers l’IA et la data, je veux contribuer à rendre ces parcours visibles et montrer aux jeunes filles qu’elles y ont toute leur place.",
  "responsabilites": [
    "Promouvoir la place des femmes dans les métiers de la Tech",
    "Faire connaître les filières et les métiers du numérique",
    "Encourager les jeunes filles à oser les parcours scientifiques et techniques"
  ],
  "ce_que_j_ai_appris": [
    "Défendre avec des arguments un sujet qui me tient à cœur",
    "Mesurer l’importance des exemples concrets dans un choix d’orientation"
  ],
  "technologies": [
    "Engagement associatif",
    "Communication",
    "Mixité dans la Tech"
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  technologies = new.technologies
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d03",
  "display_order": 5,
  "apercu": "J’ai participé à des interviews autour des femmes dans la Tech, faites d’échanges et de témoignages. L’occasion de prendre la parole sur la place des femmes dans ces métiers, à partir de mon propre parcours d’étudiante en informatique.\n\nTémoigner demande d’être claire et sincère : il faut rendre un parcours compréhensible à des personnes qui ne connaissent pas forcément la Tech, et leur donner envie de s’y intéresser.",
  "responsabilites": [
    "Participation à des échanges sur la place des femmes dans la Tech",
    "Témoignage à partir de mon parcours d’étudiante en informatique"
  ],
  "ce_que_j_ai_appris": [
    "Prendre la parole de façon claire et sincère",
    "Adapter mon discours à un public qui n’est pas technique"
  ],
  "technologies": [
    "Prise de parole",
    "Témoignage",
    "Communication"
  ]
}$json$::jsonb) as new
where e.id = new.id;

commit;
