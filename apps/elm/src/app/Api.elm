module Api exposing
    ( createQuote
    , deleteQuote
    , getQuote
    , getQuotes
    , updateQuote
    )

import Data.Quote as Quote exposing (Quote)
import Http
import Json.Encode as Encode


apiUrl : String
apiUrl =
    "http://localhost:3000/api"



-- GET /api/quotes


getQuotes : String -> (Result Http.Error (List Quote) -> msg) -> Cmd msg
getQuotes search toMsg =
    let
        url =
            if String.isEmpty search then
                apiUrl ++ "/quotes"

            else
                apiUrl ++ "/quotes?search=" ++ search
    in
    Http.get
        { url = url
        , expect = Http.expectJson toMsg Quote.listDecoder
        }



-- GET /api/quotes/:id


getQuote : Int -> (Result Http.Error Quote -> msg) -> Cmd msg
getQuote id toMsg =
    Http.get
        { url = apiUrl ++ "/quotes/" ++ String.fromInt id
        , expect = Http.expectJson toMsg Quote.decoder
        }



-- POST /api/quotes


createQuote : { quote : String, author : String } -> (Result Http.Error Quote -> msg) -> Cmd msg
createQuote data toMsg =
    Http.post
        { url = apiUrl ++ "/quotes"
        , body =
            Http.jsonBody
                (Encode.object
                    [ ( "quote", Encode.string data.quote )
                    , ( "author", Encode.string data.author )
                    ]
                )
        , expect = Http.expectJson toMsg Quote.decoder
        }



-- PUT /api/quotes/:id


updateQuote : Quote -> (Result Http.Error Quote -> msg) -> Cmd msg
updateQuote quote toMsg =
    Http.request
        { method = "PUT"
        , headers = []
        , url = apiUrl ++ "/quotes/" ++ String.fromInt quote.id
        , body =
            Http.jsonBody
                (Encode.object
                    [ ( "quote", Encode.string quote.quote )
                    , ( "author", Encode.string quote.author )
                    ]
                )
        , expect = Http.expectJson toMsg Quote.decoder
        , timeout = Nothing
        , tracker = Nothing
        }



-- DELETE /api/quotes/:id


deleteQuote : Int -> (Result Http.Error () -> msg) -> Cmd msg
deleteQuote id toMsg =
    Http.request
        { method = "DELETE"
        , headers = []
        , url = apiUrl ++ "/quotes/" ++ String.fromInt id
        , body = Http.emptyBody
        , expect = Http.expectWhatever toMsg
        , timeout = Nothing
        , tracker = Nothing
        }

