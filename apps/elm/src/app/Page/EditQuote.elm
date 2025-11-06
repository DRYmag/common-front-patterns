module Page.EditQuote exposing (Model, Msg, init, update, view)

import Api
import Browser.Navigation as Nav
import Data.Quote exposing (Quote)
import Html exposing (..)
import Html.Attributes exposing (..)
import Html.Events exposing (..)
import Http
import Route


type alias Model =
    { navKey : Nav.Key
    , quoteId : Maybe Int
    , quote : Maybe Quote
    , formData : FormData
    , isLoading : Bool
    }


type alias FormData =
    { quote : String
    , author : String
    }


type Msg
    = GotQuote (Result Http.Error Quote)
    | UpdateQuoteField String
    | UpdateAuthorField String
    | SubmitForm
    | QuoteSaved (Result Http.Error Quote)
    | DeleteQuote
    | QuoteDeleted (Result Http.Error ())


init : Nav.Key -> Maybe Int -> ( Model, Cmd Msg )
init navKey maybeId =
    case maybeId of
        Just id ->
            ( { navKey = navKey
              , quoteId = Just id
              , quote = Nothing
              , formData = { quote = "", author = "" }
              , isLoading = True
              }
            , Api.getQuote id GotQuote
            )

        Nothing ->
            ( { navKey = navKey
              , quoteId = Nothing
              , quote = Nothing
              , formData = { quote = "", author = "" }
              , isLoading = False
              }
            , Cmd.none
            )


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        GotQuote result ->
            case result of
                Ok quote ->
                    ( { model
                        | quote = Just quote
                        , formData = { quote = quote.quote, author = quote.author }
                        , isLoading = False
                      }
                    , Cmd.none
                    )

                Err _ ->
                    ( { model | isLoading = False }, Cmd.none )

        UpdateQuoteField value ->
            let
                oldForm =
                    model.formData

                newForm =
                    { oldForm | quote = value }
            in
            ( { model | formData = newForm }, Cmd.none )

        UpdateAuthorField value ->
            let
                oldForm =
                    model.formData

                newForm =
                    { oldForm | author = value }
            in
            ( { model | formData = newForm }, Cmd.none )

        SubmitForm ->
            case model.quote of
                Just quote ->
                    ( model
                    , Api.updateQuote
                        { id = quote.id
                        , quote = model.formData.quote
                        , author = model.formData.author
                        }
                        QuoteSaved
                    )

                Nothing ->
                    ( model
                    , Api.createQuote
                        { quote = model.formData.quote
                        , author = model.formData.author
                        }
                        QuoteSaved
                    )

        QuoteSaved result ->
            case result of
                Ok _ ->
                    ( model, Route.pushUrl model.navKey Route.ListQuotes )

                Err _ ->
                    ( model, Cmd.none )

        DeleteQuote ->
            case model.quote of
                Just quote ->
                    ( model, Api.deleteQuote quote.id QuoteDeleted )

                Nothing ->
                    ( model, Cmd.none )

        QuoteDeleted result ->
            case result of
                Ok _ ->
                    ( model, Route.pushUrl model.navKey Route.ListQuotes )

                Err _ ->
                    ( model, Cmd.none )


view : Model -> Html Msg
view model =
    let
        isEdit =
            model.quote /= Nothing
    in
    div [ class "container" ]
        [ h1 [ class "page-title" ]
            [ text
                (if isEdit then
                    "Modifier"

                 else
                    "Créer"
                )
            ]
        , if model.isLoading && isEdit then
            viewCard True [ text "Chargement..." ]

          else
            Html.form [ onSubmit SubmitForm ]
                [ div [ class "form-group" ]
                    [ label [ class "form-label", for "quote" ]
                        [ text "Citation" ]
                    , textarea
                        [ class "input"
                        , id "quote"
                        , name "quote"
                        , rows 5
                        , value model.formData.quote
                        , onInput UpdateQuoteField
                        , required True
                        ]
                        []
                    ]
                , div [ class "form-group-large" ]
                    [ label [ class "form-label", for "author" ]
                        [ text "Auteur" ]
                    , input
                        [ class "input"
                        , id "author"
                        , name "author"
                        , type_ "text"
                        , value model.formData.author
                        , onInput UpdateAuthorField
                        , required True
                        ]
                        []
                    ]
                , div [ class "flex flex-end flex-gap" ]
                    [ if isEdit then
                        button
                            [ type_ "button"
                            , class "btn btn-danger"
                            , onClick DeleteQuote
                            ]
                            [ text "Supprimer" ]

                      else
                        text ""
                    , button
                        [ type_ "submit"
                        , class "btn btn-primary"
                        ]
                        [ text "Enregistrer" ]
                    ]
                ]
        ]


viewCard : Bool -> List (Html Msg) -> Html Msg
viewCard isPrimary children =
    div
        [ class
            (if isPrimary then
                "card card-primary"

             else
                "card"
            )
        ]
        children

