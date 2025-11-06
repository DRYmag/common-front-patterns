module Route exposing (Route(..), fromUrl, href, pushUrl)

import Browser.Navigation as Nav
import Html exposing (Attribute)
import Html.Attributes as Attr
import Url exposing (Url)
import Url.Parser as Parser exposing ((</>), Parser, int, oneOf, s, top)


type Route
    = Home
    | ListQuotes
    | NewQuote
    | EditQuote Int


parser : Parser (Route -> a) a
parser =
    oneOf
        [ Parser.map Home top
        , Parser.map ListQuotes (s "quote")
        , Parser.map NewQuote (s "quote" </> s "new")
        , Parser.map EditQuote (s "quote" </> int)
        ]


fromUrl : Url -> Maybe Route
fromUrl url =
    Parser.parse parser url


href : Route -> Attribute msg
href targetRoute =
    Attr.href (routeToString targetRoute)


pushUrl : Nav.Key -> Route -> Cmd msg
pushUrl key route =
    Nav.pushUrl key (routeToString route)


routeToString : Route -> String
routeToString route =
    let
        pieces =
            case route of
                Home ->
                    []

                ListQuotes ->
                    [ "quote" ]

                NewQuote ->
                    [ "quote", "new" ]

                EditQuote id ->
                    [ "quote", String.fromInt id ]
    in
    "/" ++ String.join "/" pieces

