---
title: "Cadrer avant de coder : pourquoi je ne pars plus d’un ticket flou"
meta_title: "Cadrer avant de coder : ne plus partir d’un ticket flou"
category: IA
labels: [Produit]
description: "Ce que coûte la dette de décision, comment faire émerger les angles morts d’un ticket flou avec Claude et les trois situations que ça débloque avant d’ouvrir l’éditeur."
meta_description: "Éviter les allers-retours et la dette de décision : comment utiliser Claude pour lever les angles morts d’un ticket flou avant d’écrire une ligne de code."
date: 2026-04-02
---

Il y a un ticket dans Linear que je connais par cœur. Titre : « Améliorer l’UX du formulaire. » Description : vide. En commentaire : un lien vers une réunion vieille de six semaines dont personne n’a pris de notes.

J’ai passé deux jours à coder une première version. Puis je l’ai montrée. Puis j’ai tout refait. Demander du code directement à une IA à partir d’un ticket pareil produit exactement le même résultat — en plus rapide.

## Ce que le flou coûte vraiment

Le coût évident, c’est le temps : trois itérations pour un sujet qui aurait dû être cadré en trente minutes. Le coût moins visible, c’est la charge mentale de coder à l’aveugle. Chaque décision prise sans spec explicite est une décision qu’il faudra peut-être défaire. Alors on code avec le frein à main, prêt à reculer.

À force, on accumule ce que j’appelle de la dette de décision. Pas de la dette technique, mais la dette des choix jamais écrits.

- **Le symptôme classique.** « Pourquoi l’UID ne change pas quand on édite le nom du type ? »
- **La réalité derrière.** Parce que deux personnes l’avaient décidé à l’oral six semaines plus tôt, et qu’une troisième a codé l’inverse trois semaines après.

## Refuser de deviner

J’ai une collègue qui ne démarre jamais un ticket sans critères d’acceptance. Pas par rigidité, mais parce qu’elle a arrêté de jouer aux devinettes. Au début, ça frotte : « Tu peux pas juste le faire ? » Elle peut, mais elle refuse, parce qu’elle sait ce que coûtent les allers-retours.

Résultat : le PM s’est mis à écrire des tickets précis. Pas par révélation méthodologique, mais parce que répondre à trois questions avant le dev coûtait moins cher que de refaire la feature. Les tickets n’étaient pas flous par fatalité — il n’y avait simplement aucun coût à les laisser flous.

## Utiliser Claude pour faire émerger les angles morts

Je n’ai pas toujours envie de jouer la gardienne du process auprès de toute l’équipe. Alors avant d’ouvrir mon éditeur ou de lancer un agent de code, je colle le ticket brut dans Claude avec une seule consigne : me poser toutes les questions nécessaires avant d’écrire la moindre ligne.

Les questions qui sortent sont souvent plus chirurgicales que celles que j’aurais formulées à chaud : « Ce comportement s’applique-t-il aux types existants ou seulement aux nouveaux ? », « Que se passe-t-il si l’utilisateur quitte la page sans sauvegarder ? » Ce sont des questions que j’aurais fini par me poser au milieu du code. Là, je les ai avant de démarrer.

## Ce que ça change avant même de coder

Passer par cette étape de cadrage débloque trois situations très concrètes :

1. **Je connais déjà la réponse.** Je réalise que l’info existait dans ma tête ou dans le code, mais qu’elle n’était pas formalisée au bon endroit.
2. **Je sais exactement quoi demander.** Au lieu d’envoyer un « j’ai besoin de plus de détails » dans Slack, je pose une question fermée et précise au PM ou à la bizdev.
3. **On évite de coder la mauvaise chose.** Les questions révèlent parfois un malentendu sur l’objectif produit — bien moins douloureux à corriger avant qu’après.

> L’IA ne remplace pas la réflexion produit : elle sert de surface de rebond pour ce qu’on avait à moitié formalisé dans sa tête.

Claude ne sait pas pourquoi on construit cette fonctionnalité ni quels sont les arbitrages business derrière. En revanche, dès qu’il nous oblige à répondre à « quel est le comportement attendu si X ? », on voit immédiatement la frontière entre ce qu’on sait et ce qu’on suppose.

Les tickets mal écrits existeront toujours. Mais je ne subis plus le flou : je le rends visible avant d’ouvrir mon éditeur.
