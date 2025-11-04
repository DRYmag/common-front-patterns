# Architecture de l'Application Flutter

## Vue d'Ensemble

Cette application Flutter implémente une architecture moderne et scalable basée sur les bonnes pratiques de la communauté Flutter.

## Structure des Dossiers

```
lib/
├── core/                           # Code partagé et fondamental
│   ├── constants/                  # Constantes de l'application
│   │   └── api_constants.dart      # Configuration API
│   ├── models/                     # Modèles de données
│   │   └── quote.dart              # Modèle Quote
│   ├── providers/                  # Providers globaux
│   │   └── api_provider.dart       # Provider du service API
│   ├── routing/                    # Configuration du routing
│   │   └── app_router.dart         # Routes de l'application
│   └── services/                   # Services métier
│       └── api_service.dart        # Service d'appels API
├── features/                       # Fonctionnalités de l'application
│   └── quotes/                     # Feature quotes
│       ├── pages/                  # Pages UI
│       │   ├── list_quote_page.dart
│       │   └── edit_quote_page.dart
│       └── providers/              # Providers spécifiques
│           └── quotes_provider.dart
├── shared/                         # Code réutilisable
│   └── widgets/                    # Widgets partagés
│       └── card_widget.dart        # Widget Card
└── main.dart                       # Point d'entrée de l'application
```

## Flux de Données

```
┌─────────────┐
│   UI Layer  │  Pages & Widgets
└──────┬──────┘
       │
       ↓
┌─────────────┐
│ State Layer │  Riverpod Providers
└──────┬──────┘
       │
       ↓
┌─────────────┐
│ Logic Layer │  Services
└──────┬──────┘
       │
       ↓
┌─────────────┐
│  Data Layer │  Models & API
└─────────────┘
```

## Couches de l'Architecture

### 1. UI Layer (Présentation)

**Responsabilité** : Affichage et interaction utilisateur

**Composants** :
- `Pages` : Écrans principaux de l'application
- `Widgets` : Composants UI réutilisables

**Règles** :
- Aucune logique métier dans les widgets
- Utilisation de `ConsumerWidget` pour accéder aux providers
- Séparation claire entre UI et logique

**Exemple** :
```dart
class ListQuotePage extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final quotesAsync = ref.watch(quotesProvider);
    
    return quotesAsync.when(
      data: (quotes) => QuotesList(quotes),
      loading: () => LoadingWidget(),
      error: (e, _) => ErrorWidget(e),
    );
  }
}
```

### 2. State Layer (Gestion d'État)

**Responsabilité** : Gestion de l'état de l'application

**Composants** :
- `Providers` : Fournisseurs de données et d'état

**Types de Providers utilisés** :
- `Provider` : Pour les dépendances immuables
- `StateProvider` : Pour les états simples mutables
- `FutureProvider` : Pour les données asynchrones

**Exemple** :
```dart
final quotesProvider = FutureProvider<List<Quote>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  final search = ref.watch(searchQueryProvider);
  return apiService.getQuotes(search: search);
});
```

### 3. Logic Layer (Services)

**Responsabilité** : Logique métier et opérations

**Composants** :
- `Services` : Encapsulation de la logique métier

**Règles** :
- Pas de dépendance au framework UI
- Testable unitairement
- Interface claire et documentée

**Exemple** :
```dart
class ApiService {
  Future<List<Quote>> getQuotes({String search = ''}) async {
    // Logique d'appel API
  }
}
```

### 4. Data Layer (Modèles)

**Responsabilité** : Définition des structures de données

**Composants** :
- `Models` : Classes représentant les données
- `DTOs/Requests` : Objets de transfert de données

**Règles** :
- Immutabilité (propriétés `final`)
- Sérialisation JSON
- Méthode `copyWith` pour les modifications

**Exemple** :
```dart
class Quote {
  final int id;
  final String quote;
  final String author;
  
  const Quote({required this.id, required this.quote, required this.author});
  
  factory Quote.fromJson(Map<String, dynamic> json) => ...
  Map<String, dynamic> toJson() => ...
  Quote copyWith({...}) => ...
}
```

## Patterns Utilisés

### 1. Repository Pattern (via Services)

Les services agissent comme des repositories, abstraisant l'accès aux données.

```dart
class ApiService {
  Future<List<Quote>> getQuotes({String search = ''}) async { }
  Future<Quote> getQuote(int id) async { }
  Future<Quote> createQuote(CreateQuoteRequest request) async { }
  Future<Quote> updateQuote(UpdateQuoteRequest request) async { }
  Future<void> deleteQuote(int id) async { }
}
```

