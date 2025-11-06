module Main exposing (main)

import Browser
import Browser.Navigation as Nav
import Html exposing (Html)
import Page.EditQuote as EditQuote
import Page.ListQuote as ListQuote
import Route exposing (Route)
import Url exposing (Url)



-- MAIN


main : Program () Model Msg
main =
    Browser.application
        { init = init
        , view = view
        , update = update
        , subscriptions = subscriptions
        , onUrlChange = UrlChanged
        , onUrlRequest = LinkClicked
        }



-- MODEL


type Model
    = Redirect Nav.Key
    | NotFound Nav.Key
    | ListQuotes Nav.Key ListQuote.Model
    | EditQuote Nav.Key EditQuote.Model


init : () -> Url -> Nav.Key -> ( Model, Cmd Msg )
init _ url navKey =
    changeRouteTo (Route.fromUrl url) (Redirect navKey)



-- UPDATE


type Msg
    = LinkClicked Browser.UrlRequest
    | UrlChanged Url
    | GotListQuoteMsg ListQuote.Msg
    | GotEditQuoteMsg EditQuote.Msg


update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case ( msg, model ) of
        ( LinkClicked urlRequest, _ ) ->
            case urlRequest of
                Browser.Internal url ->
                    ( model, Nav.pushUrl (toNavKey model) (Url.toString url) )

                Browser.External href ->
                    ( model, Nav.load href )

        ( UrlChanged url, _ ) ->
            changeRouteTo (Route.fromUrl url) model

        ( GotListQuoteMsg subMsg, ListQuotes navKey listQuoteModel ) ->
            ListQuote.update subMsg listQuoteModel
                |> updateWith (ListQuotes navKey) GotListQuoteMsg

        ( GotEditQuoteMsg subMsg, EditQuote navKey editQuoteModel ) ->
            EditQuote.update subMsg editQuoteModel
                |> updateWith (EditQuote navKey) GotEditQuoteMsg

        ( _, _ ) ->
            ( model, Cmd.none )


changeRouteTo : Maybe Route -> Model -> ( Model, Cmd Msg )
changeRouteTo maybeRoute model =
    let
        navKey =
            toNavKey model
    in
    case maybeRoute of
        Nothing ->
            ( NotFound navKey, Cmd.none )

        Just Route.Home ->
            ( model, Route.pushUrl navKey Route.ListQuotes )

        Just Route.ListQuotes ->
            ListQuote.init
                |> updateWith (ListQuotes navKey) GotListQuoteMsg

        Just Route.NewQuote ->
            EditQuote.init navKey Nothing
                |> updateWith (EditQuote navKey) GotEditQuoteMsg

        Just (Route.EditQuote id) ->
            EditQuote.init navKey (Just id)
                |> updateWith (EditQuote navKey) GotEditQuoteMsg


updateWith : (subModel -> Model) -> (subMsg -> Msg) -> ( subModel, Cmd subMsg ) -> ( Model, Cmd Msg )
updateWith toModel toMsg ( subModel, subCmd ) =
    ( toModel subModel
    , Cmd.map toMsg subCmd
    )


toNavKey : Model -> Nav.Key
toNavKey model =
    case model of
        Redirect navKey ->
            navKey

        NotFound navKey ->
            navKey

        ListQuotes navKey _ ->
            navKey

        EditQuote navKey _ ->
            navKey



-- SUBSCRIPTIONS


subscriptions : Model -> Sub Msg
subscriptions _ =
    Sub.none



-- VIEW


view : Model -> Browser.Document Msg
view model =
    let
        viewPage toMsg config =
            let
                { title, body } =
                    config
            in
            { title = title
            , body = List.map (Html.map toMsg) body
            }
    in
    case model of
        Redirect _ ->
            { title = "Redirecting..."
            , body = []
            }

        NotFound _ ->
            { title = "Not Found"
            , body = [ Html.text "Page not found" ]
            }

        ListQuotes _ listQuoteModel ->
            viewPage GotListQuoteMsg
                { title = "Citations - Elm"
                , body = [ ListQuote.view listQuoteModel ]
                }

        EditQuote _ editQuoteModel ->
            viewPage GotEditQuoteMsg
                { title = "Éditer - Elm"
                , body = [ EditQuote.view editQuoteModel ]
                }
