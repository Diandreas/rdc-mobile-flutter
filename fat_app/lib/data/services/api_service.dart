import 'package:flutter/foundation.dart';
import '../models/speech_model.dart';
import '../models/video_model.dart';
import '../models/news_model.dart';
import '../models/photo_model.dart';
import '../models/biography_model.dart';
import '../models/quote_model.dart';
import '../models/category_model.dart';
import '../models/social_link_model.dart';
import '../models/home_data_model.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';

class ApiService {
  final DioClient _dioClient;

  ApiService(this._dioClient);

  // Home data
  Future<HomeDataModel> getHomeData() async {
    try {
      final response = await _dioClient.get(ApiConstants.homeEndpoint);
      return HomeDataModel.fromJson(response.data['data']);
    } catch (e) {
      debugPrint('Error fetching home data: $e');
      rethrow;
    }
  }

  // Welcome message
  Future<Map<String, dynamic>> getWelcomeData() async {
    try {
      final response = await _dioClient.get(ApiConstants.welcomeEndpoint);
      return response.data['data'];
    } catch (e) {
      debugPrint('Error fetching welcome data: $e');
      rethrow;
    }
  }

  // Speeches
  Future<List<SpeechModel>> getSpeeches({
    int page = 1,
    int perPage = 15,
    int? categoryId,
    int? year,
    String? location,
    String? search,
    bool? featured,
    String sort = 'latest',
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
        'sort': sort,
      };

      if (categoryId != null) queryParams['category_id'] = categoryId.toString();
      if (year != null) queryParams['year'] = year.toString();
      if (location != null) queryParams['location'] = location;
      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured.toString();

      final response = await _dioClient.get(
        ApiConstants.speechesEndpoint,
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data['data'];
      return data.map((json) => SpeechModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching speeches: $e');
      rethrow;
    }
  }

  Future<SpeechModel> getSpeechDetails(String slug) async {
    try {
      final response = await _dioClient.get('${ApiConstants.speechesEndpoint}/$slug');
      return SpeechModel.fromJson(response.data['data']);
    } catch (e) {
      debugPrint('Error fetching speech details: $e');
      rethrow;
    }
  }

  // Videos
  Future<List<VideoModel>> getVideos({
    int page = 1,
    int perPage = 12,
    int? categoryId,
    String? quality,
    String? search,
    bool? featured,
    String sort = 'latest',
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
        'sort': sort,
      };

      if (categoryId != null) queryParams['category_id'] = categoryId.toString();
      if (quality != null) queryParams['quality'] = quality;
      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured.toString();

      final response = await _dioClient.get(
        ApiConstants.videosEndpoint,
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data['data'];
      return data.map((json) => VideoModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching videos: $e');
      rethrow;
    }
  }

  Future<VideoModel> getVideoDetails(String slug) async {
    try {
      final response = await _dioClient.get('${ApiConstants.videosEndpoint}/$slug');
      return VideoModel.fromJson(response.data['data']);
    } catch (e) {
      debugPrint('Error fetching video details: $e');
      rethrow;
    }
  }

  // News
  Future<List<NewsModel>> getNews({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? type,
    String? priority,
    String? search,
    bool? featured,
    bool? urgent,
    String sort = 'latest',
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
        'sort': sort,
      };

      if (categoryId != null) queryParams['category_id'] = categoryId.toString();
      if (type != null) queryParams['type'] = type;
      if (priority != null) queryParams['priority'] = priority;
      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured.toString();
      if (urgent != null) queryParams['urgent'] = urgent;

      final response = await _dioClient.get(
        ApiConstants.newsEndpoint,
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data['data'];
      return data.map((json) => NewsModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching news: $e');
      rethrow;
    }
  }

  Future<NewsModel> getNewsDetails(String slug) async {
    try {
      final response = await _dioClient.get('${ApiConstants.newsEndpoint}/$slug');
      return NewsModel.fromJson(response.data['data']);
    } catch (e) {
      debugPrint('Error fetching news details: $e');
      rethrow;
    }
  }

  // Photos
  Future<List<PhotoModel>> getPhotos({
    int page = 1,
    int perPage = 20,
    int? categoryId,
    int? year,
    String? search,
    bool? featured,
    String sort = 'latest',
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
        'sort': sort,
      };

      if (categoryId != null) queryParams['category_id'] = categoryId.toString();
      if (year != null) queryParams['year'] = year.toString();
      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured.toString();

      final response = await _dioClient.get(
        ApiConstants.photosEndpoint,
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data['data'];
      return data.map((json) => PhotoModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching photos: $e');
      rethrow;
    }
  }

  // Biography
  Future<List<BiographyModel>> getBiography() async {
    try {
      final response = await _dioClient.get(ApiConstants.biographyEndpoint);
      final List<dynamic> data = response.data['data'];
      return data.map((json) => BiographyModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching biography: $e');
      rethrow;
    }
  }

  // Quotes
  Future<List<QuoteModel>> getQuotes({
    int page = 1,
    int perPage = 10,
    String? search,
    bool? featured,
  }) async {
    try {
      final queryParams = <String, dynamic>{
        'page': page,
        'per_page': perPage,
      };

      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured.toString();

      final response = await _dioClient.get(
        ApiConstants.quotesEndpoint,
        queryParameters: queryParams,
      );

      final List<dynamic> data = response.data['data'];
      return data.map((json) => QuoteModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching quotes: $e');
      rethrow;
    }
  }

  Future<QuoteModel> getRandomQuote() async {
    try {
      final response = await _dioClient.get(ApiConstants.randomQuoteEndpoint);
      return QuoteModel.fromJson(response.data['data']);
    } catch (e) {
      debugPrint('Error fetching random quote: $e');
      rethrow;
    }
  }

  // Categories
  Future<List<CategoryModel>> getCategories({String? type}) async {
    try {
      final queryParams = <String, dynamic>{};
      if (type != null) queryParams['type'] = type;

      final response = await _dioClient.get(
        ApiConstants.categoriesEndpoint,
        queryParameters: queryParams.isEmpty ? null : queryParams,
      );

      final List<dynamic> data = response.data['data'];
      return data.map((json) => CategoryModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching categories: $e');
      rethrow;
    }
  }

  // Social Links
  Future<List<SocialLinkModel>> getSocialLinks() async {
    try {
      final response = await _dioClient.get(ApiConstants.socialLinksEndpoint);
      final List<dynamic> data = response.data['data'];
      return data.map((json) => SocialLinkModel.fromJson(json)).toList();
    } catch (e) {
      debugPrint('Error fetching social links: $e');
      rethrow;
    }
  }

  // Search
  Future<Map<String, dynamic>> search(String query) async {
    try {
      final response = await _dioClient.get(
        ApiConstants.searchEndpoint,
        queryParameters: {'q': query},
      );
      return response.data['data'];
    } catch (e) {
      debugPrint('Error performing search: $e');
      rethrow;
    }
  }

  // Contact
  Future<Map<String, dynamic>> sendContactMessage({
    required String name,
    required String email,
    String? phone,
    required String subject,
    required String message,
    String? city,
    String? country,
  }) async {
    try {
      final response = await _dioClient.post(
        ApiConstants.contactEndpoint,
        data: {
          'name': name,
          'email': email,
          'phone': phone,
          'subject': subject,
          'message': message,
          'city': city,
          'country': country ?? 'République Centrafricaine',
        },
      );
      return response.data;
    } catch (e) {
      debugPrint('Error sending contact message: $e');
      rethrow;
    }
  }

  // App Config
  Future<AppConfigModel> getAppConfig() async {
    try {
      final response = await _dioClient.get(ApiConstants.appConfigEndpoint);
      return AppConfigModel.fromJson(response.data['data']);
    } catch (e) {
      debugPrint('Error fetching app config: $e');
      rethrow;
    }
  }

  // Analytics
  Future<void> incrementView(String type, int id) async {
    try {
      await _dioClient.post('/$type/$id/view');
    } catch (e) {
      debugPrint('Error incrementing view: $e');
      // Non-critical, don't rethrow
    }
  }

  Future<void> incrementShare(String type, int id) async {
    try {
      await _dioClient.post('/$type/$id/share');
    } catch (e) {
      debugPrint('Error incrementing share: $e');
      // Non-critical, don't rethrow
    }
  }
}
