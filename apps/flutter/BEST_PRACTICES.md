# Bonnes Pratiques Flutter Implémentées

Ce document détaille les bonnes pratiques de la communauté Flutter implémentées dans cette application.

## 1. Architecture

### Feature-First Architecture

L'application utilise une architecture **feature-first** qui organise le code par fonctionnalité plutôt que par type de fichier :

```
lib/
├── core/           # Code partagé entre les features
├── features/       # Fonctionnalités de l'application
└── shared/         # Widgets et utilitaires réutilisables
```

**Avantages** :
- Meilleure scalabilité
- Code plus maintenable
- Facilite le travail en équipe
- Permet l'extraction facile de packages

### Séparation des Responsabilités

Chaque couche a une responsabilité claire :

- **Models** (`core/models/`) : Définition des structures de données
- **Services** (`core/services/`) : Logique métier et communication externe
- **Providers** (`core/providers/`, `features/*/providers/`) : Gestion d'état
- **Pages** (`features/*/pages/`) : Interface utilisateur

## 2. State Management avec Riverpod

### Pourquoi Riverpod ?

- ✅ Sûreté au moment de la compilation
- ✅ Pas de `BuildContext` nécessaire
- ✅ Testable facilement
- ✅ Gestion automatique du cycle de vie
- ✅ Support du code generation

### Patterns Utilisés

#### Provider pour les Services

```dart
final apiServiceProvider = Provider<ApiService>((ref) {
  return ApiService();
});
```

#### StateProvider pour les États Simples

```dart
final searchQueryProvider = StateProvider<String>((ref) => '');
```

#### FutureProvider pour les Données Asynchrones

```dart
final quotesProvider = FutureProvider<List<Quote>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  final searchQuery = ref.watch(searchQueryProvider);
  
  await Future.delayed(const Duration(milliseconds: 300)); // Debounce
  
  return apiService.getQuotes(search: searchQuery);
});
```

#### Provider.family pour les Providers Paramétrés

```dart
final quoteProvider = FutureProvider.family<Quote?, int?>((ref, id) async {
  if (id == null) return null;
  
  final apiService = ref.watch(apiServiceProvider);
  return apiService.getQuote(id);
});
```

### Invalidation du Cache

```dart
// Invalider pour forcer le rechargement
ref.invalidate(quotesProvider);
ref.invalidate(quoteProvider(id));
```

## 3. Navigation avec go_router

### Configuration Déclarative

La navigation est configurée de manière déclarative dans un seul fichier :

```dart
final appRouter = GoRouter(
  initialLocation: '/quote',
  routes: [
    GoRoute(
      path: '/quote',
      builder: (context, state) => const ListQuotePage(),
    ),
    GoRoute(
      path: '/quote/:id',
      builder: (context, state) {
        final id = int.tryParse(state.pathParameters['id'] ?? '');
        return EditQuotePage(quoteId: id);
      },
    ),
  ],
);
```

### Navigation dans le Code

```dart
// Navigation vers une route
context.push('/quote/new');

// Navigation avec remplacement
context.go('/quote');

// Retour arrière
context.pop();
```

## 4. Modèles de Données

### Immutabilité

Les modèles sont **immutables** avec des propriétés `final` :

```dart
class Quote {
  final int id;
  final String quote;
  final String author;

  const Quote({
    required this.id,
    required this.quote,
    required this.author,
  });
}
```

### Sérialisation JSON

Implémentation manuelle pour plus de contrôle :

```dart
factory Quote.fromJson(Map<String, dynamic> json) {
  return Quote(
    id: json['id'] as int,
    quote: json['quote'] as String,
    author: json['author'] as String,
  );
}

Map<String, dynamic> toJson() {
  return {
    'id': id,
    'quote': quote,
    'author': author,
  };
}
```

### CopyWith Pattern

Permet de créer des copies modifiées d'objets immutables :

```dart
Quote copyWith({
  int? id,
  String? quote,
  String? author,
}) {
  return Quote(
    id: id ?? this.id,
    quote: quote ?? this.quote,
    author: author ?? this.author,
  );
}
```

