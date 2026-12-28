---
title: "Mon fournisseur d’IA a changé les règles : 37 € en un week-end, et ce que j’en ai tiré"
meta_title: "37 € en un week-end : réduire le coût de mes agents IA"
category: IA
labels: [Agents]
description: "Le diagnostic des 92 000 tokens par session, le routage par agent sur OpenRouter, le tri dans mes 60 crons et comment j’ai ramené la facture sous les 30 € par mois."
meta_description: "Comment j’ai ramené le coût de mes 5 agents IA OpenClaw sous les 30 € par mois grâce au cache de contexte, au routage OpenRouter et au tri de 60 crons."
date: 2026-04-09
share_image:
  src: /images/partage-labo-ia.jpg
  width: 1200
  height: 630
  alt: "Mon labo d’orchestration IA : cinq agents sur mon propre serveur. Owly orchestre Bender, Data, Colette et Iris. Isabelle Lafont, développeuse senior Ruby on Rails."
---

Lundi 6 avril au matin, j’ouvre mon dashboard Anthropic : 37 € déjà consommés. Pas sur deux semaines. Sur deux jours de week-end, sans que je lance une seule session manuelle.

Le vendredi soir à 21 h, Anthropic a annoncé que les applications tierces n’étaient plus couvertes par l’abonnement Claude. Passage immédiat au paiement à l’usage. J’étais en vacances à l’étranger, sans ordinateur. J’ai activé l’extra usage depuis mon téléphone en espérant que la note reste raisonnable.

Sauf que j’avais cinq agents IA qui tournaient en permanence sur mon VPS — Owly, Bender, Data, Colette et Iris — tous branchés sur Claude Sonnet, avec leurs crons et leurs heartbeats programmés. Pendant deux jours, ils ont fait leur travail normalement. Et chaque exécution a coûté cher.

## Comprendre pourquoi chaque message pesait 92 000 tokens

En ouvrant les logs, le diagnostic a été immédiat : le problème ne venait pas de l’activité des agents, mais de la façon dont OpenClaw initialisait les sessions.

À chaque démarrage — même pour un simple cron automatique à 3 h du matin — l’agent rechargeait l’intégralité de son contexte : ses outils, sa mémoire long terme, sa personnalité, ses tâches actives et l’accès à mon second cerveau Obsidian.

- **Le poids moyen d’un message d’Owly.** 92 000 tokens en entrée, soit environ 28 centimes à chaque activation sur Sonnet.
- **L’effet multiplicateur.** Négligeable pour une session de travail par jour, mais multiplié par des dizaines de crons automatiques pendant 48 heures, la facture monte à 37 €.
- **Le correctif technique.** La mise à jour OpenClaw 2026.4.8 a introduit un cache de contexte : aujourd’hui, sur 4,1 millions de tokens, 88 % sont réutilisés depuis le cache et je ne paie que le delta.

## Choisir le bon modèle pour chaque agent

Plutôt que de couper mes automatisations, j’ai migré l’infrastructure sur OpenRouter pour attribuer un modèle précis à chaque rôle au lieu de tout faire tourner sur un modèle flagship :

- **Owly (orchestration).** Gemini 3 Flash Preview, pour un excellent compromis entre coût et capacité de coordination.
- **Bender (développement).** GPT-5.1 Codex Mini, taillé pour le code et les pull requests Rails.
- **Data et Iris (recherche et UX).** Gemini 2.5 Flash, rapide et peu coûteux pour l’analyse documentaire.
- **Colette (rédaction).** Claude Sonnet 4.6, le seul que j’ai gardé sur Anthropic — parce que dès qu’il s’agit d’écrire en français avec du rythme et sans ton corporate, les modèles plus légers décrochent encore.
- **Crons et compaction de logs.** Gemini 2.5 Flash et Mistral Small 3.2 pour les tâches de fond.

Résultat : mon infrastructure complète — 5 agents et une soixantaine d’automatisations actives 24 h/24 — me coûte désormais moins de 30 € par mois. Contre 37 € en un week-end.

> Utiliser un modèle flagship pour résumer des logs automatiques, c’est sortir un marteau-piqueur pour enfoncer un clou : le résultat est identique, mais dix fois plus cher.

## Nettoyer les crons et sécuriser la suite

La migration m’a aussi forcée à auditer mes 60 automatisations. J’en ai coupé 10 et allégé les autres. Mon briefing matinal, par exemple, chargeait sept sources de veille et tout mon second cerveau pour produire cinq lignes. En le réduisant à trois sources ciblées, j’ai divisé son coût par trois pour un résultat identique.

J’ai également ajouté un mécanisme de fallback via OpenRouter : si un modèle tombe ou atteint son quota un dimanche soir quand je suis loin de mon terminal, l’agent bascule automatiquement sur un modèle de secours.

## Trois réflexes si tu fais tourner des agents

Si tu automatises des tâches avec des LLMs en tâche de fond, voici ce que ce week-end m’a appris à verrouiller dès le départ :

1. **Calcule le coût par session avant d’activer un cron.** Le prix au million de tokens paraît abstrait jusqu’à ce qu’un heartbeat tourne toutes les heures avec un contexte de 90 000 tokens.
2. **Sépare les tâches d’exécution des tâches d’écriture.** Réserve les modèles chers aux endroits où la nuance compte vraiment, et passe tout le reste sur des modèles légers.
3. **Audite régulièrement ce que tes agents chargent en mémoire.** Un fichier de contexte qui grossit silencieusement fait grimper la facture sans améliorer la qualité.

L’infrastructure tient et les agents tournent. Mais désormais, je garde un œil sur les tokens.
