// Configuration pour se connecter au backend Laravel
class ApiConfig {
  // URL de base de votre API Laravel
  // Remplacez par votre domaine réel
  static const String baseUrl = 'https://votre-domaine.com/api/v1';
  
  // Endpoints correspondant au fichier api.php Laravel fourni
  static const String testEndpoint = '/test';
  static const String authLoginEndpoint = '/auth/login';
  static const String welcomeEndpoint = '/app/welcome';
  static const String categoriesEndpoint = '/categories';
  static const String speechesEndpoint = '/speeches';
  static const String newsEndpoint = '/news';
  static const String quotesEndpoint = '/quotes';
  static const String socialLinksEndpoint = '/social-links';
  static const String contactEndpoint = '/contact';
  
  // Headers par défaut
  static const Map<String, String> defaultHeaders = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  
  // Configuration de test pour développement local
  static const String localBaseUrl = 'http://localhost:8000/api/v1';
  static const String localTestUrl = 'http://10.0.2.2:8000/api/v1'; // Pour émulateur Android
  
  // Méthode pour obtenir l'URL selon l'environnement
  static String getCurrentBaseUrl() {
    // En production, retourner baseUrl
    // En développement, retourner localBaseUrl ou localTestUrl
    return baseUrl;
  }
}
