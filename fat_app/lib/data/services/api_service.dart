
import 'package:dio/dio.dart';
import '../models/speech_model.dart';
import '../models/news_model.dart';
import '../models/video_model.dart';
import '../models/photo_model.dart';
import '../models/quote_model.dart';
import '../models/biography_model.dart';
import '../models/contact_model.dart';
import '../models/publication_model.dart';
import '../models/social_link_model.dart';
import '../models/api_response_model.dart';
import '../models/home_data_model.dart';
import '../../core/constants/api_config.dart';
import '../../core/errors/exceptions.dart';
import '../models/presidential_act_model.dart';

class ApiService {
  final Dio _dio;

  ApiService(this._dio) {
    _dio.options.baseUrl = ApiConfig.getCurrentBaseUrl();
    _dio.options.connectTimeout = const Duration(seconds: 30);
    _dio.options.receiveTimeout = const Duration(seconds: 30);
    _dio.options.headers.addAll({
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    });
    _dio.options.validateStatus = (status) => status! < 500;
    
    // Configuration spécifique pour le web
    _dio.options.extra = {
      'withCredentials': true,
    };
    
    // Ajouter un intercepteur pour gérer les erreurs
    _dio.interceptors.add(
      InterceptorsWrapper(
        onRequest: (options, handler) async {
          // Ne pas définir sendTimeout pour les requêtes GET sur le web
          if (options.method == 'GET') {
            options.sendTimeout = null;
          }
          return handler.next(options);
        },
        onError: (DioException e, handler) {
          if (e.type == DioExceptionType.connectionError) {
            return handler.reject(
              DioException(
                requestOptions: e.requestOptions,
                error: 'Erreur de connexion. Vérifiez votre connexion internet.',
                type: e.type,
              ),
            );
          }
          return handler.next(e);
        },
      ),
    );
  }

  // Test de l'API
  Future<bool> testApi() async {
    try {
      final response = await _dio.get(ApiConfig.testEndpoint);
      return response.statusCode == 200;
    } catch (e) {
      throw ServerException('Erreur de connexion à l\'API: $e');
    }
  }

  // Configuration de l'app
  Future<AppConfigModel> getAppConfig() async {
    try {
      final response = await _dio.get(ApiConfig.appConfigEndpoint);
      return AppConfigModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération de la configuration: $e');
    }
  }

  // Actes présidentiels
  Future<List<PresidentialActModel>> getPresidentialActs({
    int page = 1,
    String? searchQuery,
    String? category,
  }) async {
    try {
      final response = await _dio.get(ApiConfig.socialLinksEndpoint, 
        queryParameters: {
          'page': page,
          if (searchQuery != null) 'search': searchQuery,
          if (category != null) 'category': category,
        },
      );

      if (response.data['data'] != null) {
        return (response.data['data'] as List)
            .map((item) => PresidentialActModel.fromJson(item))
            .toList();
      }
      return [];
    } catch (e) {
      throw ServerException('Failed to load presidential acts: $e');
    }
  }

