# Guide de Démarrage Rapide - Backbone.js + CoffeeScript

Ce guide vous aidera à démarrer rapidement avec l'application Backbone.js.

## Prérequis

- Node.js (v16+)
- Yarn
- Backend API en cours d'exécution sur `http://localhost:3000`

## Installation

Les dépendances sont déjà installées au niveau du workspace. Si ce n'est pas le cas :

```bash
yarn install
```

## Démarrage Rapide

### 1. Démarrer le Backend (API)

Dans un terminal :

```bash
yarn nx serve api
```

L'API sera disponible sur `http://localhost:3000`

### 2. Démarrer l'Application Backbone

Dans un autre terminal :

```bash
yarn nx serve backbone
```

L'application sera disponible sur `http://localhost:4202`

### 3. Ouvrir dans le Navigateur

Ouvrez votre navigateur à l'adresse : http://localhost:4202

## Commandes Principales

### Développement

```bash
# Démarrer le serveur de développement
yarn nx serve backbone

# Démarrer avec hot reload
yarn nx serve backbone --hmr
```

### Build

```bash
# Build de production
yarn nx build backbone

# Build de développement
yarn nx build backbone --configuration=development
```

### Preview

```bash
# Prévisualiser le build de production
yarn nx preview backbone
```

## Structure du Projet

```
apps/backbone/
├── src/
│   ├── app/                    # Code de l'application
│   │   ├── models/            # Modèles Backbone
│   │   ├── collections/       # Collections Backbone
│   │   ├── views/             # Vues Backbone
│   │   └── router.coffee      # Router de l'application
│   ├── main.coffee            # Point d'entrée
│   ├── index.html             # Template HTML
│   └── styles.css             # Styles Tailwind
├── webpack.config.js          # Configuration Webpack
└── project.json               # Configuration Nx
```

## Fonctionnalités Disponibles

### Liste des Citations
- Afficher toutes les citations
- Rechercher des citations (debounce 300ms)
- Cliquer sur une citation pour l'éditer

**Route :** `/#/quote`

### Créer une Citation
- Remplir le formulaire (citation + auteur)
- Validation côté client
- Sauvegarde dans le backend

**Route :** `/#/quote/new`

### Éditer une Citation
- Modifier la citation ou l'auteur
- Sauvegarder les modifications
- Supprimer la citation

**Route :** `/#/quote/:id`

## Développement

### Ajouter un Nouveau Modèle

1. Créer le fichier dans `src/app/models/`

```coffeescript
# src/app/models/author.coffee
Backbone = require('backbone')

class Author extends Backbone.Model
  urlRoot: 'http://localhost:3000/api/authors'
  
  defaults:
    name: ''
    bio: ''
  
  validate: (attrs) ->
    errors = []
    errors.push('Name required') unless attrs.name?.trim()
    return errors if errors.length > 0
    return null

module.exports = Author
```

2. Créer la collection correspondante

```coffeescript
# src/app/collections/authors.coffee
Backbone = require('backbone')
Author = require('../models/author')

class Authors extends Backbone.Collection
  model: Author
  url: 'http://localhost:3000/api/authors'

module.exports = Authors
```

### Ajouter une Nouvelle Vue

1. Créer le fichier dans `src/app/views/`

```coffeescript
# src/app/views/author-view.coffee
Backbone = require('backbone')
$ = require('jquery')
_ = require('underscore')

class AuthorView extends Backbone.View
  tagName: 'div'
  className: 'author-view'
  
  template: _.template('''
    <h2><%= name %></h2>
    <p><%= bio %></p>
  ''')
  
  initialize: ->
    @listenTo @model, 'change', @render
  
  render: ->
    @$el.html(@template(@model.toJSON()))
    return @
  
  remove: ->
    @stopListening()
    @$el.remove()
    return @

module.exports = AuthorView
```

2. Ajouter la route dans le router

```coffeescript
# src/app/router.coffee
routes:
  'authors': 'listAuthors'
  'authors/:id': 'showAuthor'

showAuthor: (id) ->
  author = new Author(id: id)
  view = new AuthorView(model: author)
  @switchView(view)
  author.fetch()
```

### Ajouter des Styles

Les styles sont gérés par Tailwind CSS. Utilisez les classes utility :

