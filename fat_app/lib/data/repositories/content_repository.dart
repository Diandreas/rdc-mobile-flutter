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
    final online = await _networkInfo.isConnected;
    if (online) {
      try {
        final result = await _apiService.getHomeData();
        await _cacheService.cacheHomeData(result.toJson());
        return Right(result);
      } on ServerException catch (e) {
        final cached = _cacheService.getCachedHomeData(offline: true);
        if (cached != null) return Right(HomeDataModel.fromJson(cached));
        return Left(ServerFailure(e.message));
      }
    } else {
      final cached = _cacheService.getCachedHomeData(offline: true);
      if (cached != null) return Right(HomeDataModel.fromJson(cached));
      return const Left(NetworkFailure('Pas de connexion. Données indisponibles hors-ligne.'));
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
    final online = await _networkInfo.isConnected;
    if (online) {
      try {
        final result = await _apiService.getSpeeches(
          categoryId: categoryId,
          year: year,
          location: location,
          search: null,
          featured: featured,
          page: page,
          perPage: perPage,
        );
        if (page == 1) {
          await _cacheService.cacheSpeeches(result.data.map((s) => s.toJson()).toList());
        }
        return Right(result);
      } on ServerException catch (e) {
        if (page == 1) {
          final cached = _cacheService.getCachedSpeeches(offline: true);
          if (cached != null) {
            final speeches = cached.map((m) => SpeechModel.fromJson(m)).toList();
            return Right(PaginatedResponse(data: speeches, count: speeches.length));
          }
        }
        return Left(ServerFailure(e.message));
      }
    } else {
      if (page == 1) {
        final cached = _cacheService.getCachedSpeeches(offline: true);
        if (cached != null) {
          final speeches = cached.map((m) => SpeechModel.fromJson(m)).toList();
          return Right(PaginatedResponse(data: speeches, count: speeches.length));
        }
      }
      return const Left(NetworkFailure('Pas de connexion. Données indisponibles hors-ligne.'));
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
    final online = await _networkInfo.isConnected;
    if (online) {
      try {
        final result = await _apiService.getNews(
          categoryId: categoryId,
          featured: featured,
          search: search,
          page: page,
        );
        if (page == 1) {
          await _cacheService.cacheNews(result.data.map((n) => n.toJson()).toList());
        }
        return Right(result);
      } on ServerException catch (e) {
        if (page == 1) {
          final cached = _cacheService.getCachedNews(offline: true);
          if (cached != null) {
            final news = cached.map((m) => NewsModel.fromJson(m)).toList();
            return Right(PaginatedResponse(data: news, count: news.length));
          }
        }
        return Left(ServerFailure(e.message));
      }
    } else {
      if (page == 1) {
        final cached = _cacheService.getCachedNews(offline: true);
        if (cached != null) {
          final news = cached.map((m) => NewsModel.fromJson(m)).toList();
          return Right(PaginatedResponse(data: news, count: news.length));
        }
      }
      return const Left(NetworkFailure('Pas de connexion. Données indisponibles hors-ligne.'));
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
    final online = await _networkInfo.isConnected;
    if (online) {
      try {
        final result = await _apiService.getVideos(
          categoryId: categoryId,
          featured: featured,
          search: search,
          page: page,
        );
        if (page == 1) {
          await _cacheService.cacheVideos(result.data.map((v) => v.toJson()).toList());
        }
        return Right(result);
      } on ServerException catch (e) {
        if (page == 1) {
          final cached = _cacheService.getCachedVideos(offline: true);
          if (cached != null) {
            final videos = cached.map((m) => VideoModel.fromJson(m)).toList();
            return Right(PaginatedResponse(data: videos, count: videos.length));
          }
        }
        return Left(ServerFailure(e.message));
      }
    } else {
      if (page == 1) {
        final cached = _cacheService.getCachedVideos(offline: true);
        if (cached != null) {
          final videos = cached.map((m) => VideoModel.fromJson(m)).toList();
          return Right(PaginatedResponse(data: videos, count: videos.length));
        }
      }
      return const Left(NetworkFailure('Pas de connexion. Données indisponibles hors-ligne.'));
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
    final online = await _networkInfo.isConnected;
    if (online) {
      try {
        final result = await _apiService.getPhotos(
          categoryId: categoryId,
          featured: featured,
          search: search,
          page: page,
        );
        if (page == 1) {
          await _cacheService.cachePhotos(result.data.map((p) => p.toJson()).toList());
        }
        return Right(result);
      } on ServerException catch (e) {
        if (page == 1) {
          final cached = _cacheService.getCachedPhotos(offline: true);
          if (cached != null) {
            final photos = cached.map((m) => PhotoModel.fromJson(m)).toList();
            return Right(PaginatedResponse(data: photos, count: photos.length));
          }
        }
        return Left(ServerFailure(e.message));
      }
    } else {
      if (page == 1) {
        final cached = _cacheService.getCachedPhotos(offline: true);
        if (cached != null) {
          final photos = cached.map((m) => PhotoModel.fromJson(m)).toList();
          return Right(PaginatedResponse(data: photos, count: photos.length));
        }
      }
      return const Left(NetworkFailure('Pas de connexion. Données indisponibles hors-ligne.'));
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
    final online = await _networkInfo.isConnected;
    if (online) {
      try {
        final result = await _apiService.getQuotes(
          featured: featured,
          author: author,
          search: search,
          page: page,
        );
        if (page == 1) {
          await _cacheService.cacheQuotes(result.data.map((q) => q.toJson()).toList());
        }
        return Right(result);
      } on ServerException catch (e) {
        if (page == 1) {
          final cached = _cacheService.getCachedQuotes(offline: true);
          if (cached != null) {
            final quotes = cached.map((m) => QuoteModel.fromJson(m)).toList();
            return Right(PaginatedResponse(data: quotes, count: quotes.length));
          }
        }
        return Left(ServerFailure(e.message));
      }
    } else {
      if (page == 1) {
        final cached = _cacheService.getCachedQuotes(offline: true);
        if (cached != null) {
          final quotes = cached.map((m) => QuoteModel.fromJson(m)).toList();
          return Right(PaginatedResponse(data: quotes, count: quotes.length));
        }
      }
      return const Left(NetworkFailure('Pas de connexion. Données indisponibles hors-ligne.'));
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
    final online = await _networkInfo.isConnected;
    if (online) {
      try {
        final result = await _apiService.getBiographies();
        await _cacheService.cacheBiography(result.map((b) => b.toJson()).toList());
        return Right(result);
      } on ServerException catch (e) {
        final cached = _cacheService.getCachedBiography(offline: true);
        if (cached != null) {
          return Right(cached.map((m) => BiographyModel.fromJson(m)).toList());
        }
        return Left(ServerFailure(e.message));
      }
    } else {
      final cached = _cacheService.getCachedBiography(offline: true);
      if (cached != null) {
        return Right(cached.map((m) => BiographyModel.fromJson(m)).toList());
      }
      return const Left(NetworkFailure('Pas de connexion. Données indisponibles hors-ligne.'));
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
    final online = await _networkInfo.isConnected;
    if (online) {
      try {
        final result = await _apiService.getPublications();
        await _cacheService.cachePublications(result.map((p) => p.toJson()).toList());
        return result;
      } on ServerException {
        final cached = _cacheService.getCachedPublications(offline: true);
        if (cached != null) {
          return cached.map((m) => PublicationModel.fromJson(m)).toList();
        }
        rethrow;
      }
    } else {
      final cached = _cacheService.getCachedPublications(offline: true);
      if (cached != null) {
        return cached.map((m) => PublicationModel.fromJson(m)).toList();
      }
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
