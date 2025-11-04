# Comparaison avec les Autres Applications

Ce document compare l'implémentation Flutter avec les applications Angular, React et Vue du même monorepo.

## Tableau Comparatif

| Aspect | Angular | React | Vue | Flutter |
|--------|---------|-------|-----|---------|
| **State Management** | Signals | useState + Custom Hooks | Composition API | Riverpod |
| **Routing** | Angular Router | React Router | Vue Router | go_router |
| **HTTP Client** | HttpClient (RxJS) | Axios | Fetch API | http package |
| **Architecture** | Component-based | Component-based | Component-based | Widget-based |
| **Reactive Pattern** | RxJS Observables | Hooks + Effects | Refs + Computed | Providers + Streams |
| **Type Safety** | TypeScript | TypeScript | TypeScript | Dart |
| **Build Tool** | Angular CLI + Webpack | Vite | Vite | Flutter SDK |

## State Management

### Angular (Signals + RxJS)

```typescript
public readonly search = signal('');

public readonly quotes = toSignal(
    toObservable(this.search).pipe(
        debounceTime(300),
        switchMap((search) => this.api.getQuotes$(search))
    )
);
```

### React (useState + Custom Hooks)

```typescript
const [search, setSearch] = useState('');
const debouncedSearch = useDebounce(search, 300);
const { quotes, isLoading } = useQuotes(debouncedSearch);
```

### Vue (Composition API)

```typescript
const search = ref('');
const debouncedSearch = useDebounce(search, 300);
const { quotes, isLoading } = useQuotes(debouncedSearch);
```

### Flutter (Riverpod)

```dart
final searchQueryProvider = StateProvider<String>((ref) => '');

final quotesProvider = FutureProvider<List<Quote>>((ref) async {
  final searchQuery = ref.watch(searchQueryProvider);
  await Future.delayed(const Duration(milliseconds: 300));
  return apiService.getQuotes(search: searchQuery);
});
```

## Gestion des Formulaires

### Angular (Reactive Forms)

```typescript
public readonly form = new FormGroup({
    quote: new FormControl('', [Validators.required]),
    author: new FormControl('', [Validators.required]),
});
```

### React (Controlled Components)

```typescript
const [formData, setFormData] = useState({
    quote: '',
    author: '',
});

const handleChange = (e) => {
    setFormData(prev => ({
        ...prev,
        [e.target.name]: e.target.value
    }));
};
```

### Vue (v-model)

```vue
<script setup>
const formData = ref({
    quote: '',
    author: ''
});
</script>

<template>
    <input v-model="formData.quote" />
</template>
```

### Flutter (TextEditingController + Form)

```dart
final _formKey = GlobalKey<FormState>();
final _quoteController = TextEditingController();

TextFormField(
  controller: _quoteController,
  validator: (value) {
    if (value == null || value.isEmpty) {
      return 'Veuillez entrer une citation';
    }
    return null;
  },
)
```

## Navigation

### Angular

```typescript
// Configuration
routes: [
  { path: 'quote', component: ListQuote },
  { path: 'quote/:id', component: EditQuote }
]

// Usage
this.router.navigate(['/quote', id]);
```

### React

```typescript
// Configuration
<Routes>
  <Route path="/quote" element={<ListQuote />} />
  <Route path="/quote/:id" element={<EditQuote />} />
</Routes>

// Usage
navigate(`/quote/${id}`);
```

### Vue

```typescript
// Configuration
routes: [
  { path: '/quote', component: ListQuote },
  { path: '/quote/:id', component: EditQuote }
]

// Usage
router.push(`/quote/${id}`);
```

### Flutter

```dart
// Configuration
GoRouter(
  routes: [
    GoRoute(path: '/quote', builder: (_, __) => ListQuotePage()),
    GoRoute(path: '/quote/:id', builder: (_, state) => 
      EditQuotePage(id: state.pathParameters['id'])),
  ]
)

// Usage
context.push('/quote/$id');
```

## API Calls

### Angular (RxJS)

```typescript
getQuotes$(search = ''): Observable<QuoteResponse[]> {
    return this.http.get<QuoteResponse[]>(`${apiUrl}/quotes`, {
        params: { search }
    });
}
```