```coffeescript
template: _.template('''
  <div class="p-4 bg-white rounded-lg shadow-md">
    <h2 class="text-2xl font-bold mb-2"><%= name %></h2>
    <p class="text-gray-600"><%= bio %></p>
  </div>
''')
```

## Debugging

### Console Backbone

Ouvrir la console du navigateur :

```javascript
// Accéder au router
Backbone.history

// Voir toutes les routes
Backbone.history.handlers

// Naviguer programmatiquement
Backbone.history.navigate('quote/1', {trigger: true})
```

### Logger les Événements

Dans une vue :

```coffeescript
initialize: ->
  @on 'all', (eventName) ->
    console.log 'Event:', eventName
```

Dans un modèle :

```coffeescript
initialize: ->
  @on 'change', ->
    console.log 'Changed:', @changedAttributes()
```

## Bonnes Pratiques

### 1. Toujours Nettoyer les Vues

```coffeescript
remove: ->
  @stopListening()  # Arrête tous les listeners
  @$el.remove()     # Retire du DOM
  return @
```

### 2. Utiliser listenTo

```coffeescript
# ✓ Bon
@listenTo @model, 'change', @render

# ✗ À éviter
@model.on 'change', @render
```

### 3. Valider les Données

```coffeescript
validate: (attrs) ->
  errors = []
  # ... validation
  return errors if errors.length > 0
  return null
```

### 4. Retourner this dans render

```coffeescript
render: ->
  @$el.html(@template())
  return @  # Permet le chaînage
```

## Problèmes Courants

### Le serveur ne démarre pas

**Problème :** Port 4202 déjà utilisé

**Solution :**
```bash
# Modifier le port dans project.json
"serve": {
  "options": {
    "port": 4203
  }
}
```

### Les styles ne s'appliquent pas

**Problème :** Tailwind ne génère pas les classes

**Solution :**
- Vérifier que `styles.css` contient les directives Tailwind
- Vérifier `tailwind.config.js`
- Redémarrer le serveur

### Les routes ne fonctionnent pas

**Problème :** Backbone.history non démarré

**Solution :**
```coffeescript
# Dans main.coffee
Backbone.history.start()
```

### Fuites mémoire

**Problème :** Les vues ne sont pas nettoyées

**Solution :**
```coffeescript
# Dans le router
switchView: (view) ->
  @currentView?.remove()  # Nettoyer l'ancienne vue
  @currentView = view
  # ...
```

## Tests

### Lancer les Tests (à implémenter)

```bash
yarn nx test backbone
```

### Structure des Tests

```
src/
├── app/
│   ├── models/
│   │   ├── quote.coffee
│   │   └── quote.spec.coffee
│   ├── views/
│   │   ├── list-quote.coffee
│   │   └── list-quote.spec.coffee
```

## Documentation

- [README.md](./README.md) - Vue d'ensemble
- [ARCHITECTURE.md](./ARCHITECTURE.md) - Architecture détaillée
- [BEST_PRACTICES.md](./BEST_PRACTICES.md) - Bonnes pratiques
- [COMPARISON.md](./COMPARISON.md) - Comparaison avec React
- [IMPLEMENTATION_SUMMARY.md](./IMPLEMENTATION_SUMMARY.md) - Résumé de l'implémentation

## Ressources Externes

### Documentation Officielle
- [Backbone.js](https://backbonejs.org/)
- [CoffeeScript](https://coffeescript.org/)
- [Underscore.js](https://underscorejs.org/)
- [jQuery](https://jquery.com/)

### Tutoriels
- [Backbone Fundamentals](https://addyosmani.com/backbone-fundamentals/)
- [Backbone Patterns](http://ricostacruz.com/backbone-patterns/)

### Outils
- [Backbone Debugger Chrome Extension](https://chrome.google.com/webstore/detail/backbone-debugger/)

## Support

Pour toute question ou problème :

1. Consulter la documentation dans le dossier `apps/backbone/`
2. Vérifier les bonnes pratiques dans `BEST_PRACTICES.md`
3. Comparer avec l'implémentation React dans `apps/react/`

## Prochaines Étapes

1. ✅ Explorer le code dans `src/app/`
2. ✅ Comprendre le flux de données (voir `ARCHITECTURE.md`)
3. ✅ Essayer de créer/éditer/supprimer des citations
4. ✅ Ajouter de nouvelles fonctionnalités
5. ✅ Comparer avec l'implémentation React

Bon développement ! 🚀


