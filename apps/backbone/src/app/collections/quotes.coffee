# Collection Backbone pour gérer plusieurs citations
# Suit les bonnes pratiques en définissant l'URL et le modèle

Backbone = require('backbone')
Quote = require('../models/quote')

class Quotes extends Backbone.Collection
  # Le modèle utilisé par cette collection
  model: Quote

  # URL pour les opérations REST
  url: 'http://localhost:3000/api/quotes'

  # Méthode pour filtrer les citations par recherche
  # Cette méthode est locale et ne fait pas d'appel API
  search: (query) ->
    return @ if not query or query.trim().length == 0

    pattern = new RegExp(query, 'i')
    filtered = @filter (quote) ->
      pattern.test(quote.get('quote')) or pattern.test(quote.get('author'))

    new Quotes(filtered)

  # Initialisation de la collection
  initialize: ->
    # Écouter les événements de la collection
    @on 'add', (model) ->
      console.log 'Quote added to collection'

    @on 'remove', (model) ->
      console.log 'Quote removed from collection'

    @on 'reset', ->
      console.log 'Collection reset'

module.exports = Quotes


