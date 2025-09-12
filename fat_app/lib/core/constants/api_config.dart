// Configuration pour se connecter au backend Laravel
class ApiConfig {
  // URL de base de votre API Laravel
  static const bool useSecureProtocol = false;
  static const String _host = 'fatrca.srv696182.hstgr.cloud';
  static const String _path = '/api/v1';
  static String get baseUrl => '${useSecureProtocol ? 'https' : 'http'}://$_host$_path';
  
  // Endpoints d'authentification
  static const String authLoginEndpoint = '/auth/login';
  static const String authLogoutEndpoint = '/auth/logout';
  static const String authUserEndpoint = '/auth/user';
  
  // Endpoints de l'application
  static const String appWelcomeEndpoint = '/app/welcome';
  static const String appConfigEndpoint = '/app/config';
  static const String appUpdateEndpoint = '/app/update';
  
  // Endpoints de contenu
  static const String homeEndpoint = '/home';
  static const String speechesEndpoint = '/speeches';
  static const String newsEndpoint = '/news';
  static const String videosEndpoint = '/videos';
  static const String photosEndpoint = '/photos';
  static const String quotesEndpoint = '/quotes';
  static const String quotesFeaturedEndpoint = '/quotes/featured';
  static const String categoriesEndpoint = '/categories';
  static const String biographiesEndpoint = '/biographies';
  static const String publicationsEndpoint = '/publications';
  static const String presidentialActsEndpoint = '/presidential-acts';
  
  // Endpoints de communication
  static const String contactEndpoint = '/contact';
  static const String socialLinksEndpoint = '/social-links';
  
  // Endpoints utilitaires
  static const String searchEndpoint = '/search';
  static const String statsEndpoint = '/stats';
  static const String testEndpoint = '/test';
  
  // Headers par défaut
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
    'Access-Control-Allow-Origin': '*',
    'Access-Control-Allow-Methods': 'GET, POST, PUT, DELETE, OPTIONS',
    'Access-Control-Allow-Headers': 'Origin, Content-Type, Accept',
  };
  
  // Configuration de test pour développement local
  static const String localBaseUrl = 'https://fatrca.srv696182.hstgr.cloud/api/v1';
  static const String localTestUrl = 'https://fatrca.srv696182.hstgr.cloud/api/v1'; // Pour émulateur Android
  
  // Méthode pour obtenir l'URL selon l'environnement
  static String getCurrentBaseUrl() {
    // Toujours utiliser l'URL de production pour le moment
    return 'https://fatrca.srv696182.hstgr.cloud/api/v1';
  }
  
  // Méthode pour construire une URL complète
  static String buildUrl(String endpoint) {
    return '${getCurrentBaseUrl()}$endpoint';
  }
  
  // Timeout pour les requêtes
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
}