  // Page d'accueil
  Future<HomeDataModel> getHomeData() async {
    try {
      final response = await _dio.get(ApiConfig.homeEndpoint);
      return HomeDataModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des données d\'accueil: $e');
    }
  }

  // Discours
  Future<PaginatedResponse<SpeechModel>> getSpeeches({
    int? categoryId,
    String? year,
    String? location,
    String? search,
    bool? featured,
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final queryParameters = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };
      
      if (categoryId != null) queryParameters['category_id'] = categoryId;
      if (year != null) queryParameters['year'] = year;
      if (location != null) queryParameters['location'] = location;
      if (search != null) queryParameters['search'] = search;
      if (featured != null) queryParameters['featured'] = featured;

      final response = await _dio.get(
        ApiConfig.speechesEndpoint,
        queryParameters: queryParameters,
      );

      return PaginatedResponse.fromJson(
        response.data,
        (json) => SpeechModel.fromJson(json),
      );
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des discours: $e');
    }
  }

  Future<SpeechModel> getSpeech(int id) async {
    try {
      final response = await _dio.get('${ApiConfig.speechesEndpoint}/$id');
      return SpeechModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération du discours: $e');
    }
  }

  // Actualités
  Future<PaginatedResponse<NewsModel>> getNews({
    int? categoryId,
    bool? featured,
    String? search,
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final queryParameters = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };
      
      if (categoryId != null) queryParameters['category_id'] = categoryId;
      if (featured != null) queryParameters['featured'] = featured;
      if (search != null) queryParameters['search'] = search;

      final response = await _dio.get(
        ApiConfig.newsEndpoint,
        queryParameters: queryParameters,
      );

      return PaginatedResponse.fromJson(
        response.data,
        (json) => NewsModel.fromJson(json),
      );
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des actualités: $e');
    }
  }

  Future<NewsModel> getNewsDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConfig.newsEndpoint}/$id');
      return NewsModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération de l\'actualité: $e');
    }
  }

  // Vidéos
  Future<PaginatedResponse<VideoModel>> getVideos({
    int? categoryId,
    bool? featured,
    String? search,
    int page = 1,
    int perPage = 12,
  }) async {
    try {
      final queryParameters = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };
      
      if (categoryId != null) queryParameters['category_id'] = categoryId;
      if (featured != null) queryParameters['featured'] = featured;
      if (search != null) queryParameters['search'] = search;

      final endpoint = ApiConfig.videosEndpoint;
      final response = await _dio.get(
        endpoint,
        queryParameters: queryParameters,
      );

      // Diagnostics
      try {
        final base = ApiConfig.getCurrentBaseUrl();
        final fullUrl = '$base$endpoint';
        final dataList = (response.data is Map && response.data['data'] is List)
            ? (response.data['data'] as List)
            : [];
        print('[VideosAPI] GET $fullUrl?${queryParameters} -> status: ${response.statusCode}, items: ${dataList.length}');
      } catch (_) {}

      return PaginatedResponse.fromJson(
        response.data,
        (json) => VideoModel.fromJson(json),
      );
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des vidéos: $e');
    }
  }

  Future<VideoModel> getVideoDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConfig.videosEndpoint}/$id');
      return VideoModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération de la vidéo: $e');
    }
  }

  // Photos
  Future<PaginatedResponse<PhotoModel>> getPhotos({
    int? categoryId,
    bool? featured,
    String? search,
    int page = 1,
    int perPage = 20,
  }) async {
    try {
      final queryParameters = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };
      
      if (categoryId != null) queryParameters['category_id'] = categoryId;
      if (featured != null) queryParameters['featured'] = featured;
      if (search != null) queryParameters['search'] = search;

      final response = await _dio.get(
        ApiConfig.photosEndpoint,
        queryParameters: queryParameters,
      );
      // Diagnostics détaillés pour Photos
      try {
        final base = ApiConfig.getCurrentBaseUrl();
        final endpoint = ApiConfig.photosEndpoint;
        final fullUrl = '$base$endpoint';
        final status = response.statusCode;
        final bodyType = response.data.runtimeType;
        final dataNode = (response.data is Map) ? (response.data['data']) : null;
        final items = (dataNode is List) ? dataNode : <dynamic>[];
        print('[PhotosAPI] GET $fullUrl?${queryParameters} -> status: $status, bodyType: $bodyType, items: ${items.length}');
        if (items.isNotEmpty) {
          final first = items.first as Map<String, dynamic>;
          print('[PhotosAPI] sample keys: ${first.keys.toList()}');
          print('[PhotosAPI] image_url: ${first['image_url']}');
          print('[PhotosAPI] thumbnail_url: ${first['thumbnail_url']}');
          print('[PhotosAPI] title: ${first['title']}, description: ${first['description']}');
          print('[PhotosAPI] published_at: ${first['published_at']}, created_at: ${first['created_at']}');
        } else {
          print('[PhotosAPI] Aucun élément dans data');
        }
        if (response.data is Map && response.data['meta'] != null) {
          print('[PhotosAPI] meta: ${response.data['meta']}');
        } else {
          print('[PhotosAPI] meta: absent');
        }
      } catch (e) {
        print('[PhotosAPI][diag-error] $e');
      }

      return PaginatedResponse.fromJson(
        response.data,
        (json) => PhotoModel.fromJson(json),
      );
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des photos: $e');
    }
  }

  Future<PhotoModel> getPhotoDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConfig.photosEndpoint}/$id');
      return PhotoModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération de la photo: $e');
    }
  }

  // Citations
  Future<PaginatedResponse<QuoteModel>> getQuotes({
    bool? featured,
    String? author,
    String? search,
    int page = 1,
    int perPage = 10,
  }) async {
    try {
      final queryParameters = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };
      
      if (featured != null) queryParameters['featured'] = featured;
      if (author != null) queryParameters['author'] = author;
      if (search != null) queryParameters['search'] = search;

      final response = await _dio.get(
        ApiConfig.quotesEndpoint,
        queryParameters: queryParameters,
      );

      return PaginatedResponse.fromJson(
        response.data,
        (json) => QuoteModel.fromJson(json),
      );
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des citations: $e');
    }
  }

  Future<QuoteModel> getFeaturedQuote() async {
    try {
      final response = await _dio.get(ApiConfig.quotesFeaturedEndpoint);
      return QuoteModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération de la citation du jour: $e');
    }
  }

  // Catégories
  Future<List<CategoryModel>> getCategories() async {
    try {
      final response = await _dio.get(ApiConfig.categoriesEndpoint);
      final List<dynamic> data = response.data['data'];
      return data.map((json) => CategoryModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des catégories: $e');
    }
  }

  // Biographies
  Future<List<BiographyModel>> getBiographies() async {
    try {
      final response = await _dio.get(ApiConfig.biographiesEndpoint);
      final List<dynamic> data = response.data['data'];
      return data.map((json) => BiographyModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des biographies: $e');
    }
  }

  Future<BiographyModel> getBiographyDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConfig.biographiesEndpoint}/$id');
      return BiographyModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération de la biographie: $e');
    }
  }

  // Publications
  Future<List<PublicationModel>> getPublications() async {
    try {
      final response = await _dio.get(ApiConfig.publicationsEndpoint);

      if (response.data == null) {
        throw ServerException('La réponse de l\'API est vide (null).');
      }

      List<dynamic> dataList;
      if (response.data is Map<String, dynamic> && response.data.containsKey('data')) {
        if (response.data['data'] is List) {
          dataList = response.data['data'];
        } else {
          throw ServerException('La clé "data" de l\'API ne contient pas une liste.');
        }
      } else if (response.data is List) {
        dataList = response.data;
      } else {
        throw ServerException('Format de réponse de l\'API inattendu.');
      }

      return dataList.map((json) => PublicationModel.fromJson(json)).toList();
    } on DioException catch (e) {
      throw ServerException('Erreur réseau ou serveur: ${e.message}');
    } catch (e) {
      throw ServerException('Erreur lors du traitement des publications: $e');
    }
  }

  Future<PublicationModel> getPublicationDetail(int id) async {
    try {
      final response = await _dio.get('${ApiConfig.publicationsEndpoint}/$id');
      return PublicationModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération de la publication: $e');
    }
  }

  Future<String> getPublicationDownloadUrl(int id) async {
    return '${ApiConfig.getCurrentBaseUrl()}${ApiConfig.publicationsEndpoint}/$id/download';
  }

  // Contact
  Future<ContactResponseModel> sendContactMessage(ContactModel contact) async {
    try {
      final response = await _dio.post(
        ApiConfig.contactEndpoint,
        data: contact.toJson(),
      );
      return ContactResponseModel.fromJson(response.data);
    } catch (e) {
      throw ServerException('Erreur lors de l\'envoi du message: $e');
    }
  }

  // Réseaux sociaux
  Future<List<SocialLinkModel>> getSocialLinks() async {
    try {
      final response = await _dio.get(ApiConfig.socialLinksEndpoint);
      final List<dynamic> data = response.data['data'];
      return data.map((json) => SocialLinkModel.fromJson(json)).toList();
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des réseaux sociaux: $e');
    }
  }

  // Recherche
  Future<Map<String, dynamic>> search(String query, {
    String? type,
    int page = 1,
  }) async {
    try {
      final queryParameters = <String, dynamic>{
        'q': query,
        'page': page,
      };
      
      if (type != null) queryParameters['type'] = type;

      final response = await _dio.get(
        ApiConfig.searchEndpoint,
        queryParameters: queryParameters,
      );
      
      return response.data['data'];
    } catch (e) {
      throw ServerException('Erreur lors de la recherche: $e');
    }
  }

  // Statistiques
  Future<StatsModel> getStats() async {
    try {
      final response = await _dio.get(ApiConfig.statsEndpoint);
      return StatsModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des statistiques: $e');
    }
  }

  // Détails d'une photo
  Future<PhotoModel> getPhotoById(String id) async {
    try {
      final response = await _dio.get('${ApiConfig.photosEndpoint}/$id');
      return PhotoModel.fromJson(response.data['data']);
    } catch (e) {
      throw ServerException('Erreur lors de la récupération des détails de la photo: $e');
    }
  }
}
