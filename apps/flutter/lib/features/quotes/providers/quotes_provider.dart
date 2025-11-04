import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../core/models/quote.dart';
import '../../../core/providers/api_provider.dart';
import '../../../core/services/api_service.dart';

// Provider pour la recherche
final searchQueryProvider = StateProvider<String>((ref) => '');

// Provider pour la liste des citations avec recherche
final quotesProvider = FutureProvider<List<Quote>>((ref) async {
  final apiService = ref.watch(apiServiceProvider);
  final searchQuery = ref.watch(searchQueryProvider);
  
  // Ajouter un délai pour le debounce
  await Future.delayed(const Duration(milliseconds: 300));
  
  return apiService.getQuotes(search: searchQuery);
});

// Provider pour une citation spécifique
final quoteProvider = FutureProvider.family<Quote?, int?>((ref, id) async {
  if (id == null) return null;
  
  final apiService = ref.watch(apiServiceProvider);
  return apiService.getQuote(id);
});

// Provider pour les actions (create, update, delete)
final quoteActionsProvider = Provider((ref) {
  final apiService = ref.watch(apiServiceProvider);
  
  return QuoteActions(apiService, ref);
});

class QuoteActions {
  final ApiService _apiService;
  final Ref _ref;
  
  QuoteActions(this._apiService, this._ref);
  
  Future<Quote> createQuote(String quote, String author) async {
    final result = await _apiService.createQuote(
      CreateQuoteRequest(quote: quote, author: author),
    );
    
    // Invalider le cache pour rafraîchir la liste
    _ref.invalidate(quotesProvider);
    
    return result;
  }
  
  Future<Quote> updateQuote(int id, String quote, String author) async {
    final result = await _apiService.updateQuote(
      UpdateQuoteRequest(id: id, quote: quote, author: author),
    );
    
    // Invalider le cache pour rafraîchir la liste
    _ref.invalidate(quotesProvider);
    _ref.invalidate(quoteProvider(id));
    
    return result;
  }
  
  Future<void> deleteQuote(int id) async {
    await _apiService.deleteQuote(id);
    
    // Invalider le cache pour rafraîchir la liste
    _ref.invalidate(quotesProvider);
  }
}

