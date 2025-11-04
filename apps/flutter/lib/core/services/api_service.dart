import 'dart:convert';
import 'package:http/http.dart' as http;
import '../constants/api_constants.dart';
import '../models/quote.dart';

/// Service pour gérer les appels API liés aux citations
class ApiService {
  /// Client HTTP pour effectuer les requêtes
  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  /// Récupère la liste des citations
  /// 
  /// [search] Terme de recherche optionnel pour filtrer les citations
  Future<List<Quote>> getQuotes({String search = ''}) async {
    try {
      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.quotesEndpoint}',
      ).replace(
        queryParameters: search.isEmpty ? null : {'search': search},
      );

      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: ApiConstants.defaultTimeout));

      if (response.statusCode == 200) {
        final List<dynamic> jsonList = json.decode(response.body);
        return jsonList.map((json) => Quote.fromJson(json)).toList();
      } else {
        throw ApiException(
          'Échec du chargement des citations',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Erreur de connexion: $e');
    }
  }

  /// Récupère une citation spécifique par son ID
  Future<Quote> getQuote(int id) async {
    try {
      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.quotesEndpoint}/$id',
      );

      final response = await _client
          .get(uri)
          .timeout(const Duration(seconds: ApiConstants.defaultTimeout));

      if (response.statusCode == 200) {
        return Quote.fromJson(json.decode(response.body));
      } else {
        throw ApiException(
          'Échec du chargement de la citation',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Erreur de connexion: $e');
    }
  }

  /// Crée une nouvelle citation
  Future<Quote> createQuote(CreateQuoteRequest request) async {
    try {
      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.quotesEndpoint}',
      );

      final response = await _client
          .post(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: json.encode(request.toJson()),
          )
          .timeout(const Duration(seconds: ApiConstants.defaultTimeout));

      if (response.statusCode == 200 || response.statusCode == 201) {
        return Quote.fromJson(json.decode(response.body));
      } else {
        throw ApiException(
          'Échec de la création de la citation',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Erreur de connexion: $e');
    }
  }

  /// Met à jour une citation existante
  Future<Quote> updateQuote(UpdateQuoteRequest request) async {
    try {
      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.quotesEndpoint}/${request.id}',
      );

      final response = await _client
          .put(
            uri,
            headers: {'Content-Type': 'application/json'},
            body: json.encode(request.toJson()),
          )
          .timeout(const Duration(seconds: ApiConstants.defaultTimeout));

      if (response.statusCode == 200) {
        return Quote.fromJson(json.decode(response.body));
      } else {
        throw ApiException(
          'Échec de la mise à jour de la citation',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Erreur de connexion: $e');
    }
  }

  /// Supprime une citation
  Future<void> deleteQuote(int id) async {
    try {
      final uri = Uri.parse(
        '${ApiConstants.baseUrl}${ApiConstants.quotesEndpoint}/$id',
      );

      final response = await _client
          .delete(uri)
          .timeout(const Duration(seconds: ApiConstants.defaultTimeout));

      if (response.statusCode != 200 && response.statusCode != 204) {
        throw ApiException(
          'Échec de la suppression de la citation',
          statusCode: response.statusCode,
        );
      }
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException('Erreur de connexion: $e');
    }
  }

  /// Ferme le client HTTP
  void dispose() {
    _client.close();
  }
}

/// Exception personnalisée pour les erreurs d'API
class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException(this.message, {this.statusCode});

  @override
  String toString() => statusCode != null
      ? 'ApiException: $message (Status: $statusCode)'
      : 'ApiException: $message';
}

