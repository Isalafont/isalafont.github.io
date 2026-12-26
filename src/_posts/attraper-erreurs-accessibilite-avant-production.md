---
title: "Attraper les erreurs d’accessibilité avant la mise en production"
category: Accessibilité & IA
description: "Ce qu’un skill Claude Code détecte vraiment sur les 106 critères du RGAA, la refonte de l’outil d’Etalab pour le DSFR et pourquoi « non testé » vaut mieux que « conforme »."
meta_description: "Utiliser Claude Code pour détecter les erreurs RGAA dès l’écriture du code : ce que l’IA repère vraiment, limites techniques et refonte du skill d’Etalab."
date: 2027-01-28
---

Un champ de formulaire sans étiquette. Un bouton que le clavier n’atteint pas. Une image sans description. Chacune de ces erreurs prend une minute à éviter au moment où on écrit le code.

Découvertes six mois plus tard, pendant un audit, elles coûtent tout autre chose : un ticket, une recherche dans un code que plus personne n’a en tête, une nouvelle mise en production. Et entre-temps, des personnes n’ont pas pu utiliser le service.

J’ai donc cherché à attraper ces erreurs au seul moment où elles ne coûtent presque rien : pendant que le code s’écrit.

## Un guide posé à côté du développeur

Mon premier outil est un skill pour Claude Code, [publié en accès libre](https://github.com/Isalafont/claude-skill-rgaa-dev). Un skill, c’est un ensemble de consignes et de références que l’assistant IA charge quand le sujet se présente.

Il fait deux choses : il guide l’écriture d’un composant accessible, avec les règles du RGAA et des exemples pour Rails, et il relit un composant avant qu’il ne parte en production, critère par critère. Le développeur n’a pas à devenir expert du référentiel — il a l’expertise sous la main, au moment où il en a besoin.

## Ce que l’IA voit, et ce qu’elle ne voit pas

> Un outil comme celui-ci ne vaut que s’il est honnête sur ses limites.

Le RGAA compte 106 critères. En lisant le code, une IA en couvre de façon fiable environ 30 à 40 :

- **Ce qu’elle voit bien.** Les formulaires, les tableaux, la langue et le titre de la page. Tout ce qui est écrit noir sur blanc dans le code.
- **Ce qu’elle voit mal.** Les contrastes réels, la navigation au clavier, ce qu’annonce un lecteur d’écran.
- **Ce qu’elle ne voit pas.** Une vidéo, un son, une animation. Il faut regarder et écouter.

Mon skill ne remplace donc pas un audit humain. Il fait le tri en amont, pour que l’audit se concentre sur ce qui demande vraiment un regard.

## Dire « non testé » plutôt que « conforme »

À l’automne 2026, j’ai repris ce travail pour refondre le skill RGAA d’[Etalab](https://github.com/etalab-ia/skills). Il est pensé pour les équipes du service public : il connaît le DSFR, le système de design de l’État, et propose ses corrections pour React comme pour Ruby on Rails. J’y ai appliqué quatre règles :

1. **Chaque verdict se juge contre le texte officiel.** L’outil cite le test du RGAA qui n’est pas respecté. Sans test en défaut, pas de non-conformité.
2. **Chaque critère a son mode d’évaluation.** Certains se tranchent dans le code. D’autres demandent une vérification en conditions réelles. D’autres relèvent du jugement humain.
3. **Ce qui n’est pas vérifié est marqué « non testé ».** Jamais « conforme » par défaut. C’est la règle à laquelle je tiens le plus.
4. **Une non-conformité nomme toujours son impact.** Qui est bloqué, et avec quel outil.

Le rapport s’appelle une auto-évaluation assistée par IA, pas un audit de conformité. Le nom dit ce que c’est.

## Ce que ça change pour une équipe

L’accessibilité cesse d’être une étape de fin de projet. Elle entre dans le travail de tous les jours, sans ralentir personne :

- Les erreurs les plus courantes sont corrigées avant d’exister en production.
- L’audit humain porte sur ce que seul un humain peut juger.
- L’équipe apprend le référentiel en le pratiquant, correction après correction.

Le RGAA 5 est sorti en version bêta en décembre 2026 : la prochaine étape est d’adapter ces outils à cette nouvelle version et d’élargir mon propre skill à tous les projets, au-delà du DSFR. Le chantier continue.
