# Application Flutter - Citations

[![Flutter](https://img.shields.io/badge/Flutter-3.9.2+-02569B?logo=flutter)](https://flutter.dev)
[![Dart](https://img.shields.io/badge/Dart-3.0+-0175C2?logo=dart)](https://dart.dev)
[![Riverpod](https://img.shields.io/badge/Riverpod-2.6.1-purple)](https://riverpod.dev)

Cette application Flutter permet de gérer des citations (quotes) et suit les bonnes pratiques de la communauté Flutter.

## 🚀 Démarrage Rapide

```bash
# Installer les dépendances
npx nx pub-get flutter

# Lancer l'application
npx nx run flutter

# Ou avec Flutter directement
cd apps/flutter && flutter run -d chrome
```

📖 **Pour un guide détaillé**, consultez [QUICKSTART.md](./QUICKSTART.md)

## 📋 Table des Matières

- [Fonctionnalités](#fonctionnalités)
- [Architecture](#architecture)
- [Technologies](#technologies)
- [Structure du Projet](#structure-du-projet)
- [Commandes](#commandes)
- [Documentation](#documentation)
- [Bonnes Pratiques](#bonnes-pratiques)

## ✨ Fonctionnalités

- 📝 **Liste des citations** avec recherche en temps réel (debounced)
- ➕ **Création** de nouvelles citations avec validation
- ✏️ **Modification** de citations existantes
- 🗑️ **Suppression** avec confirmation utilisateur
- 🔄 **Synchronisation** automatique avec l'API
- 📱 **Multi-plateforme** : Web, iOS, Android, Desktop

## 🏗️ Architecture

L'application utilise une **architecture feature-first** moderne avec :

- **Riverpod** pour la gestion d'état
- **go_router** pour la navigation déclarative
- **http** pour les requêtes API
- **Dart immutables models** pour les données

```
lib/
├── core/              # Code fondamental partagé
│   ├── constants/     # Configuration
│   ├── models/        # Modèles de données
│   ├── providers/     # Providers globaux
│   ├── routing/       # Configuration des routes
│   └── services/      # Services métier
├── features/          # Fonctionnalités par domaine
│   └── quotes/
│       ├── pages/     # UI des pages
│       └── providers/ # State management
└── shared/            # Code réutilisable
    └── widgets/       # Composants UI
```

📚 **Documentation complète** : [ARCHITECTURE.md](./ARCHITECTURE.md)

## 🛠️ Technologies

| Technologie | Version | Usage |
|-------------|---------|-------|
| Flutter SDK | ^3.9.2 | Framework UI |
| flutter_riverpod | ^2.6.1 | State Management |
| go_router | ^14.6.2 | Navigation |
| http | ^1.2.2 | HTTP Client |

## 📁 Structure du Projet

```
apps/flutter/
├── lib/
│   ├── core/
│   │   ├── constants/
│   │   │   └── api_constants.dart
│   │   ├── models/
│   │   │   └── quote.dart
│   │   ├── providers/
│   │   │   └── api_provider.dart
│   │   ├── routing/
│   │   │   └── app_router.dart
│   │   └── services/
│   │       └── api_service.dart
│   ├── features/
│   │   └── quotes/
│   │       ├── pages/
│   │       │   ├── list_quote_page.dart
│   │       │   └── edit_quote_page.dart
│   │       └── providers/
│   │           └── quotes_provider.dart
│   ├── shared/
│   │   └── widgets/
│   │       └── card_widget.dart
│   └── main.dart
├── test/
│   └── models/
│       └── quote_test.dart
├── pubspec.yaml
├── analysis_options.yaml
├── README.md
├── QUICKSTART.md
├── ARCHITECTURE.md
├── BEST_PRACTICES.md
└── COMPARISON.md
```

## 💻 Commandes

### Développement

```bash
# Lancer l'application
npx nx run flutter

# Analyser le code
npx nx analyze flutter

# Formater le code
npx nx format flutter

# Lancer les tests
npx nx test flutter
```

### Build

```bash
# Web
flutter build web

# Android
npx nx build-apk flutter

# iOS
npx nx build-ios flutter
```

### Maintenance

```bash
# Nettoyer le projet
flutter clean && flutter pub get

# Vérifier les packages obsolètes
flutter pub outdated

# Mettre à jour les dépendances
flutter pub upgrade
```

## 📚 Documentation

- 🚀 [Guide de Démarrage Rapide](./QUICKSTART.md)
- 🏗️ [Documentation d'Architecture](./ARCHITECTURE.md)
- ✨ [Bonnes Pratiques Flutter](./BEST_PRACTICES.md)
- 🔄 [Comparaison avec Angular/React/Vue](./COMPARISON.md)

## 🎯 Bonnes Pratiques Implémentées

### 1. Séparation des Responsabilités

Chaque couche a une responsabilité unique :
- **Models** : Structure des données
- **Services** : Logique métier et API
- **Providers** : Gestion d'état
- **Pages/Widgets** : Interface utilisateur

### 2. State Management avec Riverpod

```dart
// Provider typé et sûr
final quotesProvider = FutureProvider<List<Quote>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  final search = ref.watch(searchQueryProvider);
  
  await Future.delayed(const Duration(milliseconds: 300)); // Debounce
  return apiService.getQuotes(search: search);
});
```

### 3. Navigation Déclarative

```dart
final appRouter = GoRouter(
  initialLocation: '/quote',
  routes: [
    GoRoute(path: '/quote', builder: (_, __) => ListQuotePage()),
    GoRoute(path: '/quote/:id', builder: (_, state) => 
      EditQuotePage(id: state.pathParameters['id'])),
  ],
);
```

### 4. Modèles Immutables

```dart
class Quote {
  final int id;
  final String quote;
  final String author;
  
  const Quote({required this.id, required this.quote, required this.author});
  
  factory Quote.fromJson(Map<String, dynamic> json) => ...
  Quote copyWith({...}) => ...
}
```

### 5. Gestion des Erreurs

```dart
quotesAsync.when(
  data: (quotes) => QuotesList(quotes),
  loading: () => LoadingIndicator(),
  error: (error, stack) => ErrorMessage(error),
)
```

## 🔧 Configuration

### API Backend

Par défaut : `http://localhost:3000/api`

Pour changer l'URL :

```dart
// lib/core/constants/api_constants.dart
static const String baseUrl = 'http://votre-api.com/api';
```

### Variables d'Environnement

Pour la production, utilisez des variables d'environnement ou un fichier de configuration séparé.

## 🧪 Tests

```bash
# Lancer tous les tests
flutter test

# Tests avec couverture
flutter test --coverage

# Test spécifique
flutter test test/models/quote_test.dart
```

### Exemple de Test

```dart
test('should create a Quote from JSON', () {
  final json = {'id': 1, 'quote': 'Test', 'author': 'Author'};
  final quote = Quote.fromJson(json);
  
  expect(quote.id, 1);
  expect(quote.quote, 'Test');
  expect(quote.author, 'Author');
});
```

## 🌟 Points Clés

### Debouncing de la Recherche

La recherche est automatiquement debouncée à 300ms dans le provider pour optimiser les performances.

### Invalidation du Cache

Riverpod invalide automatiquement le cache lors des opérations CRUD :

```dart
Future<void> deleteQuote(int id) async {
  await apiService.deleteQuote(id);
  ref.invalidate(quotesProvider); // Rafraîchir la liste
}
```

### Widgets Réutilisables

```dart
CardWidget(
  isPrimary: true,
  child: Text('Contenu de la carte'),
)
```

### Validation de Formulaires

```dart
TextFormField(
  controller: _controller,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Ce champ est requis';
    }
    return null;
  },
)
```

## 🤝 Contribution

Ce projet fait partie d'un monorepo Nx avec Angular, React et Vue. 
Pour contribuer :

1. Suivez les conventions de code Flutter
2. Respectez l'architecture établie
3. Ajoutez des tests pour les nouvelles fonctionnalités
4. Documentez les changements importants

## 📖 Ressources

### Documentation Officielle

- [Flutter Documentation](https://docs.flutter.dev/)
- [Dart Language Tour](https://dart.dev/guides/language/language-tour)
- [Riverpod Guide](https://riverpod.dev/docs/introduction/getting_started)
- [go_router Package](https://pub.dev/packages/go_router)

### Outils de Développement

- [Flutter DevTools](https://flutter.dev/docs/development/tools/devtools)
- [Dart Pad](https://dartpad.dev/) - Playground en ligne
- [VS Code Flutter Extension](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter)

### Communauté

- [Flutter Discord](https://discord.gg/flutter)
- [r/FlutterDev](https://www.reddit.com/r/FlutterDev/)
- [Flutter Community](https://flutter.dev/community)

## 📝 License

Ce projet fait partie du monorepo common-front-patterns.

---

**Développé avec ❤️ en Flutter**
