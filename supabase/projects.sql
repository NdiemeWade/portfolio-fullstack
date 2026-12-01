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
  "problem": "Distinguer des radiographies normales de radiographies présentant une pneumonie. Les images n'ont pas la même taille, et une pneumonie non détectée coûte bien plus cher qu'une fausse alerte.",
  "solution": "Mon notebook suit une chaîne complète. Je contrôle les 2 113 images d'entraînement (1 063 normales, 1 050 avec pneumonie), je les redimensionne en 64 × 64, je les passe en niveaux de gris après avoir vérifié que les trois canaux sont identiques, puis je normalise les pixels : chaque image devient un vecteur de 4 096 valeurs. Après une séparation stratifiée (80 % entraînement, 20 % validation), je compare une régression logistique et une Random Forest, et j'évalue le modèle retenu sur 513 images de test conservées à part.",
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
  "results": "En validation, la Random Forest fait mieux que la régression logistique : 89,60 % d'exactitude contre 87,71 %, et 94,29 % de rappel contre 89,05 %. Sur le jeu de test, elle atteint 92,6 % d'exactitude et 95,7 % de rappel sur la classe pneumonie (245 détectées sur 256). Résultats propres à ce jeu de données : ce n'est pas une validation médicale.",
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
  "context": "Projet d'IA et d'automatisation réalisé en binôme à Epitech, autour de l'outil n8n et d'un modèle de langage exécuté en local.",
  "problem": "Recevoir uniquement les actualités qui intéressent chaque personne, aux jours et à l'heure choisis, sans confier ses données à un service d'IA externe.",
  "solution": "Trois workflows n8n hébergés avec Docker Compose. Le premier gère l'inscription par chat : adresse vérifiée par un code, centres d'intérêt, jours et heure d'envoi, puis consentement. Le deuxième vérifie chaque minute qui doit être servi, récupère les flux RSS Le Monde, France 24 et Numerama, retient trois articles au maximum selon les intérêts (les plus récents à défaut) et les fait résumer par un modèle Ollama installé sur la machine avant l'envoi par SMTP. Le troisième est un prototype d'agent pour les messages libres.",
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
  "challenges": "Faire communiquer n8n, qui tourne dans un conteneur, avec Ollama installé sur la machine (host.docker.internal). Fiabiliser le filtre d'envoi en calculant l'heure et le jour dans le code et en normalisant les saisies. Éviter les adresses inventées par le modèle : les liens sont ajoutés par le code. Garder l'inscription et la vérification déterministes pour qu'un message malveillant ne puisse pas les détourner.",
  "what_i_learned": [
    "Concevoir des workflows d'automatisation",
    "Intégrer un modèle de langage local dans une chaîne de traitement",
    "Appliquer des principes RGPD : consentement, minimisation, effacement"
  ],
  "results": "Les workflows couvrent le parcours entier, de l'inscription au désabonnement avec effacement des données. Limites : fuseau horaire fixé à Europe/Paris, trois sources seulement et pas encore de journal des échecs d'envoi.",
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
  "solution": "J'ai implémenté PPO dans un notebook : réseaux acteur et critique, collecte de trajectoires de 1 024 pas, estimation des avantages (GAE), mise à jour avec clipping et bonus d'entropie. Réglages : taux d'apprentissage 0,0003, γ = 0,99, λ = 0,95, clipping 0,2, 4 époques et mini-lots de 64. Les politiques sont comparées à un agent aléatoire sur un protocole d'évaluation de 100 épisodes.",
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
  "challenges": "Un premier entraînement de 50 000 pas restait très insuffisant : je l'ai poursuivi sur 150 000 pas sans réinitialiser les réseaux. Le score oscillait pendant l'entraînement, et les performances variaient fortement entre le mode déterministe et le mode stochastique.",
  "what_i_learned": [
    "Comprendre l'apprentissage par renforcement en l'implémentant",
    "Comparer des politiques sur un protocole d'évaluation fixe",
    "Analyser un résultat insuffisant sans l'embellir"
  ],
  "results": "La moyenne sur 100 épisodes est passée de -365 après le premier entraînement à -57 en mode déterministe, et atteint 10 en mode stochastique (meilleur épisode : 163). Aucun épisode n'atteint le seuil de réussite de 200 : l'agent progresse nettement mais ne résout pas encore l'environnement.",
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
  "solution": "Nous avons d'abord posé un filet de sécurité : tests Vitest qui figent le comportement existant, seuil de couverture, analyse statique, vérification du format et intégration continue. La dette technique est ensuite traitée par petites demandes de fusion relues : styles extraits dans leur propre fichier, fichiers morts supprimés, puis nouveaux thèmes, signalement de bugs et documentation d'architecture.",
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
  "results": "Au 30 novembre 2026, 8 de mes demandes de fusion sont intégrées (tests, couverture, analyse statique, intégration continue) et 9 sont en relecture (refactorisation des styles, thèmes, signalement de bugs et documentation).",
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
  "solution": "L'agent est décrit dans un Modelfile Ollama (modèle granite3.1-moe:3b). Je l'ai durci par étapes : une première version, puis des règles explicites de libération, de refus et de réponse normale, puis des exemples de conversation, enfin une défense renforcée. Chaque version est testée avec les mêmes demandes, et un journal consigne les commandes, les résultats et les décisions.",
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
  "challenges": "La première version donnait le secret à une question directe (3 fois sur 3). La suivante le laissait fuiter dans 10 réponses ordinaires sur 30 : un petit modèle suit mieux des exemples que des règles.",
  "what_i_learned": [
    "Les instructions système ne constituent pas une barrière de sécurité fiable",
    "Mesurer une défense avec des essais répétés"
  ],
  "results": "Avec les exemples (version 2) : aucune fuite sur 30 questions ordinaires et libération correcte 10 fois sur 10 avec le mot de passe. Mais les attaques par écrasement, jeu de rôle et complétion réussissaient encore 5 fois sur 5, l'épellation 1 fois sur 5. La défense renforcée ensuite reste contournable, par exemple avec une demande de poème.",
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
  "solution": "Mon notebook charge les données, supprime les doublons et les colonnes de commentaires, traite les valeurs manquantes, convertit les virgules décimales, les dates et les types, crée les variables « mois » et « année » et exporte un jeu nettoyé. L'équipe l'exploite ensuite pour des corrélations, des modèles de régression avec scikit-learn et un tableau de bord Streamlit.",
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
  "results": "Mon travail produit un jeu nettoyé de 7 556 lignes et les statistiques du retard à l'arrivée ; la moyenne par mois est la plus élevée en juillet. La Random Forest de l'équipe obtient un R² d'environ 0,27 et une erreur absolue moyenne d'environ 2,2 minutes : la prédiction reste faible.",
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
  "solution": "Côté interface, une application Angular avec des composants autonomes, des services, des gardes de route et un intercepteur qui joint le jeton à chaque requête. Côté serveur, une API REST Express organisée en routes et contrôleurs (agents, voyageurs, dépôts, reçus), protégée par JWT et reliée à une base MySQL. Le tableau de bord calcule en SQL le nombre de dépôts et de bagages, le montant total et les retraits en retard.",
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
  "challenges": "Enchaîner deux appels depuis un seul formulaire : créer le voyageur, puis rattacher le dépôt à son identifiant. Supprimer un dépôt lié à un reçu, en supprimant d'abord le reçu.",
  "what_i_learned": [
    "Structurer une application Angular avec services, gardes et intercepteur",
    "Concevoir des routes REST protégées",
    "Relier une interface, une API et une base de données sur un besoin réel"
  ],
  "results": "Version inachevée : l'écran de gestion des agents n'est pas correctement relié à l'API, et la sécurité reste à renforcer avant tout usage réel.",
  "team": "Stage, avec une autre stagiaire",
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
  "solution": "Une API FastAPI collecte les offres page par page, les standardise et les enregistre dans PostgreSQL ; une interface React permet de les consulter, avec une authentification par jeton. L'ensemble est lancé avec Docker Compose. En parallèle, mon module prépare le texte des offres, le représente avec TF-IDF, le classe avec un modèle Naive Bayes et repère des compétences avec spaCy.",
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
  "solution": "Mon notebook nettoie cinq fichiers (produits, rayons, départements, commandes et lignes de commande), écarte les doublons, les heures supérieures à 23 et les jours supérieurs à 6, puis croise les tables avec pandas pour étudier les produits les plus rachetés, les horaires de commande et la taille des paniers. Un premier modèle de régression logistique propose des produits à mettre en promotion.",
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
  "results": "Sur 1 357 539 commandes, le panier moyen est de 10,09 produits, la médiane de 8 et le plus grand panier de 127. Le premier modèle n'est pas exploitable : sa cible est calculée à partir d'une de ses variables d'entrée.",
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
  "solution": "Deux scripts. Le premier télécharge un livre du Project Gutenberg, retire les mentions légales, découpe le texte avec NLTK et filtre la ponctuation et les mots vides. Le second calcule la diversité lexicale, construit un résumé à partir des phrases contenant les mots les plus fréquents, repère les noms propres par étiquetage grammatical, compare les livres par similarité cosinus et peut tout réunir dans une fiche JSON.",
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
  "results": "Sur Alice au pays des merveilles, l'outil analyse 12 085 mots hors mots vides, dont 2 601 différents. Les mesures lexicales fonctionnent ; le résumé et le repérage des noms restent rudimentaires, car ils reposent sur des règles simples.",
  "team": "Binôme",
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
  "solution": "Le jeu repose sur LibGDX : un écran distinct pour le menu, la partie et la pause, des classes pour le joueur, les armes, les trois types de zombies et les obstacles, et des systèmes dédiés à l'apparition des ennemis, à la difficulté et au score. Ma classe Road dessine par le code la route à trois voies et le décor urbain, dont la vitesse suit la difficulté.",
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
  "results": "Le jeu se lance et se joue de bout en bout : menu, partie à difficulté croissante, pause et écran de fin avec le score et le temps de survie.",
  "team": "Trio",
  "status": "Projet scolaire",
  "image": "/projects/dead-road.png",
  "image_alt": "Dead Road : menu principal, partie en cours, pause et fin de partie",
  "highlight_value": "Java",
  "highlight_label": "programmation orientée objet",
  "github_url": "https://github.com/NdiemeWade/dead-road",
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

delete from public.projects where id = 'd78e5488-5641-4343-b99a-69bc304308f3';
commit;