### 2. Provider Pattern

Utilisation de Riverpod pour l'injection de dépendances et la gestion d'état.

```dart
// Provider de service
final apiServiceProvider = Provider((ref) => ApiService());

// Provider d'état
final searchQueryProvider = StateProvider((ref) => '');

// Provider de données
final quotesProvider = FutureProvider((ref) async {
  // ...
});
```

### 3. Exception Pattern

Gestion centralisée des erreurs avec des exceptions personnalisées.

```dart
class ApiException implements Exception {
  final String message;
  final int? statusCode;
  
  ApiException(this.message, {this.statusCode});
}
```

### 4. Debouncing Pattern

Optimisation des appels API avec debouncing.

```dart
final quotesProvider = FutureProvider((ref) async {
  final search = ref.watch(searchQueryProvider);
  
  // Debounce de 300ms
  await Future.delayed(const Duration(milliseconds: 300));
  
  return apiService.getQuotes(search: search);
});
```

## Avantages de cette Architecture

### Scalabilité
- ✅ Facile d'ajouter de nouvelles features
- ✅ Structure modulaire
- ✅ Code réutilisable

### Maintenabilité
- ✅ Séparation claire des responsabilités
- ✅ Code facile à comprendre
- ✅ Modifications localisées

### Testabilité
- ✅ Services testables unitairement
- ✅ Providers mockables
- ✅ UI testable avec widget tests

### Performance
- ✅ Gestion efficace du cache (Riverpod)
- ✅ Rebuilds minimaux
- ✅ Optimisations automatiques

## Flux de Fonctionnalités

### Création d'une Citation

```
User Action
    ↓
EditQuotePage
    ↓
QuoteActionsProvider.createQuote()
    ↓
ApiService.createQuote()
    ↓
HTTP POST /api/quotes
    ↓
Response → Quote
    ↓
Invalidate quotesProvider
    ↓
UI Update (Navigation + Refresh)
```

### Recherche de Citations

```
User Input (Search)
    ↓
searchQueryProvider.state = query
    ↓
quotesProvider triggered (watch)
    ↓
Debounce 300ms
    ↓
ApiService.getQuotes(search: query)
    ↓
HTTP GET /api/quotes?search=query
    ↓
Response → List<Quote>
    ↓
UI Update (AsyncValue.data)
```

## Gestion des États

### États Possibles avec AsyncValue

1. **Loading** : Chargement en cours
2. **Data** : Données chargées avec succès
3. **Error** : Erreur survenue

```dart
asyncValue.when(
  data: (data) => ShowData(data),
  loading: () => ShowLoading(),
  error: (error, stack) => ShowError(error),
)
```

## Conventions de Code

### Nommage des Fichiers
- snake_case pour les noms de fichiers
- Un fichier = Une classe principale
- Suffixe descriptif (_page, _widget, _provider, _service)

### Organisation du Code
```dart
// 1. Imports
import 'package:flutter/material.dart';

// 2. Classe principale
class MyWidget extends StatelessWidget {
  // 3. Propriétés
  final String title;
  
  // 4. Constructeur
  const MyWidget({super.key, required this.title});
  
  // 5. Méthodes publiques
  @override
  Widget build(BuildContext context) { }
  
  // 6. Méthodes privées
  void _privateMethod() { }
}
```

## Évolution Future

### Possibilités d'Extension

1. **Persistence locale** : Ajouter un service de cache (SQLite, Hive)
2. **Authentification** : Ajouter un AuthService et AuthProvider
3. **Internationalisation** : Ajouter flutter_localizations
4. **Tests** : Compléter avec widget tests et integration tests
5. **CI/CD** : Automatiser les builds et tests
6. **Monitoring** : Ajouter Firebase Analytics/Crashlytics

### Nouvelles Features

Pour ajouter une nouvelle feature :

1. Créer le dossier `lib/features/nouvelle_feature/`
2. Ajouter les models dans `core/models/`
3. Créer les providers dans `features/nouvelle_feature/providers/`
4. Créer les pages dans `features/nouvelle_feature/pages/`
5. Ajouter les routes dans `core/routing/app_router.dart`

## Ressources

- [Flutter Architecture Samples](https://github.com/brianegan/flutter_architecture_samples)
- [Riverpod Documentation](https://riverpod.dev/)
- [Flutter Best Practices](https://flutter.dev/docs/development/best-practices)
- [Clean Architecture Flutter](https://resocoder.com/flutter-clean-architecture-tdd/)

