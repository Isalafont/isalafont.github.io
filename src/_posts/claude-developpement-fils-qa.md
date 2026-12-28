---
title: "Claude au développement, mon fils à la QA"
highlight: QA
meta_title: "Claude au développement, mon fils de 3 ans à la QA"
category: IA
labels: [Projet perso, Fun]
description: "35 minutes pour créer un jeu sur l’espace, un plantage à 40 étoiles et une Terre qui ressemble à un papillon."
meta_description: "J’ai fait un petit jeu sur l’espace avec Claude, et mon fils de 3 ans et demi l’a testé. Ses retours, le bug à 40 étoiles et ce que j’en retiens."
cover: /images/blop.jpg
date: 2026-12-28
share_image:
  src: /images/partage-blop.jpg
  width: 1200
  height: 630
  alt: "Blop dans l’espace, un petit jeu testé par un petit expert de l’espace : une fusée, la Terre et deux extraterrestres. Isabelle Lafont, développeuse senior Ruby on Rails."
---

« Pourquoi c’est un papillon, la Terre ? » La question vient de Marius, mon fils de 3 ans et demi, testeur officiel de mon petit jeu sur l’espace.

Il avait raison. Sur ma Terre, les continents étaient des taches symétriques, posées de part et d’autre du globe. Deux ailes, donc un papillon.

Le nom du jeu, « Blop dans l’espace », vient de lui aussi. Il sait très bien ce que sont les sélénites. Mais « Classe de Lune », l’album de John Hare, n’a pas de texte, alors il a inventé un nom pour ceux qu’il y voit : les « blop blops ».

[Jouer à Blop dans l’espace](https://isabellelafont.com/Blop-in-space/){: .button .button--primary .button--large .ui-button-large}

## Et si je faisais un jeu avec Claude ?

Depuis quelque temps, je vois passer pas mal de jeux développés avec Claude. À force, j’ai fini par avoir envie d’essayer moi aussi. Par curiosité, et surtout pour savoir combien de temps ça me prendrait.

Je ne cherchais pas à tester un jeu complexe. Je voulais de quoi amuser mon fils, par exemple quand on attend un peu trop longtemps chez le docteur. Un petit jeu à prompter en cinq minutes, sans prise de tête.

J’ai donc décrit ce que je voulais : un jeu au doigt, sur téléphone et tablette, avec la Lune, Apollo 11, des petits astronautes et, bien sûr, des blop blops. Claude a écrit le code, et je ne l’ai pas ouvert.

<details markdown="1">
<summary>Lire mes trois messages de départ</summary>

1. « Question si je veux faire un petit jeu pour Marius et l’espace en mode démo fun ce serait possible et surtout en combien de temps et combien ça coûterait […] »
2. « Téléphone et tablette!! Il faut qu’il puisse appuyer sur l’écran car il ne saura pas y jouer sur ordinateur »
3. « Il est fan de l’espace, d’apollo 11 (la lune) il adore les petits astronautes et les blopblop (sélénites) et petit extra terrestre mignon. »

La fusée qui suit le doigt, les étoiles à attraper et l’impossibilité de perdre, c’est Claude qui les a proposées.

</details>

Sept minutes plus tard, j’avais une première version jouable. Marius, lui, avait déjà quelques remarques.

## Un testeur particulièrement exigeant

Il connaît toutes les planètes du système solaire, regarde les décollages d’Ariane 6 et sait nommer les deux modules d’Apollo 11 et ceux d’Apollo 13. Autant dire que l’à-peu-près ne passe pas.

Au début, il me demandait : « C’est quoi cette planète, elle s’appelle comment ? » Le nom de chaque étape s’affiche maintenant en grand à l’arrivée, pour qu’un adulte puisse le lire à voix haute. La station ISS, elle, il l’a très bien reconnue.

Restait le papillon. Un adulte aurait sans doute reconnu la Terre, par politesse. Elle a donc été redessinée, avec l’Afrique, l’Europe, l’Asie et les Amériques à leur place.

Puis il a voulu rejouer, encore et encore, et c’est lui qui me nommait les planètes.

## À 40 étoiles, tout plante

Ce bug-là, on l’a découvert ensemble, en pleine partie. Je n’ai pas cherché d’où il venait : j’ai juste dit à Claude que le jeu avait planté en arrivant à 40.

D’après Claude, la fête d’arrivée effaçait les étoiles pendant que le jeu était encore en train de les compter. Il se figeait, et ça pouvait arriver à chaque dizaine.

L’ordre des planètes nous a aussi fait réagir tous les deux : on partait de la Lune, et la Terre arrivait en dernier. De mon côté, je trouvais les sons trop métalliques et les extraterrestres un peu trop ronds à mon goût. Les blop blops se sont depuis diversifiés : on en compte désormais trois espèces.

Trente-cinq minutes après ma première demande, l’ISS était en place et les planètes dans le bon ordre. Une bonne partie de ce temps, je l’ai passée à attendre : mon testeur refaisait des parties.

Le voyage compte aujourd’hui dix étapes, de Mercure à Neptune, avec dix étoiles à attraper à chacune. À l’arrivée, on a compté jusqu’à 100.

![Les dix étapes du voyage, dans l’ordre depuis le Soleil : Mercure, Vénus, la Terre, la station ISS, la Lune, Mars, Jupiter, Saturne, Uranus et Neptune.](/images/blop-voyage.jpg){: width="760" height="200"}

## Quelques détails qui changent tout

Le jeu tient en HTML, CSS et JavaScript, dessiné dans un `<canvas>`, sans framework ni étape de build. Ce sont surtout de petits choix qui le rendent jouable :

- **La fusée vole au-dessus du doigt.** Placée dessous, elle serait cachée par la main.
- **Tout l’écran d’accueil lance la partie.** Un tout-petit tape n’importe où, pas forcément sur le bouton.
- **On ne peut pas perdre.** Les cailloux font rebondir la fusée, rien de plus.
- **Les sons sont fabriqués par le navigateur.** Des ondes sinusoïdales et un filtre qui coupe les aigus ont remplacé l’effet métallique, sans aucun fichier audio.

Il reste une limite. Le nom des étapes est transmis aux lecteurs d’écran et la fusée se pilote aussi au clavier, mais ce qui se passe dans le canvas n’est pas restitué. Une personne aveugle ne peut pas y jouer.

## Et Claude, dans tout ça ?

J’ai trouvé ça très drôle à faire. Et honnêtement, je n’aurais jamais pris le temps de coder ce jeu toute seule. Beaucoup trop chronophage pour occuper mon fils dans la salle d’attente du médecin.

Pour les cinq minutes, en revanche, c’était sans compter sur mon testeur. Il avait des retours.

[Jouer à Blop dans l’espace](https://isabellelafont.com/Blop-in-space/){: .button .button--primary .button--large .ui-button-large}
