---
title: "Faire travailler plusieurs agents sans perdre la main"
category: IA & Orchestration
description: "Le pilotage par milestones dans Linear, la séparation entre rédacteur et relecteurs, mes points d’arrêt humains avant le merge et ce que l’orchestration sur-découpe encore."
meta_description: "Mon architecture multi-agents sur KnitProof : pilotage par milestones Linear, séparation rédacteur/relecteurs et points d’arrêt humains avant le merge."
date: 2027-01-14
---

Sur [KnitProof](https://github.com/Isalafont/knitproof), mon projet de vérification de patrons de tricot, ce n’est pas moi qui écris le code. Ce sont des agents. Moi, je supervise, je réponds aux questions de fond, je teste et je valide. Le code lui-même, je ne le relis presque plus.

Dit comme ça, ça ressemble à des vacances. En pratique, c’est un travail d’organisation : où on va, qui écrit, qui relit, et à quel moment un humain tranche.

## Tout part d’un cadre clair dans Linear

On ne pilote pas une équipe d’agents à l’aveugle dans un terminal. Pour garder le fil sans me noyer dans les détails techniques, tout le projet est structuré dans Linear avant même d’ouvrir une session :

- **Une initiative et un projet.** Ils posent le cap global pour ne jamais perdre de vue l’objectif du produit.
- **Des milestones avec un jalon précis.** Chaque étape a une cible claire, ce qui me permet de suivre l’avancement réel en un coup d’œil.
- **Des tickets rangés et écrits comme pour une équipe.** Chaque ticket vit dans le bon milestone et porte une user story (ou une tâche technique) avec le pourquoi, ce que le ticket doit faire, ses critères d’acceptance et sa Definition of Done.

C’est ce ticket structuré qui sert de contrat de départ aux agents — et c’est aussi lui qui me permet de suivre l’avancement du projet sans ouvrir l’éditeur de code.

## Séparer celui qui écrit de celui qui relit

Un agent qui relit son propre travail le trouve toujours très bien. J’ai donc découpé chaque ticket en rôles distincts, tenus par des agents différents :

- **Un rédacteur prépare le plan.** Il lit le ticket Linear, liste ses questions, puis écrit les étapes.
- **Un vérificateur contrôle les faits.** Chaque affirmation sur un outil se vérifie dans sa documentation officielle, et seulement là.
- **Deux relecteurs jugent le plan.** L’un sur la justesse technique, l’autre sur la fidélité au besoin. Aucun ne connaît l’avis de l’autre.
- **Un implémenteur écrit le code.** Étape par étape, le test d’abord, un commit par étape.
- **Des relecteurs neufs relisent le résultat.** Au moins trois passages, chacun dans un contexte vierge, par des modèles différents : Claude et GPT. Ils reçoivent le plan et le code. Jamais mon avis.

Cinq rôles pour un ticket, ça paraît beaucoup. C’est pourtant ce qui me permet de ne plus relire chaque ligne : personne ne note sa propre copie, et deux modèles différents ne font pas les mêmes erreurs.

## Ne me poser que les questions qui comptent

La règle est écrite dans les consignes : seules les questions de fond remontent jusqu’à moi. Le reste, l’agent le tranche lui-même et le marque « à confirmer ».

Quand il me sollicite, c’est en dix lignes au plus — ou en tableau s’il y a plusieurs éléments. Le détail reste dans des fichiers que j’ouvre uniquement si j’en ai besoin. Je valide une seule fois par ticket : le contexte, le plan et le ticket réécrit, d’un bloc.

## Exiger une preuve pour chaque case cochée

Aucune case de la Definition of Done n’est cochée sans la commande ou le test qui la prouve, et tout constat de relecture sans preuve est écarté. Rien n’est fusionné sans un contrôle automatique au vert et sans mon accord.

Concrètement, je teste manuellement chaque pull request avant de donner mon « go ». Une fois validée, les agents mettent eux-mêmes le ticket à jour dans Linear et mergent la PR. Linear est branché sur GitHub : dès que le merge passe et que toutes les cases sont cochées, le ticket bascule automatiquement en Done.

Ces interdits sont écrits en toutes lettres : pas de passage en force, pas de raccourci pour gagner dix minutes.

> Plus il y a d’agents, plus les points d’arrêt comptent.

## Mener trois tickets de front avec herdr

Dernière brique en date : herdr, un terminal pensé pour les agents. Chaque agent y a sa fenêtre, et je vois d’un coup d’œil lequel travaille et lequel m’attend. Mon orchestrateur s’appuie dessus pour faire avancer plusieurs tickets en parallèle, chacun dans sa propre copie du projet, sans marcher sur les autres.

Je ne dépasse jamais trois tickets à la fois. La limite ne vient pas des agents, elle vient de moi : au-delà, je n’arrive plus à garder en tête le cadrage de chacun. Chaque agent s’arrête dès qu’une décision me revient, et je lui réponds dans sa fenêtre. L’orchestrateur, lui, ne répond jamais à ma place.

## Ce qui ne marche pas encore

Ce système a un défaut, et il m’a fallu deux ou trois jours pour le voir : l’orchestration aime trop découper.

Un sujet simple devient vite plusieurs tickets, chacun réclamant son cadrage, son plan et ses relectures. Je me retrouve avec des couches de travail en plus, et parfois une solution plus compliquée que le problème. Un agent à qui on demande d’être rigoureux a vite fait de l’être trop — j’ai encore des progrès à faire sur ce réglage.

## Si tu montes ton propre système

Si tu veux faire travailler plusieurs agents sur ton code, voici ce que je poserais en premier :

1. **Structure ton backlog avant de lancer les agents.** Un projet découpé en milestones, et des tickets avec un pourquoi, des critères d’acceptance et une Definition of Done.
2. **Écris les rôles avant d’écrire les prompts.** Qui rédige, qui vérifie, qui relit.
3. **Ne laisse jamais un agent se relire lui-même.** Et ne donne pas au relecteur l’avis du premier.
4. **Choisis tes points d’arrêt à l’avance.** Les questions de fond, la validation du plan, le test manuel de la PR avant le merge.
5. **Exige des preuves.** Une case cochée sans test est une case décorative.

Les agents écrivent le code. La décision, elle, ne se délègue pas.
