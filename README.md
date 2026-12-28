# Isabelle Lafont, développeuse senior Ruby on Rails

**L’accessibilité en plus.** Le code de mon site professionnel : mes réalisations, mon blog et une disquette de 1994.

**[Visiter isabellelafont.com →](https://isabellelafont.com)**

[![L’accueil du site sur ordinateur et sur mobile : « Développeuse senior Ruby on Rails, l’accessibilité en plus. »](.github/images/accueil.png)](https://isabellelafont.com)

## À voir sur le site

| [Réalisations](https://isabellelafont.com/etudes-de-cas/) | [Blog](https://isabellelafont.com/blog/) | [À propos](https://isabellelafont.com/a-propos/) |
| --- | --- | --- |
| [![La page Réalisations](.github/images/realisations.png)](https://isabellelafont.com/etudes-de-cas/) | [![La page Blog](.github/images/blog.png)](https://isabellelafont.com/blog/) | [![La page À propos](.github/images/a-propos.png)](https://isabellelafont.com/a-propos/) |
| La refonte de DataPass, des outils RGAA pour assistants de code et deux projets en cours. | Ce que j’apprends en chemin : Rails, l’accessibilité et le travail avec l’IA. | Des disquettes aux agents IA, avec un détour de quinze ans par l’audiovisuel. |

Un projet Rails, une question d’accessibilité ? [Voir comment je travaille](https://isabellelafont.com/travailler-ensemble/) ou [m’écrire](mailto:hello@isabellelafont.com).

## Sous le capot

- **[Bridgetown](https://www.bridgetownrb.com/docs)**, un générateur de sites statiques en Ruby, avec des gabarits ERB.
- **Des composants maison**, rangés selon l’Atomic Design, et du CSS sans framework.
- **Très peu de JavaScript** : le navigateur fait déjà beaucoup.
- **L’accessibilité dès le départ** : navigation au clavier, contrastes, texte agrandi, animations réduites sur demande.
- **GitHub Actions** construit et publie le site à chaque modification de `main`.

## Faire tourner le site

### Prérequis

- Ruby, dans la version indiquée par `.ruby-version`
- Node 22.21 ou supérieur

### Installer

```sh
bundle install
npm install
```

### Lancer en local

```sh
bin/bridgetown start
```

Le site s’ouvre sur http://localhost:4000.

En développement seulement :

- http://localhost:4000/styleguide/ montre la charte ;
- http://localhost:4000/en/ montre la version anglaise, en cours de traduction.

## Organisation du code

### Langues

Le français est à la racine, l’anglais sous `/en/`. Les textes d’interface sont dans `src/_locales/`.

### Articles

Un article est un fichier Markdown dans `src/_posts/`, dont le nom donne l’adresse. Ses informations sont en tête du fichier :

```yaml
---
title: Titre de l’article
highlight: article # mots du titre à surligner, facultatif
meta_title: Titre court # remplace le titre dans Google et les partages, facultatif
category: Accessibilité
labels: [Projet perso] # autres tags, à choisir dans ArticleDetails::LABEL_INKS, facultatif
description: Résumé affiché sous le titre.
meta_description: Résumé pour les moteurs de recherche, 155 caractères au plus.
cover: /images/article.svg # image décorative, facultative
date: 2026-01-31
---
```

Un article apparaît dans les filtres du blog d’après sa catégorie : « Accessibilité & IA » entre dans les deux. Un filtre s’affiche dès que son sujet a un article.

Un brouillon se range dans `src/_posts/drafts/`, avec `published: false`, et ses images dans `src/images/drafts/`. Ces dossiers restent hors de git et du site publié.

### Référencement

Le titre, la description, l’adresse canonique, l’aperçu de partage et les données Schema.org de chaque page sont produits par `PageMetadata` et `StructuredData`, à partir de l’en-tête de la page :

- `meta_title` : titre complet pour les moteurs de recherche. Sans lui, c’est le titre de la page suivi du nom du site ;
- `meta_description` : 155 caractères au plus ;
- `page_type` : type Schema.org, `WebPage` par défaut ;
- `share_image` : image de partage propre à la page (`src`, `width`, `height`, `alt`), en 1200 × 630 px. Sans elle, c’est celle du site.

Une nouvelle page rejoint d’elle-même `sitemap.xml`. Une page de sujet sans article en est absente et reste hors des moteurs de recherche.

### Composants

Le code est en anglais, les textes du site en français. Les composants suivent l’Atomic Design, dans `src/_components/` : `atoms`, puis `molecules` et `organisms`. Chacun regroupe sa classe Ruby, son gabarit et son CSS.

En développement, redémarrer le serveur après avoir créé un fichier CSS de composant.
