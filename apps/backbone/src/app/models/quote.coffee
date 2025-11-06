# Modèle Backbone pour représenter une citation
# Suit les bonnes pratiques Backbone en définissant les valeurs par défaut et la validation

Backbone = require('backbone')

class Quote extends Backbone.Model
  # URL de base pour les opérations REST
  urlRoot: 'http://localhost:3000/api/quotes'

  # Valeurs par défaut pour un nouveau modèle
  defaults:
    quote: ''
    author: ''

  # Validation des données
  validate: (attrs) ->
    errors = []

    if not attrs.quote or attrs.quote.trim().length == 0
      errors.push('La citation ne peut pas être vide')

    if not attrs.author or attrs.author.trim().length == 0
      errors.push('L\'auteur ne peut pas être vide')

    return errors if errors.length > 0
    return null

  # Parser la réponse du serveur
  # Gérer les réponses vides (par exemple pour DELETE)
  parse: (response) ->
    # Si la réponse est vide ou null, retourner un objet vide
    return {} if not response or Object.keys(response).length == 0
    return response

  # Méthode d'initialisation (si nécessaire)
  initialize: ->
    # Écouter les changements du modèle
    @on 'change', ->
      console.log 'Quote model changed'

    @on 'invalid', (model, error) ->
      console.error 'Validation error:', error

module.exports = Quote


