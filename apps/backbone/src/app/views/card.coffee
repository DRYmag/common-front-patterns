# Vue Backbone pour afficher une carte (composant réutilisable)
# Suit le pattern de composition de vues de Backbone

Backbone = require('backbone')
$ = require('jquery')

class CardView extends Backbone.View
  # Tag HTML pour l'élément
  tagName: 'div'

  # Classes CSS pour la carte
  className: 'block p-4 rounded-md border'

  # Template pour la carte
  template: (data) ->
    """
    #{data.content}
    """

  # Initialisation de la vue
  initialize: (options = {}) ->
    @isPrimary = options.isPrimary or false
    @content = options.content or ''
    @onClick = options.onClick or null

  # Événements de la vue
  events:
    'click': 'handleClick'

  # Gestionnaire de clic
  handleClick: (e) ->
    if @onClick
      @onClick(e)

  # Rendu de la vue
  render: ->
    html = @template
      isPrimary: @isPrimary
      content: @content

    @$el.html(html)

    # Ajouter la classe primary si nécessaire
    if @isPrimary
      @$el.addClass('bg-lime-600 border-lime-600 text-white')
    else
      @$el.addClass('border-gray-300')

    return @

  # Nettoyer la vue
  remove: ->
    @$el.remove()
    @stopListening()
    return @

module.exports = CardView


