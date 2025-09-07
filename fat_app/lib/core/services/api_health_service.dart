import 'package:dio/dio.dart';
import '../constants/api_config.dart';
import '../errors/exceptions.dart';

class ApiHealthService {
  static final Dio _dio = Dio(BaseOptions(
    baseUrl: ApiConfig.getCurrentBaseUrl(),
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 10),
    headers: ApiConfig.defaultHeaders,
  ));

  /// Vérifie si l'API est accessible
  static Future<bool> isApiAccessible() async {
    try {
      final response = await _dio.get(ApiConfig.testEndpoint);
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  /// Vérifie la santé de tous les endpoints
  static Future<Map<String, bool>> checkAllEndpoints() async {
    final Map<String, bool> results = {};
    
    final endpoints = {
      'Test': ApiConfig.testEndpoint,
      'Accueil': ApiConfig.homeEndpoint,
      'Discours': ApiConfig.speechesEndpoint,
      'Actualités': ApiConfig.newsEndpoint,
      'Vidéos': ApiConfig.videosEndpoint,
      'Photos': ApiConfig.photosEndpoint,
      'Citations': ApiConfig.quotesEndpoint,
      'Biographies': ApiConfig.biographiesEndpoint,
      'Statistiques': ApiConfig.statsEndpoint,
    };

    for (final entry in endpoints.entries) {
      try {
        final response = await _dio.get(entry.value);
        results[entry.key] = response.statusCode == 200;
      } catch (e) {
        results[entry.key] = false;
      }
    }

    return results;
  }

  /// Obtient des informations détaillées sur l'API
  static Future<Map<String, dynamic>> getApiInfo() async {
    try {
      final response = await _dio.get(ApiConfig.appConfigEndpoint);
      return response.data;
    } catch (e) {
      throw ServerException('Impossible de récupérer les informations de l\'API: $e');
    }
  }

  /// Test de performance de l'API
  static Future<Map<String, dynamic>> testApiPerformance() async {
    final Map<String, dynamic> results = {};
    
    final endpoints = [
      ApiConfig.homeEndpoint,
      ApiConfig.speechesEndpoint,
      ApiConfig.newsEndpoint,
    ];

    for (final endpoint in endpoints) {
      final stopwatch = Stopwatch()..start();
      try {
        await _dio.get(endpoint);
        stopwatch.stop();
        results[endpoint] = {
          'success': true,
          'responseTime': stopwatch.elapsedMilliseconds,
        };
      } catch (e) {
        stopwatch.stop();
        results[endpoint] = {
          'success': false,
          'responseTime': stopwatch.elapsedMilliseconds,
          'error': e.toString(),
        };
      }
    }

    return results;
  }
}

