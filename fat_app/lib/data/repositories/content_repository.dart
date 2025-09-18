import 'package:dartz/dartz.dart';
import '../models/speech_model.dart';
import '../models/news_model.dart';
import '../models/video_model.dart';
import '../models/photo_model.dart';
import '../models/quote_model.dart';
import '../models/biography_model.dart';
import '../models/contact_model.dart';
import '../models/social_link_model.dart';
import '../models/publication_model.dart';
import '../models/api_response_model.dart';
import '../models/home_data_model.dart';
import '../services/api_service.dart';
import '../services/cache_service.dart';
import '../../core/network/network_info.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';

class ContentRepository {
  final ApiService _apiService;
  final CacheService _cacheService;
  final NetworkInfo _networkInfo;

  ContentRepository({
    required ApiService apiService,
    required CacheService cacheService,
    required NetworkInfo networkInfo,
  })  : _apiService = apiService,
        _cacheService = cacheService,
        _networkInfo = networkInfo;

  // Test de l'API
  Future<Either<Failure, bool>> testApi() async {
    try {
      final result = await _apiService.testApi();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Configuration de l'app
  Future<Either<Failure, AppConfigModel>> getAppConfig() async {
    try {
      final result = await _apiService.getAppConfig();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Page d'accueil
  Future<Either<Failure, HomeDataModel>> getHomeData() async {
    try {
      final result = await _apiService.getHomeData();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Discours
  Future<Either<Failure, PaginatedResponse<SpeechModel>>> getSpeeches({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? year,
    String? location,
    String? search,
    bool? featured,
  }) async {
    try {
      final result = await _apiService.getSpeeches(
        categoryId: categoryId,
        year: year,
        location: location,
        search: null, // Désactiver la recherche côté serveur
        featured: featured,
        page: page,
        perPage: perPage,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, SpeechModel>> getSpeech(int id) async {
    try {
      final result = await _apiService.getSpeech(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Actualités
  Future<Either<Failure, PaginatedResponse<NewsModel>>> getNews({
    int page = 1,
    int? categoryId,
    bool? featured,
    String? search,
  }) async {
    try {
      final result = await _apiService.getNews(
        categoryId: categoryId,
        featured: featured,
        search: search,
        page: page,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, NewsModel>> getNewsDetail(int id) async {
    try {
      final result = await _apiService.getNewsDetail(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Vidéos
  Future<Either<Failure, PaginatedResponse<VideoModel>>> getVideos({
    int page = 1,
    int? categoryId,
    bool? featured,
    String? search,
  }) async {
    try {
      final result = await _apiService.getVideos(
        categoryId: categoryId,
        featured: featured,
        search: search,
        page: page,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, VideoModel>> getVideoDetail(int id) async {
    try {
      final result = await _apiService.getVideoDetail(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Photos
  Future<Either<Failure, PaginatedResponse<PhotoModel>>> getPhotos({
    int page = 1,
    int? categoryId,
    bool? featured,
    String? search,
  }) async {
    try {
      final result = await _apiService.getPhotos(
        categoryId: categoryId,
        featured: featured,
        search: search,
        page: page,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, PhotoModel>> getPhotoDetail(int id) async {
    try {
      final result = await _apiService.getPhotoDetail(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Citations
  Future<Either<Failure, PaginatedResponse<QuoteModel>>> getQuotes({
    int page = 1,
    bool? featured,
    String? author,
    String? search,
  }) async {
    try {
      final result = await _apiService.getQuotes(
        featured: featured,
        author: author,
        search: search,
        page: page,
      );
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, QuoteModel>> getFeaturedQuote() async {
    try {
      final result = await _apiService.getFeaturedQuote();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Catégories
  Future<Either<Failure, List<CategoryModel>>> getCategories() async {
    try {
      final result = await _apiService.getCategories();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Biographies
  Future<Either<Failure, List<BiographyModel>>> getBiographies() async {
    try {
      final result = await _apiService.getBiographies();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  Future<Either<Failure, BiographyModel>> getBiographyDetail(int id) async {
    try {
      final result = await _apiService.getBiographyDetail(id);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Contact
  Future<Either<Failure, ContactResponseModel>> sendContactMessage(ContactModel contact) async {
    try {
      final result = await _apiService.sendContactMessage(contact);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Réseaux sociaux
  Future<Either<Failure, List<SocialLinkModel>>> getSocialLinks() async {
    try {
      final result = await _apiService.getSocialLinks();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Recherche
  Future<Either<Failure, Map<String, dynamic>>> search(String query, {
    String? type,
    int page = 1,
  }) async {
    try {
      final result = await _apiService.search(query, type: type, page: page);
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Statistiques
  Future<Either<Failure, StatsModel>> getStats() async {
    try {
      final result = await _apiService.getStats();
      return Right(result);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    }
  }

  // Publications
  Future<List<PublicationModel>> getPublications() async {
    if (await _networkInfo.isConnected) {
      try {
        final result = await _apiService.getPublications();
        return result;
      } on ServerException {
        rethrow;
      }
    } else {
      throw const ServerException('Pas de connexion Internet');
    }
  }

  // Détails d'une photo
  Future<PhotoModel> getPhotoById(String id) async {
    if (await _networkInfo.isConnected) {
      try {
        final result = await _apiService.getPhotoById(id);
        return result;
      } on ServerException {
        rethrow;
      }
    } else {
      throw const ServerException('Pas de connexion Internet');
    }
  }
}
