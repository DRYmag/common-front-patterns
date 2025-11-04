/// Constantes liées à l'API
class ApiConstants {
  // Empêche l'instanciation de cette classe
  ApiConstants._();

  /// URL de base de l'API
  /// 
  /// En production, cette valeur devrait être configurée via
  /// des variables d'environnement ou un fichier de configuration
  static const String baseUrl = 'http://localhost:3000/api';

  /// Endpoints de l'API
  static const String quotesEndpoint = '/quotes';

  /// Timeout par défaut pour les requêtes HTTP (en secondes)
  static const int defaultTimeout = 30;
}

