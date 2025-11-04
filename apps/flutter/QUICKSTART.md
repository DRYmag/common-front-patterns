# Guide de Démarrage Rapide

Ce guide vous permettra de démarrer rapidement avec l'application Flutter Citations.

## Prérequis

Avant de commencer, assurez-vous d'avoir :

- ✅ [Flutter SDK](https://flutter.dev/docs/get-started/install) installé (version ≥ 3.9.2)
- ✅ Un éditeur (VS Code, Android Studio, IntelliJ)
- ✅ L'API backend en cours d'exécution sur `http://localhost:3000`

## Vérification de l'Installation

```bash
flutter doctor
```

Cette commande vérifie que tout est correctement installé.

## Installation des Dépendances

Dans le workspace Nx, exécutez :

```bash
# Depuis la racine du monorepo
npx nx pub-get flutter
```

Ou directement dans le dossier Flutter :

```bash
cd apps/flutter
flutter pub get
```

## Lancer l'Application

### Option 1 : Via Nx (Recommandé)

```bash
# Depuis la racine du monorepo
npx nx run flutter
```

### Option 2 : Directement avec Flutter

```bash
cd apps/flutter

# Pour le web
flutter run -d chrome

# Pour mobile (émulateur/appareil connecté)
flutter run

# Pour desktop
flutter run -d windows  # ou macos, linux
```

## Commandes Utiles

### Développement

```bash
# Hot reload (appuyez sur 'r' dans le terminal)
r

# Hot restart (appuyez sur 'R' dans le terminal)
R

# Ouvrir DevTools
# (appuyez sur 'v' dans le terminal)
v
```

### Analyse et Formatage

```bash
# Analyser le code
npx nx analyze flutter
# ou
flutter analyze

# Formater le code
npx nx format flutter
# ou
flutter format lib/

# Vérifier les packages obsolètes
flutter pub outdated
```

### Tests

```bash
# Lancer tous les tests
npx nx test flutter
# ou
flutter test

# Lancer un test spécifique
flutter test test/models/quote_test.dart

# Tests avec couverture
flutter test --coverage
```

### Build

```bash
# Build pour le web
npx nx build flutter --target=web
# ou
flutter build web

# Build APK Android
npx nx build-apk flutter
# ou
flutter build apk

# Build iOS
npx nx build-ios flutter
# ou
flutter build ios

# Build pour desktop
flutter build windows  # ou macos, linux
```

## Structure du Projet

```
apps/flutter/
├── lib/
│   ├── core/              # Code fondamental
│   ├── features/          # Fonctionnalités
│   ├── shared/            # Code partagé
│   └── main.dart          # Point d'entrée
├── test/                  # Tests
├── pubspec.yaml           # Dépendances
└── README.md              # Documentation
```

## Configuration de l'API

Par défaut, l'application pointe vers `http://localhost:3000/api`.

Pour changer l'URL, modifiez :

```dart
// lib/core/constants/api_constants.dart
static const String baseUrl = 'http://votre-api-url.com/api';
```

## Premiers Pas

### 1. Démarrer l'API Backend

Assurez-vous que l'API est en cours d'exécution :

```bash
# Depuis la racine du monorepo
npx nx serve api
```

L'API devrait être accessible sur `http://localhost:3000/api`.

### 2. Lancer l'Application Flutter

```bash
npx nx run flutter
```

### 3. Explorer les Fonctionnalités

- **Liste des citations** : Écran principal avec recherche
- **Créer une citation** : Cliquez sur "Ajouter"
- **Modifier une citation** : Cliquez sur une citation
- **Supprimer une citation** : Bouton "Supprimer" dans l'édition

## Dépannage

### Problème : "pub get failed"

**Solution** :
```bash
flutter clean
flutter pub get
```

### Problème : "No connected devices"

**Solution pour le web** :
```bash
flutter run -d chrome
```

**Solution pour mobile** :
- Lancez un émulateur Android/iOS
- Ou connectez un appareil physique avec le mode développeur activé

### Problème : "API not reachable"

**Solution** :
- Vérifiez que l'API est lancée sur le port 3000
- Vérifiez l'URL dans `api_constants.dart`
- Pour le web, vérifiez les CORS

### Problème : Erreurs de lint

**Solution** :
```bash
flutter analyze
# Suivez les suggestions pour corriger
```

## Développement

### Ajouter une Dépendance

1. Ajoutez-la dans `pubspec.yaml` :
```yaml
dependencies:
  nouveau_package: ^1.0.0
```

2. Installez :
```bash
flutter pub get
```

### Créer un Nouveau Widget

```dart
// lib/shared/widgets/mon_widget.dart
import 'package:flutter/material.dart';

class MonWidget extends StatelessWidget {
  const MonWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      child: Text('Mon Widget'),
    );
  }
}
```

### Créer un Nouveau Provider

```dart
// lib/features/ma_feature/providers/mon_provider.dart
import 'package:flutter_riverpod/flutter_riverpod.dart';

final monProvider = Provider<String>((ref) {
  return 'Ma valeur';
});
```

### Ajouter une Route

```dart
// lib/core/routing/app_router.dart
GoRoute(
  path: '/nouvelle-route',
  builder: (context, state) => MaNouvellePage(),
),
```

## Tests

### Écrire un Test Unitaire

```dart
// test/models/mon_model_test.dart
import 'package:flutter_test/flutter_test.dart';
import 'package:quotes/core/models/mon_model.dart';

void main() {
  test('should create instance', () {
    final instance = MonModel(id: 1);
    expect(instance.id, 1);
  });
}
```

### Écrire un Widget Test

```dart
// test/widgets/mon_widget_test.dart
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quotes/shared/widgets/mon_widget.dart';

void main() {
  testWidgets('should render correctly', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: MonWidget()),
    );
    
    expect(find.text('Mon Widget'), findsOneWidget);
  });
}
```

## Ressources Utiles

### Documentation

- 📚 [Flutter Documentation](https://docs.flutter.dev/)
- 📚 [Dart Documentation](https://dart.dev/guides)
- 📚 [Riverpod Documentation](https://riverpod.dev/)

### Outils

- 🛠️ [Flutter DevTools](https://flutter.dev/docs/development/tools/devtools/overview)
- 🛠️ [Dart Pad](https://dartpad.dev/) - Playground en ligne
- 🛠️ [VS Code Extension](https://marketplace.visualstudio.com/items?itemName=Dart-Code.flutter)

### Communauté

- 💬 [Flutter Discord](https://discord.gg/flutter)
- 💬 [r/FlutterDev](https://www.reddit.com/r/FlutterDev/)
- 💬 [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)

## Prochaines Étapes

1. ✅ Lisez [ARCHITECTURE.md](./ARCHITECTURE.md) pour comprendre l'architecture
2. ✅ Consultez [BEST_PRACTICES.md](./BEST_PRACTICES.md) pour les bonnes pratiques
3. ✅ Explorez [COMPARISON.md](./COMPARISON.md) pour comparer avec les autres frameworks
4. ✅ Modifiez le code et expérimentez !

## Support

En cas de problème :

1. Consultez la [FAQ Flutter](https://flutter.dev/docs/resources/faq)
2. Cherchez sur [Stack Overflow](https://stackoverflow.com/questions/tagged/flutter)
3. Demandez sur le [Discord Flutter](https://discord.gg/flutter)

## Commandes de Référence Rapide

```bash
# Installation
flutter pub get

# Développement
flutter run

# Analyse
flutter analyze

# Format
flutter format lib/

# Tests
flutter test

# Build Web
flutter build web

# Build Mobile
flutter build apk      # Android
flutter build ios      # iOS

# Nettoyage
flutter clean
```

Bon développement ! 🚀

