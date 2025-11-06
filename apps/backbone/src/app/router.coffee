# Router Backbone pour gérer la navigation
# Suit les bonnes pratiques en utilisant le routing Backbone

Backbone = require('backbone')
$ = require('jquery')
ListQuoteView = require('./views/list-quote')
EditQuoteView = require('./views/edit-quote')

class AppRouter extends Backbone.Router
  # Définition des routes
  routes:
    '': 'redirectToQuotes'
    'quote': 'listQuotes'
    'quote/new': 'createQuote'
    'quote/:id': 'editQuote'

  # Initialisation du router
  initialize: ->
    @currentView = null

  # Redirection vers la liste des citations
  redirectToQuotes: ->
    @navigate('quote', { trigger: true, replace: true })

  # Afficher la liste des citations
  listQuotes: ->
    @switchView(new ListQuoteView())

  # Créer une nouvelle citation
  createQuote: ->
    @switchView(new EditQuoteView())

  # Éditer une citation existante
  editQuote: (id) ->
    @switchView(new EditQuoteView({ quoteId: parseInt(id, 10) }))

  # Changer de vue (nettoyer l'ancienne vue)
  switchView: (view) ->
    # Nettoyer l'ancienne vue
    if @currentView
      @currentView.remove()

    # Définir la nouvelle vue
    @currentView = view

    # Rendu et ajout au DOM
    $('#app').html(@currentView.render().el)

module.exports = AppRouter


