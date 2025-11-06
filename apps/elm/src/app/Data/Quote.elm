module Data.Quote exposing (Quote, decoder, listDecoder)

import Json.Decode as Decode exposing (Decoder)


type alias Quote =
    { id : Int
    , quote : String
    , author : String
    }


decoder : Decoder Quote
decoder =
    Decode.map3 Quote
        (Decode.field "id" Decode.int)
        (Decode.field "quote" Decode.string)
        (Decode.field "author" Decode.string)


listDecoder : Decoder (List Quote)
listDecoder =
    Decode.list decoder

