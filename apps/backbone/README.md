# Application Backbone.js avec CoffeeScript

Cette application est construite avec Backbone.js et CoffeeScript, suivant les bonnes pratiques de la communauté Backbone.js.

## Structure du Projet

```
apps/backbone/
├── src/
│   ├── app/
│   │   ├── models/
│   │   │   └── quote.coffee        # Modèle Quote avec validation
│   │   ├── collections/
│   │   │   └── quotes.coffee       # Collection de citations avec recherche
│   │   ├── views/
│   │   │   ├── card.coffee         # Vue réutilisable pour les cartes
│   │   │   ├── list-quote.coffee   # Vue liste des citations
│   │   │   └── edit-quote.coffee   # Vue création/édition de citation
│   │   └── router.coffee           # Router Backbone pour la navigation
│   ├── index.html                  # Template HTML principal
│   ├── main.coffee                 # Point d'entrée de l'application
│   └── styles.css                  # Styles Tailwind CSS
├── project.json                    # Configuration Nx
├── webpack.config.js               # Configuration Webpack
├── tsconfig.json                   # Configuration TypeScript
└── tailwind.config.js              # Configuration Tailwind
```

## Bonnes Pratiques Implémentées

### Architecture Backbone.js

1. **Modèles (Models)** :
   - Validation des données avec la méthode `validate`
   - Valeurs par défaut avec `defaults`
   - Gestion des événements (change, invalid)

2. **Collections** :
   - Référence au modèle avec `model`
   - URL pour les opérations REST
   - Méthodes personnalisées (search)

3. **Vues (Views)** :
   - Séparation des responsabilités (une vue par composant)
   - Utilisation de templates avec `_.template`
   - Gestion des événements DOM avec `events`
   - Nettoyage avec `remove()` pour éviter les fuites mémoire
   - Écoute des événements du modèle/collection avec `listenTo`

4. **Router** :
   - Routes définies clairement
   - Gestion de la navigation
   - Nettoyage des vues précédentes

### CoffeeScript

- Syntaxe claire et concise
- Classes avec `class`
- Fat arrow (`=>`) pour conserver le contexte `this`
- Indentation significative

### Patterns Utilisés

- **Debouncing** : Pour la recherche (300ms)
- **Event-driven architecture** : Communication via événements Backbone
- **Composition** : CardView réutilisable dans les différentes vues
- **REST API** : Utilisation des fonctionnalités REST natives de Backbone

## Commandes

### Développement

```bash
yarn nx serve backbone
```

L'application sera disponible sur http://localhost:4202

### Build

```bash
yarn nx build backbone
```

Le build sera généré dans `dist/apps/backbone`

## Dépendances Principales

- **Backbone.js** : Framework MVC pour applications web
- **CoffeeScript** : Langage qui compile vers JavaScript
- **jQuery** : Requis par Backbone pour la manipulation du DOM
- **Underscore.js** : Bibliothèque utilitaire requise par Backbone
- **Tailwind CSS** : Framework CSS pour le styling

## Fonctionnalités

- Liste des citations avec recherche
- Création de nouvelles citations
- Édition de citations existantes
- Suppression de citations
- Validation des formulaires
- Gestion des erreurs
- Navigation avec le router Backbone

## Architecture de l'Application

L'application suit le pattern MVC de Backbone.js :

- **M (Models)** : Gestion des données et de la logique métier
- **V (Views)** : Rendu de l'interface et gestion des événements DOM
- **C (Router)** : Gestion de la navigation et du routage

## Comparaison avec React

L'application Backbone implémente les mêmes fonctionnalités que l'application React, mais avec une approche différente :

- **React** : Composants fonctionnels avec hooks
- **Backbone** : Classes avec héritage et événements

Les deux approches sont valides et suivent les bonnes pratiques de leur écosystème respectif.