## 5. Gestion des États Asynchrones

### Pattern AsyncValue

Utilisation de `AsyncValue` pour gérer les états de chargement, succès et erreur :

```dart
quotesAsync.when(
  data: (quotes) => QuotesList(quotes: quotes),
  loading: () => const LoadingWidget(),
  error: (error, stack) => ErrorWidget(error: error),
)
```

## 6. Widgets

### Composition plutôt qu'Héritage

Création de widgets composables et réutilisables :

```dart
class CardWidget extends StatelessWidget {
  final Widget child;
  final bool isPrimary;
  final VoidCallback? onTap;

  const CardWidget({
    super.key,
    required this.child,
    this.isPrimary = false,
    this.onTap,
  });
  
  // ...
}
```

### const Constructors

Utilisation de constructeurs `const` pour optimiser les performances :

```dart
const CardWidget(
  child: Text('Hello'),
)
```

### Key pour les Widgets

Utilisation de `super.key` pour propager les clés :

```dart
const MyWidget({super.key});
```

## 7. Gestion des Formulaires

### GlobalKey pour la Validation

```dart
final _formKey = GlobalKey<FormState>();

// Validation
if (_formKey.currentState!.validate()) {
  // Formulaire valide
}
```

### TextEditingController

Gestion appropriée des contrôleurs avec dispose :

```dart
class _MyWidgetState extends State<MyWidget> {
  final _controller = TextEditingController();
  
  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
```

## 8. Performance

### Debouncing de la Recherche

Évite les appels API excessifs :

```dart
await Future.delayed(const Duration(milliseconds: 300));
```

### ListView.separated

Utilisation de `ListView.separated` pour des listes performantes :

```dart
ListView.separated(
  itemCount: quotes.length,
  separatorBuilder: (context, index) => const SizedBox(height: 8),
  itemBuilder: (context, index) => QuoteItem(quote: quotes[index]),
)
```

## 9. Gestion des Erreurs

### Try-Catch pour les Opérations Asynchrones

```dart
try {
  await actions.createQuote(quote, author);
  if (mounted) {
    context.go('/quote');
  }
} catch (e) {
  if (mounted) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Erreur: $e')),
    );
  }
}
```

### Vérification de mounted

Toujours vérifier `mounted` avant d'utiliser le contexte après une opération asynchrone :

```dart
if (mounted) {
  setState(() => _isLoading = false);
}
```

## 10. Tests

### Tests Unitaires

Tests des modèles et de la logique métier :

```dart
test('should create a Quote from JSON', () {
  final json = {'id': 1, 'quote': 'Test', 'author': 'Author'};
  final quote = Quote.fromJson(json);
  
  expect(quote.id, 1);
  expect(quote.quote, 'Test');
});
```

## 11. Conventions de Code

### Nommage

- **Classes** : PascalCase (`QuoteService`, `ListQuotePage`)
- **Variables** : camelCase (`searchQuery`, `isLoading`)
- **Constantes** : camelCase avec `const` ou `final`
- **Fichiers** : snake_case (`list_quote_page.dart`)

### Organisation des Imports

```dart
// 1. Imports Dart
import 'dart:async';

// 2. Imports Flutter
import 'package:flutter/material.dart';

// 3. Imports de packages externes
import 'package:flutter_riverpod/flutter_riverpod.dart';

// 4. Imports relatifs
import '../models/quote.dart';
```

## 12. Documentation

### Commentaires de Documentation

```dart
/// Service pour gérer les appels API liés aux citations
class ApiService {
  /// Récupère toutes les citations avec une recherche optionnelle
  Future<List<Quote>> getQuotes({String search = ''}) async {
    // ...
  }
}
```

## Ressources

- [Flutter Documentation](https://docs.flutter.dev/)
- [Riverpod Documentation](https://riverpod.dev/)
- [go_router Documentation](https://pub.dev/packages/go_router)
- [Effective Dart](https://dart.dev/guides/language/effective-dart)
- [Flutter Best Practices](https://flutter.dev/docs/development/best-practices)

