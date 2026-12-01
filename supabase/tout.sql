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
  technologies = new.technologies,
  period = new.period,
  certificate_url = new.certificate_url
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
  ],
  "period": "16 juin – 15 juillet 2026",
  "certificate_url": "/documents/attestation-stage.jpg"
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  location = new.location,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  period = new.period,
  company = new.company,
  publications = new.publications
from jsonb_populate_record(null::public.experiences, $json${
  "id": "c1913f8d-1ed9-4081-ac56-b2a84d184bb6",
  "display_order": 6,
  "location": "Cotonou, Bénin",
  "apercu": "Lors de la Learning Expedition au Bénin avec Epitech Afrique, j’ai pris la parole aux côtés d’une autre étudiante pour partager notre vision de l’avenir de la tech dans le pays : une véritable opportunité de développement, d’innovation et d’emploi pour la jeunesse, avec des défis à relever en matière d’infrastructures et de connectivité.\n\nJ’ai notamment visité l’ASIN (Agence des Systèmes d’Information et du Numérique) et l’Open Park de Sèmè City, deux lieux qui montrent concrètement la dynamique d’innovation du pays.\n\nCette expérience a été bien plus qu’un voyage : elle m’a permis de découvrir une autre réalité de la tech, de casser certains préjugés et de rencontrer des personnes inspirantes. Originaire du Sénégal, pays de la teranga, j’y ai surtout retrouvé la place essentielle de l’humain : prendre le temps, écouter vraiment, créer des échanges sincères.",
  "responsabilites": [
    "Prise de parole sur l’avenir de la tech au Bénin, aux côtés d’une autre étudiante",
    "Visite de l’ASIN et de l’Open Park de Sèmè City",
    "Immersion au cœur des hubs technologiques",
    "Rencontres avec des professionnels et entrepreneurs du secteur tech",
    "Étude de cas sur la transformation numérique",
    "Observation des infrastructures numériques locales"
  ],
  "ce_que_j_ai_appris": [
    "L’avenir de la tech en Afrique se construira avec les talents locaux, leur engagement et leur détermination",
    "Dans la tech comme dans les études ou le travail, tout tourne autour de l’humain",
    "L’importance d’adapter les solutions logicielles aux contextes locaux",
    "La force du réseau international"
  ],
  "period": "Février 2026",
  "company": "Epitech Afrique · Learning Expedition",
  "publications": [
    {
      "title": "Ma prise de parole sur l’avenir de la tech au Bénin (avril 2026)",
      "url": "https://lnkd.in/p/e6a3H5q4"
    },
    {
      "title": "Retour sur la Learning Expedition (avril 2026)",
      "url": "https://lnkd.in/p/enQhZX4u"
    },
    {
      "title": "La place de l’humain (avril 2026)",
      "url": "https://lnkd.in/p/exAc_Ziq"
    },
    {
      "title": "Republication : une semaine à Cotonou, racontée par une directrice pédagogique d’Epitech (avril 2026)",
      "url": "https://lnkd.in/p/ejx2u3-v"
    },
    {
      "title": "Republication : le retour d’Epitech International sur l’expédition (avril 2026)",
      "url": "https://lnkd.in/p/eDEGkuBR"
    },
    {
      "title": "La vidéo de la Learning Expedition (YouTube)",
      "url": "https://youtu.be/-2PUw8zTPGE"
    }
  ]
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
  technologies = new.technologies,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  publications = new.publications
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d01",
  "period": "Janvier 2026",
  "apercu": "Hackathon « Data & Climat » organisé à Epitech Nancy avec Les Shifters. L’enjeu : rendre visibles, compréhensibles et comparables les actions environnementales menées par les communes.\n\nAvec mon équipe de quatre, j’ai remporté ce hackathon grâce à Hortus, notre projet qui s’appuie sur la donnée pour aider à végétaliser les villes face au changement climatique.",
  "responsabilites": [
    "Concevoir une plateforme web pour les citoyens en quelques jours",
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
  ],
  "ce_que_j_ai_appris": [
    "Récupérer et exploiter des données au service d’un projet à impact",
    "Concevoir une interface claire, sobre et accessible",
    "Avancer vite en équipe et présenter une solution à un jury"
  ],
  "publications": [
    {
      "title": "Le hackathon raconté par Epitech Nancy (janvier 2026)",
      "url": "https://lnkd.in/p/enzSakYG"
    }
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  technologies = new.technologies,
  publications = new.publications
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d02",
  "apercu": "Membre d’Elles Bougent, je m’engage pour la mixité dans les métiers scientifiques et technologiques. Ma conviction : la tech n’a pas de genre, et plus ses équipes seront diverses, plus les solutions qu’elles créent seront pertinentes et inclusives.\n\nÉtudiante en informatique tournée vers l’IA et la data, je veux rendre ces parcours visibles : il est plus facile de se projeter dans un métier quand on voit des femmes qui l’exercent ou qui s’y préparent. Si mon témoignage donne à une jeune fille l’envie de se dire « pourquoi pas moi ? », cet engagement aura tout son sens.",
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
  ],
  "publications": [
    {
      "title": "Vidéo pour la Journée internationale des droits des femmes (avril 2026)",
      "url": "https://lnkd.in/p/etc9sRVG"
    }
  ]
}$json$::jsonb) as new
where e.id = new.id;
update public.experiences as e set
  display_order = new.display_order,
  apercu = new.apercu,
  responsabilites = new.responsabilites,
  ce_que_j_ai_appris = new.ce_que_j_ai_appris,
  technologies = new.technologies,
  period = new.period,
  company = new.company,
  publications = new.publications
from jsonb_populate_record(null::public.experiences, $json${
  "id": "8b3d4c5e-3f6a-4b7c-9d8e-0f1a2b3c4d03",
  "display_order": 5,
  "apercu": "À l’occasion de la Journée internationale des droits des femmes, j’ai participé à une vidéo avec d’autres étudiantes d’Epitech Nancy pour partager notre expérience dans la tech. Nos parcours et nos motivations sont différents, mais nous avons un point commun : la passion de créer, d’innover et de résoudre des problèmes.\n\nPrendre la parole comptait pour moi, car la tech n’a pas de genre : plus il y aura de diversité dans ce domaine, plus les solutions que nous créons seront pertinentes et inclusives. Et si ce témoignage donne à une jeune fille l’envie de se dire « pourquoi pas moi ? », il aura tout son sens.",
  "responsabilites": [
    "Participation à une vidéo avec d’autres étudiantes d’Epitech Nancy",
    "Témoignage sur mon parcours et mes motivations dans la tech",
    "Message adressé aux jeunes filles qui hésitent à se lancer"
  ],
  "ce_que_j_ai_appris": [
    "Prendre la parole de façon claire et sincère",
    "Adapter mon discours à un public qui n’est pas technique"
  ],
  "technologies": [
    "Prise de parole",
    "Témoignage",
    "Communication"
  ],
  "period": "Mars 2026",
  "company": "Epitech Nancy · Elles Bougent",
  "publications": [
    {
      "title": "Vidéo pour la Journée internationale des droits des femmes (avril 2026)",
      "url": "https://lnkd.in/p/etc9sRVG"
    }
  ]
}$json$::jsonb) as new
where e.id = new.id;

commit;
