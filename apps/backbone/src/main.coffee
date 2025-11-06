# Point d'entrée principal de l'application Backbone
# Configure et démarre l'application

# Imports
Backbone = require('backbone')
$ = require('jquery')
AppRouter = require('./app/router')

# Importer les styles
require('./styles.css')

# Assigner jQuery à Backbone (nécessaire pour Backbone)
Backbone.$ = $

# Fonction d'initialisation de l'application
initApp = ->
  console.log 'Initializing Backbone app...'

  # Créer le router
  router = new AppRouter()

  # Démarrer l'historique Backbone
  if not Backbone.History.started
    Backbone.history.start()

  console.log 'Backbone app initialized!'

# Démarrer l'application quand le DOM est prêt
$ ->
  initApp()


