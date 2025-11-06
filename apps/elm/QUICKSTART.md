# Guide de Démarrage Rapide - Elm

Ce guide vous aidera à démarrer rapidement avec l'application Elm.

## Prérequis

- Node.js (v16+)
- Yarn
- Backend API en cours d'exécution sur `http://localhost:3000`

## Installation

Les dépendances sont déjà installées au niveau du workspace, incluant :
- **Elm** : Installé automatiquement comme dépendance npm (`elm@0.19.1-6`)
- **Packages Elm** : Définis dans `elm.json` et installés automatiquement lors de la première compilation

## Démarrage Rapide

### 1. Démarrer le Backend (API)

Dans un terminal :

```bash
yarn nx serve api
```

L'API sera disponible sur `http://localhost:3000`

### 2. Démarrer l'Application Elm

Dans un autre terminal :

```bash
yarn nx serve elm
```

L'application sera disponible sur `http://localhost:4204`

### 3. Ouvrir dans le Navigateur

Ouvrez votre navigateur à l'adresse : http://localhost:4204

## Commandes Principales

### Développement

```bash
# Démarrer le serveur de développement
yarn nx serve elm

# Le HMR est désactivé car Elm a son propre système
```

### Build

```bash
# Build de production (optimisé)
yarn nx build elm

# Build de développement
yarn nx build elm --configuration=development
```

### Elm REPL

```bash
# Ouvrir le REPL Elm (dans le dossier apps/elm)
cd apps/elm
elm repl
```

### Elm Reactor (mode debug)

```bash
# Démarrer Elm Reactor pour le debugging
cd apps/elm
elm reactor
```

## Structure du Projet

```
apps/elm/
├── src/
│   ├── app/
│   │   └── Main.elm           # Code principal (Model, Update, View)
│   ├── main.js                # Point d'entrée JS
│   ├── index.html             # Template HTML
│   └── styles.css             # Styles Tailwind
├── elm.json                   # Dépendances Elm
├── webpack.config.js          # Configuration build
└── project.json               # Configuration Nx
```

## Fonctionnalités Disponibles

### Liste des Citations
- Afficher toutes les citations
- Rechercher des citations (recherche immédiate)
- Cliquer sur une citation pour l'éditer

**Route :** `/#/quote`

### Créer une Citation
- Remplir le formulaire (citation + auteur)
- Validation native HTML5
- Sauvegarde dans le backend

**Route :** `/#/quote/new`

### Éditer une Citation
- Modifier la citation ou l'auteur
- Sauvegarder les modifications
- Supprimer la citation

**Route :** `/#/quote/:id`

## Développement avec Elm

### Comprendre l'Architecture TEA

The Elm Architecture (TEA) se compose de trois parties :

```elm
-- MODEL : L'état de votre application
type alias Model =
    { quotes : List Quote
    , searchTerm : String
    -- ...
    }

-- UPDATE : Comment l'état change
update : Msg -> Model -> ( Model, Cmd Msg )
update msg model =
    case msg of
        SearchChanged newSearch ->
            ( { model | searchTerm = newSearch }, Cmd.none )
        -- ...

-- VIEW : Comment afficher l'état
view : Model -> Html Msg
view model =
    div [] [ text model.searchTerm ]
```

### Ajouter un Nouveau Champ au Modèle

1. Modifier le type `Model` :

```elm
type alias Model =
    { -- ... champs existants
    , newField : String
    }
```

2. Initialiser le champ dans `init` :

```elm
model =
    { -- ... autres champs
    , newField = ""
    }
```

3. Le compilateur vous guidera pour mettre à jour le reste !

### Ajouter un Nouveau Message

1. Ajouter le message au type `Msg` :

```elm
type Msg
    = -- ... messages existants
    | NewMessage String
```

2. Gérer le message dans `update` :

```elm
update msg model =
    case msg of
        -- ... autres cas
        NewMessage value ->
            ( { model | newField = value }, Cmd.none )
```

### Ajouter un Nouvel Appel API

1. Créer un décodeur pour le type de retour :

```elm
type alias Author =
    { id : Int
    , name : String
    }

authorDecoder : Decoder Author
authorDecoder =
    Decode.map2 Author
        (field "id" int)
        (field "name" string)
```

2. Créer la fonction HTTP :

```elm
getAuthors : Cmd Msg
getAuthors =
    Http.get
        { url = apiUrl ++ "/authors"
        , expect = Http.expectJson GotAuthors (Decode.list authorDecoder)
        }
```

3. Ajouter le message de réponse :

```elm
type Msg
    = -- ...
    | GotAuthors (Result Http.Error (List Author))
```

4. Gérer la réponse dans `update` :

```elm
update msg model =
    case msg of
        -- ...
        GotAuthors result ->
            case result of
                Ok authors ->
                    ( { model | authors = authors }, Cmd.none )
                Err _ ->
                    ( model, Cmd.none )
```

### Ajouter des Styles Tailwind

Les classes Tailwind sont utilisées directement dans le code Elm :