### React (Axios + Promises)

```typescript
async function getQuotes(search = ''): Promise<QuoteResponse[]> {
    const response = await axios.get('/quotes', { 
        params: { search } 
    });
    return response.data;
}
```

### Vue (Fetch API)

```typescript
async function getQuotes(search = ''): Promise<QuoteResponse[]> {
    const response = await fetch(`/quotes?search=${search}`);
    return response.json();
}
```

### Flutter (http package)

```dart
Future<List<Quote>> getQuotes({String search = ''}) async {
  final uri = Uri.parse('$baseUrl/quotes')
      .replace(queryParameters: {'search': search});
  final response = await http.get(uri);
  
  if (response.statusCode == 200) {
    final List<dynamic> jsonList = json.decode(response.body);
    return jsonList.map((json) => Quote.fromJson(json)).toList();
  }
  throw ApiException('Échec du chargement');
}
```

## Composants Réutilisables

### Angular

```typescript
@Component({
  selector: 'app-card',
  template: '<div [class]="classes"><ng-content></ng-content></div>'
})
export class Card {
  @Input() isPrimary = false;
  
  get classes() {
    return {
      'card': true,
      'card-primary': this.isPrimary
    };
  }
}
```

### React

```typescript
function Card({ isPrimary, children }: CardProps) {
  const classes = isPrimary 
    ? 'card card-primary' 
    : 'card';
    
  return <div className={classes}>{children}</div>;
}
```

### Vue

```vue
<template>
  <div :class="cardClasses">
    <slot />
  </div>
</template>

<script setup lang="ts">
const props = defineProps<{ isPrimary?: boolean }>();
const cardClasses = computed(() => 
  props.isPrimary ? 'card card-primary' : 'card'
);
</script>
```

### Flutter

```dart
class CardWidget extends StatelessWidget {
  final Widget child;
  final bool isPrimary;

  const CardWidget({
    super.key,
    required this.child,
    this.isPrimary = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: isPrimary ? primaryColor : Colors.white,
        // ...
      ),
      child: child,
    );
  }
}
```

## Points Communs

Toutes les applications partagent :

1. **Architecture basée sur les features**
2. **Séparation des responsabilités** (UI, Logic, Data)
3. **Type safety** (TypeScript/Dart)
4. **Gestion d'état réactive**
5. **Routing déclaratif**
6. **Composants réutilisables**
7. **Validation de formulaires**
8. **Gestion des erreurs**

## Différences Clés

### Flutter vs Web Frameworks

1. **Compilation** :
   - Web : JIT compilation, Hot Module Replacement
   - Flutter : AOT compilation (production), JIT (développement)

2. **Rendering** :
   - Web : DOM virtuel / Signals
   - Flutter : Propre moteur de rendu (Skia)

3. **Styling** :
   - Web : CSS (classes, inline styles)
   - Flutter : Widgets de style imbriqués

4. **Multi-plateforme** :
   - Web : Navigateurs uniquement
   - Flutter : Web, iOS, Android, Desktop

5. **Performance** :
   - Web : Dépend du navigateur
   - Flutter : Performance native (60fps, 120fps)

## Bonnes Pratiques Communes

1. **Immutabilité** : Données immutables dans tous les frameworks
2. **Composition** : Préférer la composition à l'héritage
3. **Single Responsibility** : Un composant = une responsabilité
4. **DRY** : Éviter la duplication de code
5. **Testing** : Tests unitaires et d'intégration
6. **Documentation** : Code autodocumenté avec commentaires

## Quand Choisir Flutter ?

✅ **Choisir Flutter si** :
- Application mobile native requise
- Performance critique (animations, jeux)
- Même codebase pour mobile et desktop
- Équipe avec expérience mobile

❌ **Éviter Flutter si** :
- Application web uniquement
- SEO critique
- Équipe web pure
- Intégration avec écosystème JavaScript essentielle

## Conclusion

L'application Flutter suit les mêmes principes architecturaux que les applications Angular, React et Vue, tout en adoptant les idiomes et bonnes pratiques spécifiques à Flutter et Dart. La structure de code est comparable, facilitant la compréhension pour les développeurs venant d'autres frameworks.

