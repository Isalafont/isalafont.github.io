# Site d’Isabelle Lafont

Site statique construit avec [Bridgetown](https://www.bridgetownrb.com/docs) et des gabarits ERB.

## Prérequis

- Ruby, dans la version indiquée par `.ruby-version`
- Node 22.21 ou supérieur

## Installer

```sh
bundle install
npm install
```

## Lancer en local

```sh
bin/bridgetown start
```

Le site s’ouvre sur http://localhost:4000.

En développement seulement :

- http://localhost:4000/styleguide/ montre la charte ;
- http://localhost:4000/en/ montre la version anglaise, en cours de traduction.

## Langues

Le français est à la racine, l’anglais sous `/en/`. Les textes d’interface sont dans `src/_locales/`.

## Articles

Un article est un fichier Markdown dans `src/_posts/`, dont le nom donne l’adresse. Ses informations sont en tête du fichier :

```yaml
---
title: Titre de l’article
highlight: article # mots du titre à surligner, facultatif
meta_title: Titre court # remplace le titre dans Google et les partages, facultatif
category: Accessibilité
description: Résumé affiché sous le titre.
meta_description: Résumé pour les moteurs de recherche, 155 caractères au plus.
cover: /images/article.svg # image décorative, facultative
date: 2026-01-31
---
```

Un article apparaît dans les filtres du blog d’après sa catégorie : « Accessibilité & IA » entre dans les deux. Un filtre s’affiche dès que son sujet a un article.

Un brouillon se range dans `src/_posts/drafts/`, avec `published: false`, et ses images dans `src/images/drafts/`. Ces dossiers restent hors de git et du site publié.

## Référencement

Le titre, la description, l’adresse canonique, l’aperçu de partage et les données Schema.org de chaque page sont produits par `PageMetadata` et `StructuredData`, à partir de l’en-tête de la page :

- `meta_title` : titre complet pour les moteurs de recherche. Sans lui, c’est le titre de la page suivi du nom du site ;
- `meta_description` : 155 caractères au plus ;
- `page_type` : type Schema.org, `WebPage` par défaut.

Une nouvelle page rejoint d’elle-même `sitemap.xml`. Une page de sujet sans article en est absente et reste hors des moteurs de recherche.

## Composants

Le code est en anglais, les textes du site en français. Les composants suivent l’Atomic Design, dans `src/_components/` : `atoms`, puis `molecules` et `organisms`. Chacun regroupe sa classe Ruby, son gabarit et son CSS.

En développement, redémarrer le serveur après avoir créé un fichier CSS de composant.