```elm
div [ class "p-4 bg-white rounded-lg shadow-md" ]
    [ h1 [ class "text-2xl font-bold" ] [ text "Titre" ]
    , p [ class "text-gray-600" ] [ text "Contenu" ]
    ]
```

## Debugging

### Elm Debugger

Elm a un debugger intégré qui permet de :
- Voir l'historique des messages
- Revenir en arrière dans le temps
- Importer/exporter l'état

Pour l'activer, utilisez `elm reactor` ou ajoutez `debug: true` dans le webpack config.

### Messages du Compilateur

Le compilateur Elm est votre meilleur ami ! Il donne des messages d'erreur très clairs :

```
-- TYPE MISMATCH ----------------------------------------

The 1st argument to `text` is not what I expect:

8|     text 42
            ^^
This argument is an `Int`:

    Int

But `text` needs the 1st argument to be:

    String

Hint: Try using String.fromInt to convert it to a string?
```

### Console.log en Elm

Utilisez `Debug.log` pour afficher des valeurs :

```elm
update msg model =
    let
        _ = Debug.log "Message reçu" msg
    in
    -- ... reste du code
```

**⚠️ Attention** : `Debug.log` ne fonctionne qu'en mode développement.

## Bonnes Pratiques

### 1. Laissez le Compilateur Vous Guider

Le compilateur Elm détecte beaucoup d'erreurs. Lisez ses messages et suivez ses suggestions.

### 2. Utilisez des Types Personnalisés

```elm
-- ✓ Bon : Type explicite
type Page
    = Home
    | ListQuotes
    | EditQuote Int

-- ✗ À éviter : String magique
page : String
page = "list-quotes"
```

### 3. Gérez Tous les Cas

Le pattern matching doit être exhaustif :

```elm
-- ✓ Bon : Tous les cas gérés
case result of
    Ok data -> -- ...
    Err error -> -- ...

-- ✗ Le compilateur refusera un pattern non exhaustif
```

### 4. Décodeurs JSON Robustes

Utilisez des décodeurs explicites plutôt que de faire confiance aux données :

```elm
-- ✓ Bon : Validation explicite
quoteDecoder : Decoder Quote
quoteDecoder =
    Decode.map3 Quote
        (field "id" int)
        (field "quote" string)
        (field "author" string)
```

## Problèmes Courants

### Le serveur ne démarre pas

**Problème :** Port 4204 déjà utilisé

**Solution :**
```json
// Modifier le port dans project.json
"serve": {
  "options": {
    "port": 4205
  }
}
```

### Erreur de compilation Elm

**Problème :** `elm.json` mal configuré

**Solution :**
```bash
# Réinstaller les dépendances Elm
cd apps/elm
rm -rf elm-stuff
elm make src/app/Main.elm
```

### Les styles Tailwind ne s'appliquent pas

**Problème :** Classes non générées

**Solution :**
- Vérifier que `styles.css` contient les directives Tailwind
- Vérifier `tailwind.config.js`
- Redémarrer le serveur

### Erreur "Cannot find module 'elm-webpack-loader'"

**Problème :** Dépendance manquante

**Solution :**
```bash
# Installer elm-webpack-loader
yarn add -D elm-webpack-loader
```

## Tests (à implémenter)

Elm a un excellent framework de test : `elm-test`

### Installation

```bash
cd apps/elm
elm install elm-explorations/test
```

### Exemple de test

```elm
module QuoteTests exposing (..)

import Expect
import Test exposing (..)

suite : Test
suite =
    describe "Quote validation"
        [ test "Empty quote is invalid" <|
            \_ ->
                validateQuote ""
                    |> Expect.equal False
        ]
```

## Documentation

- [README.md](./README.md) - Vue d'ensemble
- Documentation officielle Elm : https://guide.elm-lang.org/

## Ressources Externes

### Documentation Officielle
- [Elm Guide](https://guide.elm-lang.org/)
- [Elm Packages](https://package.elm-lang.org/)
- [Elm Syntax Reference](https://elm-lang.org/docs/syntax)

### Tutoriels
- [Beginning Elm](https://elmprogramming.com/)
- [Elm in Action](https://www.manning.com/books/elm-in-action)
- [Exercism Elm Track](https://exercism.org/tracks/elm)

### Communauté
- [Elm Discourse](https://discourse.elm-lang.org/)
- [Elm Slack](https://elmlang.herokuapp.com/)
- [Elm Radio Podcast](https://elm-radio.com/)

## Support

Pour toute question ou problème :

1. Consulter la documentation dans le dossier `apps/elm/`
2. Lire le [Guide Elm officiel](https://guide.elm-lang.org/)
3. Comparer avec l'implémentation React dans `apps/react/`
4. Demander de l'aide sur [Elm Discourse](https://discourse.elm-lang.org/)

## Prochaines Étapes

1. ✅ Explorer le code dans `src/app/Main.elm`
2. ✅ Comprendre The Elm Architecture (Model, Update, View)
3. ✅ Essayer de créer/éditer/supprimer des citations
4. ✅ Modifier le code et voir les messages du compilateur
5. ✅ Ajouter de nouvelles fonctionnalités
6. ✅ Comparer avec l'implémentation React

Bon développement ! 🚀

