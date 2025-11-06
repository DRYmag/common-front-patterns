# Vue Backbone pour créer ou éditer une citation
# Suit les bonnes pratiques en utilisant les événements de formulaire

Backbone = require('backbone')
$ = require('jquery')
_ = require('underscore')
Quote = require('../models/quote')
CardView = require('./card')

class EditQuoteView extends Backbone.View
  # Tag HTML pour l'élément
  tagName: 'div'
  className: 'p-4'

  # Template pour la vue
  template: _.template('''
    <h1 class="text-2xl font-bold border-b border-gray-200 pb-4 mb-4">
      <%= isNew ? "Créer" : "Modifier" %>
    </h1>

    <div id="loading-container"></div>
    <div id="form-container"></div>
  ''')

  # Template du formulaire
  formTemplate: _.template('''
    <form id="quote-form">
      <div class="mb-4">
        <label class="block font-bold" for="quote">Citation</label>
        <textarea
          class="w-full border border-gray-300 rounded-md p-2"
          id="quote"
          name="quote"
          rows="5"
          required
        ><%= quote %></textarea>
      </div>

      <div class="mb-8">
        <label class="block font-bold" for="author">Auteur</label>
        <input
          class="w-full border border-gray-300 rounded-md p-2"
          id="author"
          name="author"
          type="text"
          value="<%= author %>"
          required
        />
      </div>

      <div class="flex justify-end gap-4">
        <% if (!isNew) { %>
          <button
            type="button"
            id="delete-btn"
            class="bg-red-600 text-white px-4 py-2 rounded-md disabled:opacity-50"
          >
            Supprimer
          </button>
        <% } %>
        <button
          type="submit"
          class="bg-lime-600 text-white px-4 py-2 rounded-md disabled:opacity-50"
        >
          Enregistrer
        </button>
      </div>
    </form>
  ''')

  # Événements de la vue
  events:
    'submit #quote-form': 'handleSubmit'
    'click #delete-btn': 'handleDelete'

  # Initialisation de la vue
  initialize: (options = {}) ->
    @quoteId = options.quoteId
    @isLoading = true
    @isNew = not @quoteId

    if @isNew
      # Créer un nouveau modèle vide
      @model = new Quote()
      @isLoading = false
    else
      # Charger le modèle existant
      @model = new Quote({ id: @quoteId })
      @listenTo @model, 'sync', @onSync
      @listenTo @model, 'error', @handleError
      @model.fetch()

  # Gestionnaire de soumission du formulaire
  handleSubmit: (e) ->
    e.preventDefault()

    # Récupérer les valeurs du formulaire
    formData =
      quote: @$('#quote').val().trim()
      author: @$('#author').val().trim()

    # Mettre à jour le modèle
    if @isNew
      # Créer une nouvelle citation
      @model.set(formData)

      if @model.isValid()
        @model.save null,
          success: =>
            # Rediriger vers la liste
            Backbone.history.navigate('quote', { trigger: true })
          error: (model, response) =>
            alert('Erreur lors de la création de la citation')
            console.error response
      else
        alert(@model.validationError.join('\n'))
    else
      # Mettre à jour la citation existante
      @model.set(formData)

      if @model.isValid()
        @model.save null,
          success: =>
            # Rediriger vers la liste
            Backbone.history.navigate('quote', { trigger: true })
          error: (model, response) =>
            alert('Erreur lors de la mise à jour de la citation')
            console.error response
      else
        alert(@model.validationError.join('\n'))

  # Gestionnaire de suppression
  handleDelete: (e) ->
    e.preventDefault()

    if confirm('Êtes-vous sûr de vouloir supprimer cette citation ?')
      @model.destroy
        wait: true
        success: =>
          # Rediriger vers la liste
          Backbone.history.navigate('quote', { trigger: true })
        error: (model, response) =>
          # Vérifier si c'est vraiment une erreur (status >= 400)
          # Parfois les réponses vides (204) sont considérées comme erreurs
          if response.status and response.status >= 200 and response.status < 300
            # En fait c'était un succès, juste une réponse vide
            Backbone.history.navigate('quote', { trigger: true })
          else
            alert('Erreur lors de la suppression de la citation')
            console.error response

  # Gestionnaire de succès du chargement
  onSync: ->
    @isLoading = false
    @render()

  # Gestionnaire d'erreur
  handleError: (model, response) ->
    console.error 'Error loading quote:', response
    @isLoading = false
    @render()

  # Rendu de la vue
  render: ->
    # Rendu du template principal
    @$el.html(@template({ isNew: @isNew }))

    if @isLoading
      @renderLoading()
    else
      @renderForm()

    return @

  # Rendu du message de chargement
  renderLoading: ->
    container = @$('#loading-container')
    cardView = new CardView
      isPrimary: true
      content: 'Chargement...'
    container.html(cardView.render().el)

  # Rendu du formulaire
  renderForm: ->
    container = @$('#form-container')
    html = @formTemplate
      isNew: @isNew
      quote: _.escape(@model.get('quote') or '')
      author: _.escape(@model.get('author') or '')
    container.html(html)

  # Nettoyer la vue
  remove: ->
    @stopListening()
    @$el.remove()
    return @

module.exports = EditQuoteView


