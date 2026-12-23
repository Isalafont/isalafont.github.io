---
title: Rendre un site accessible quand on part de zéro
highlight: zéro
category: Accessibilité
description: Le constat de départ, les trois corrections mises en place tout de suite, la déclaration, le schéma pluriannuel et ce que je ferais si je repartais de zéro.
meta_description: "Retour d’expérience RGAA sur DataPass : par où commencer l’accessibilité web d’un site existant, entre corrections rapides et obligations légales."
cover: /images/accessibilite.svg
date: 2026-12-23
---

Quand j’ai ouvert le code de DataPass pour regarder l’accessibilité, le constat tenait en trois lignes. Pas de liens d’évitement. Pas de titres de page. Aucune déclaration d’accessibilité. On partait d’une feuille blanche.

DataPass est un service de la DINUM : l’accessibilité y est une obligation légale, pas une option de confort. Face aux 106 critères du RGAA, la tentation est grande de tout bloquer pour lancer un chantier pharaonique. J’ai préféré prendre le sujet par l’autre bout : avancer par étapes concrètes, visibles dès la première semaine.

## Commencer par ce qui sert tout de suite

Plutôt que d’attendre les résultats d’un grand audit avant de toucher au code, j’ai démarré par trois corrections simples qui changent immédiatement l’expérience des utilisateurs :

- **Les liens d’évitement.** Pour qu’une personne qui navigue au clavier puisse accéder directement au contenu, sans avoir à retraverser tout le menu à chaque page.
- **Un titre unique par page.** C’est la première information qu’un lecteur d’écran annonce. Sans elle, toutes les pages portent le même nom, et l’utilisateur navigue à l’aveugle.
- **Les images décoratives.** Une image purement esthétique doit être ignorée par les technologies d’assistance, au lieu de polluer la lecture avec un texte inutile.

Sur le papier, ces trois points sont modestes. Dans l’équipe, ils changent la dynamique : le sujet devient concret dès le premier jour.

## Écrire ce qu’on s’engage à faire

Corriger du code ne suffit pas : dans le service public, il faut aussi rendre compte publiquement de l’état du site. J’ai donc rédigé les trois documents réglementaires qui manquaient :

1. **La déclaration d’accessibilité.** Celle de DataPass indique « non conforme ». C’est un état des lieux honnête, bien plus utile qu’un silence radio.
2. **Le schéma pluriannuel.** Il fixe le cap sur plusieurs années pour que le sujet survive aux changements de priorités.
3. **Le plan d’action.** Il précise qui fait quoi et à quelle échéance. [Celui de DataPass est publié en ligne](https://datapass.api.gouv.fr/plan_action_accessibilite).

> Dire « non conforme » est un point de départ, pas un aveu.

## Regarder le site en face

Une fois ces bases posées, il fallait cartographier les vrais problèmes. J’ai analysé un échantillon de 11 pages. Verdict : 11 critères non conformes et 28 autres à vérifier, documentés avec des exemples précis dans le code.

Ce n’est pas un audit complet, et je ne le présente pas comme tel. C’est une carte de travail : elle montre où sont les points bloquants et permet à l’équipe de prioriser sans naviguer à vue.

## Si tu pars de zéro, toi aussi

Si tu dois lancer le sujet sur ton projet et que tu ne sais pas par où commencer, voici l’ordre qui fonctionne :

1. **Corrige d’abord ce qui sert tout de suite.** Liens d’évitement, titres de page, images décoratives.
2. **Nomme une personne référente.** C’est une obligation légale : sans référent ni moyen de contact identifié, la déclaration d’accessibilité n’est pas valide et expose l’organisation à une amende.
3. **Publie une déclaration, même imparfaite.** Mieux vaut afficher « non conforme » et expliquer la suite que de ne rien publier.
4. **Écris un plan daté.** Sans échéances, l’accessibilité reste une bonne résolution de début d’année.
5. **Outille l’équipe.** J’ai fini par développer un outil interne pour repérer les oublis d’accessibilité directement pendant le développement — c’est beaucoup moins douloureux que de les rattraper six mois plus tard.

Rendre un site accessible ne se fait pas en un sprint. Mais rien n’empêche de commencer lundi.
