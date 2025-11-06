module Page.ListQuote exposing (Model, Msg, init, update, view)

import Api
import Data.Quote exposing (Quote)
import Html exposing (..)
import Html.Attributes exposing (..)
import Html.Events exposing (..)
import Http
import Route
import Task


type alias Model =
    { quotes : List Quote
    , searchTerm : String
    , searchCounter : Int
    , isLoading : Bool
    }


type Msg
    = GotQuotes (Result Http.Error (List Quote))
    | SearchChanged String
    | PerformSearch Int


init : ( Model, Cmd Msg )
init =
    ( { quotes = []
      , searchTerm = ""
      , searchCounter = 0
      , isLoading = True
      }
    , Api.getQuotes "" GotQuotes
    )


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        GotQuotes result ->
            case result of
                Ok quotes ->
                    ( { model | quotes = quotes, isLoading = False }, Cmd.none )

                Err _ ->
                    ( { model | isLoading = False }, Cmd.none )

        SearchChanged newSearch ->
            let
                newCounter =
                    model.searchCounter + 1
            in
            ( { model | searchTerm = newSearch, searchCounter = newCounter }
            , Task.perform (\_ -> PerformSearch newCounter) (Task.succeed ())
            )

        PerformSearch counter ->
            if counter == model.searchCounter then
                ( { model | isLoading = True }
                , Api.getQuotes model.searchTerm GotQuotes
                )

            else
                ( model, Cmd.none )


view : Model -> Html Msg
view model =
    div [ class "container" ]
        [ h1 [ class "page-title" ]
            [ text "Citations"
            , a [ Route.href Route.NewQuote, class "link-primary" ]
                [ text "Ajouter" ]
            ]
        , input
            [ type_ "text"
            , class "input"
            , placeholder "Rechercher une citation"
            , value model.searchTerm
            , onInput SearchChanged
            ]
            []
        , if model.isLoading then
            viewCard True [ text "Chargement des citations en cours..." ]

          else if List.isEmpty model.quotes then
            viewCard False [ text "Aucune citation trouvée" ]

          else
            div [ class "list" ]
                (List.map viewQuoteItem model.quotes)
        ]


viewQuoteItem : Quote -> Html Msg
viewQuoteItem quote =
    a [ Route.href (Route.EditQuote quote.id), class "card-link" ]
        [ viewCard False
            [ div [ class "card-content" ] [ text quote.quote ]
            , div [ class "card-author" ] [ text quote.author ]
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

