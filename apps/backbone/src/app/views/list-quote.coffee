# Vue Backbone pour afficher la liste des citations
# Suit les bonnes pratiques en utilisant les événements Backbone et le debounce

Backbone = require('backbone')
$ = require('jquery')
_ = require('underscore')
Quotes = require('../collections/quotes')
CardView = require('./card')

class ListQuoteView extends Backbone.View
  # Tag HTML pour l'élément
  tagName: 'div'
  className: 'p-4'

  # Template pour la vue
  template: _.template('''
    <h1 class="text-2xl font-bold border-b border-gray-200 pb-4 mb-4 flex items-center justify-between">
      Citations
      <a href="#/quote/new" class="text-lime-600 font-normal text-lg">Ajouter</a>
    </h1>

    <input
      type="text"
      class="block w-full mb-4 p-2 border border-gray-300 rounded-md"
      placeholder="Rechercher une citation"
      id="search-input"
      value="<%= searchQuery %>"
    />

    <div id="quotes-container" class="space-y-4"></div>
  ''')

  # Événements de la vue
  events:
    'input #search-input': 'handleSearch'

  # Initialisation de la vue
  initialize: ->
    # Créer la collection
    @collection = new Quotes()
    @isLoading = true
    @searchQuery = ''

    # Écouter les changements de la collection
    @listenTo @collection, 'sync', @onSync
    @listenTo @collection, 'error', @handleError

    # Créer une version debounced de la fonction de recherche
    @debouncedSearch = _.debounce(@performSearch, 300)

    # Charger les citations
    @loadQuotes()

  # Charger les citations depuis l'API
  loadQuotes: ->
    @isLoading = true
    @render()
    @collection.fetch()

  # Gestionnaire de recherche avec debounce
  handleSearch: (e) ->
    @searchQuery = $(e.currentTarget).val()
    @debouncedSearch()

  # Effectuer la recherche
  performSearch: =>
    @isLoading = true
    @render()

    if @searchQuery.trim().length > 0
      # Fetch avec paramètre de recherche
      @collection.fetch
        data: { search: @searchQuery }
    else
      @collection.fetch()

  # Gestionnaire de succès du chargement
  onSync: ->
    @isLoading = false
    @render()

  # Gestionnaire d'erreur
  handleError: (collection, response) ->
    console.error 'Error loading quotes:', response
    @isLoading = false
    @render()

  # Rendu de la vue principale
  render: ->
    # Vérifier si c'est le premier rendu
    if @$('#quotes-container').length == 0
      # Premier rendu : créer toute la structure
      @$el.html(@template({ searchQuery: @searchQuery }))
    else
      # Mise à jour : seulement mettre à jour la valeur de l'input si nécessaire
      currentValue = @$('#search-input').val()
      if currentValue != @searchQuery
        @$('#search-input').val(@searchQuery)

    @renderQuotes()
    return @

  # Rendu de la liste des citations
  renderQuotes: ->
    container = @$('#quotes-container')
    container.empty()

    if @isLoading
      cardView = new CardView
        isPrimary: true
        content: 'Chargement des citations en cours...'
      container.append(cardView.render().el)
      return

    if @collection.length == 0
      cardView = new CardView
        content: 'Aucune citation trouvée'
      container.append(cardView.render().el)
      return

    # Afficher chaque citation
    @collection.each (quote) =>
      quoteCard = @createQuoteCard(quote)
      container.append(quoteCard)

  # Créer une carte pour une citation
  createQuoteCard: (quote) ->
    $link = $('<a>')
      .attr('href', "#/quote/#{quote.get('id')}")
      .addClass('block')

    content = """
      <div class="text-lg mb-2">#{_.escape(quote.get('quote'))}</div>
      <div class="text-lime-700">#{_.escape(quote.get('author'))}</div>
    """

    cardView = new CardView
      content: content

    $link.append(cardView.render().el)
    return $link

  # Nettoyer la vue
  remove: ->
    @stopListening()
    @$el.remove()
    return @

module.exports = ListQuoteView


