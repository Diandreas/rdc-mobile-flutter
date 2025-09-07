import 'package:dio/dio.dart';
import '../constants/api_config.dart';

class ApiTest {
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiConfig.getCurrentBaseUrl(),
    connectTimeout: ApiConfig.connectionTimeout,
    receiveTimeout: ApiConfig.receiveTimeout,
    headers: ApiConfig.defaultHeaders,
  ));

  /// Test de connexion à l'API
  static Future<bool> testConnection() async {
    try {
      final response = await _dio.get(ApiConfig.testEndpoint);
      print('✅ Connexion API réussie: ${response.statusCode}');
      return response.statusCode == 200;
    } catch (e) {
      print('❌ Erreur de connexion API: $e');
      return false;
    }
  }

  /// Test de récupération des données d'accueil
  static Future<void> testHomeData() async {
    try {
      final response = await _dio.get(ApiConfig.homeEndpoint);
      print('✅ Données d\'accueil récupérées: ${response.statusCode}');
      print('📊 Contenu: ${response.data}');
    } catch (e) {
      print('❌ Erreur données d\'accueil: $e');
    }
  }

  /// Test de récupération des discours
  static Future<void> testSpeeches() async {
    try {
      final response = await _dio.get(ApiConfig.speechesEndpoint);
      print('✅ Discours récupérés: ${response.statusCode}');
      print('📊 Nombre de discours: ${response.data['data']?.length ?? 0}');
    } catch (e) {
      print('❌ Erreur discours: $e');
    }
  }

  /// Test de récupération des actualités
  static Future<void> testNews() async {
    try {
      final response = await _dio.get(ApiConfig.newsEndpoint);
      print('✅ Actualités récupérées: ${response.statusCode}');
      print('📊 Nombre d\'actualités: ${response.data['data']?.length ?? 0}');
    } catch (e) {
      print('❌ Erreur actualités: $e');
    }
  }

  /// Test de récupération des vidéos
  static Future<void> testVideos() async {
    try {
      final response = await _dio.get(ApiConfig.videosEndpoint);
      print('✅ Vidéos récupérées: ${response.statusCode}');
      print('📊 Nombre de vidéos: ${response.data['data']?.length ?? 0}');
    } catch (e) {
      print('❌ Erreur vidéos: $e');
    }
  }

  /// Test de récupération des photos
  static Future<void> testPhotos() async {
    try {
      final response = await _dio.get(ApiConfig.photosEndpoint);
      print('✅ Photos récupérées: ${response.statusCode}');
      print('📊 Nombre de photos: ${response.data['data']?.length ?? 0}');
    } catch (e) {
      print('❌ Erreur photos: $e');
    }
  }

  /// Test de récupération des citations
  static Future<void> testQuotes() async {
    try {
      final response = await _dio.get(ApiConfig.quotesEndpoint);
      print('✅ Citations récupérées: ${response.statusCode}');
      print('📊 Nombre de citations: ${response.data['data']?.length ?? 0}');
    } catch (e) {
      print('❌ Erreur citations: $e');
    }
  }

  /// Test de récupération des biographies
  static Future<void> testBiographies() async {
    try {
      final response = await _dio.get(ApiConfig.biographiesEndpoint);
      print('✅ Biographies récupérées: ${response.statusCode}');
      print('📊 Nombre de biographies: ${response.data['data']?.length ?? 0}');
    } catch (e) {
      print('❌ Erreur biographies: $e');
    }
  }

  /// Test de récupération des statistiques
  static Future<void> testStats() async {
    try {
      final response = await _dio.get(ApiConfig.statsEndpoint);
      print('✅ Statistiques récupérées: ${response.statusCode}');
      print('📊 Contenu: ${response.data}');
    } catch (e) {
      print('❌ Erreur statistiques: $e');
    }
  }

  /// Test complet de toutes les APIs
  static Future<void> runAllTests() async {
    print('🚀 Début des tests API...\n');
    
    // Test de connexion
    final isConnected = await testConnection();
    if (!isConnected) {
      print('❌ Impossible de se connecter à l\'API. Arrêt des tests.');
      return;
    }
    
    print('\n📋 Tests des endpoints:\n');
    
    // Tests des différents endpoints
    await testHomeData();
    await testSpeeches();
    await testNews();
    await testVideos();
    await testPhotos();
    await testQuotes();
    await testBiographies();
    await testStats();
    
    print('\n✅ Tests terminés !');
  }
}

