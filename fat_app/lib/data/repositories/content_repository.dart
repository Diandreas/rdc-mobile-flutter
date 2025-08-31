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
import '../services/api_service.dart';
import '../services/cache_service.dart';
import '../../core/network/network_info.dart';
import '../../core/errors/failures.dart';
import '../../core/errors/exceptions.dart';
import '../../core/utils/either.dart';

class ContentRepository {
  final ApiService _apiService;
  final CacheService _cacheService;
  final NetworkInfo _networkInfo;

  ContentRepository(
    this._apiService,
    this._cacheService,
    this._networkInfo,
  );

  // Home data
  Future<Either<Failure, HomeDataModel>> getHomeData({bool forceRefresh = false}) async {
    try {
      if (!forceRefresh) {
        final cachedData = _cacheService.getCachedHomeData();
        if (cachedData != null) {
          return Right(HomeDataModel.fromJson(cachedData));
        }
      }

      if (await _networkInfo.isConnected) {
        final homeData = await _apiService.getHomeData();
        await _cacheService.cacheHomeData(homeData.toJson());
        return Right(homeData);
      } else {
        final cachedData = _cacheService.getCachedHomeData();
        if (cachedData != null) {
          return Right(HomeDataModel.fromJson(cachedData));
        }
        return const Left(NetworkFailure(
          message: 'Aucune connexion internet et aucune donnée en cache',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Speeches
  Future<Either<Failure, List<SpeechModel>>> getSpeeches({
    int page = 1,
    int perPage = 15,
    int? categoryId,
    int? year,
    String? location,
    String? search,
    bool? featured,
    String sort = 'latest',
    bool forceRefresh = false,
  }) async {
    try {
      if (!forceRefresh && page == 1) {
        final cachedData = _cacheService.getCachedSpeeches();
        if (cachedData != null) {
          final speeches = cachedData.map((json) => SpeechModel.fromJson(json)).toList();
          return Right(speeches);
        }
      }

      if (await _networkInfo.isConnected) {
        final speeches = await _apiService.getSpeeches(
          page: page,
          perPage: perPage,
          categoryId: categoryId,
          year: year,
          location: location,
          search: search,
          featured: featured,
          sort: sort,
        );
        
        if (page == 1) {
          await _cacheService.cacheSpeeches(
            speeches.map((speech) => speech.toJson()).toList(),
          );
        }
        
        return Right(speeches);
      } else {
        final cachedData = _cacheService.getCachedSpeeches();
        if (cachedData != null) {
          final speeches = cachedData.map((json) => SpeechModel.fromJson(json)).toList();
          return Right(speeches);
        }
        return const Left(NetworkFailure(
          message: 'Aucune connexion internet et aucune donnée en cache',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  Future<Either<Failure, SpeechModel>> getSpeechDetails(String slug) async {
    try {
      if (await _networkInfo.isConnected) {
        final speech = await _apiService.getSpeechDetails(slug);
        return Right(speech);
      } else {
        return const Left(NetworkFailure(
          message: 'Connexion internet requise pour voir les détails',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Videos
  Future<Either<Failure, List<VideoModel>>> getVideos({
    int page = 1,
    int perPage = 12,
    int? categoryId,
    String? quality,
    String? search,
    bool? featured,
    String sort = 'latest',
    bool forceRefresh = false,
  }) async {
    try {
      if (!forceRefresh && page == 1) {
        final cachedData = _cacheService.getCachedVideos();
        if (cachedData != null) {
          final videos = cachedData.map((json) => VideoModel.fromJson(json)).toList();
          return Right(videos);
        }
      }

      if (await _networkInfo.isConnected) {
        final videos = await _apiService.getVideos(
          page: page,
          perPage: perPage,
          categoryId: categoryId,
          quality: quality,
          search: search,
          featured: featured,
          sort: sort,
        );
        
        if (page == 1) {
          await _cacheService.cacheVideos(
            videos.map((video) => video.toJson()).toList(),
          );
        }
        
        return Right(videos);
      } else {
        final cachedData = _cacheService.getCachedVideos();
        if (cachedData != null) {
          final videos = cachedData.map((json) => VideoModel.fromJson(json)).toList();
          return Right(videos);
        }
        return const Left(NetworkFailure(
          message: 'Aucune connexion internet et aucune donnée en cache',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // News
  Future<Either<Failure, List<NewsModel>>> getNews({
    int page = 1,
    int perPage = 10,
    int? categoryId,
    String? type,
    String? priority,
    String? search,
    bool? featured,
    bool? urgent,
    String sort = 'latest',
    bool forceRefresh = false,
  }) async {
    try {
      if (!forceRefresh && page == 1) {
        final cachedData = _cacheService.getCachedNews();
        if (cachedData != null) {
          final news = cachedData.map((json) => NewsModel.fromJson(json)).toList();
          return Right(news);
        }
      }

      if (await _networkInfo.isConnected) {
        final news = await _apiService.getNews(
          page: page,
          perPage: perPage,
          categoryId: categoryId,
          type: type,
          priority: priority,
          search: search,
          featured: featured,
          urgent: urgent,
          sort: sort,
        );
        
        if (page == 1) {
          await _cacheService.cacheNews(
            news.map((item) => item.toJson()).toList(),
          );
        }
        
        return Right(news);
      } else {
        final cachedData = _cacheService.getCachedNews();
        if (cachedData != null) {
          final news = cachedData.map((json) => NewsModel.fromJson(json)).toList();
          return Right(news);
        }
        return const Left(NetworkFailure(
          message: 'Aucune connexion internet et aucune donnée en cache',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Photos
  Future<Either<Failure, List<PhotoModel>>> getPhotos({
    int page = 1,
    int perPage = 20,
    int? categoryId,
    int? year,
    String? search,
    bool? featured,
    String sort = 'latest',
    bool forceRefresh = false,
  }) async {
    try {
      if (!forceRefresh && page == 1) {
        final cachedData = _cacheService.getCachedPhotos();
        if (cachedData != null) {
          final photos = cachedData.map((json) => PhotoModel.fromJson(json)).toList();
          return Right(photos);
        }
      }

      if (await _networkInfo.isConnected) {
        final photos = await _apiService.getPhotos(
          page: page,
          perPage: perPage,
          categoryId: categoryId,
          year: year,
          search: search,
          featured: featured,
          sort: sort,
        );
        
        if (page == 1) {
          await _cacheService.cachePhotos(
            photos.map((photo) => photo.toJson()).toList(),
          );
        }
        
        return Right(photos);
      } else {
        final cachedData = _cacheService.getCachedPhotos();
        if (cachedData != null) {
          final photos = cachedData.map((json) => PhotoModel.fromJson(json)).toList();
          return Right(photos);
        }
        return const Left(NetworkFailure(
          message: 'Aucune connexion internet et aucune donnée en cache',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Biography
  Future<Either<Failure, List<BiographyModel>>> getBiography({bool forceRefresh = false}) async {
    try {
      if (!forceRefresh) {
        final cachedData = _cacheService.getCachedBiography();
        if (cachedData != null) {
          final biography = cachedData.map((json) => BiographyModel.fromJson(json)).toList();
          return Right(biography);
        }
      }

      if (await _networkInfo.isConnected) {
        final biography = await _apiService.getBiography();
        await _cacheService.cacheBiography(
          biography.map((item) => item.toJson()).toList(),
        );
        return Right(biography);
      } else {
        final cachedData = _cacheService.getCachedBiography();
        if (cachedData != null) {
          final biography = cachedData.map((json) => BiographyModel.fromJson(json)).toList();
          return Right(biography);
        }
        return const Left(NetworkFailure(
          message: 'Aucune connexion internet et aucune donnée en cache',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Quotes
  Future<Either<Failure, List<QuoteModel>>> getQuotes({
    int page = 1,
    int perPage = 10,
    String? search,
    bool? featured,
    bool forceRefresh = false,
  }) async {
    try {
      if (!forceRefresh && page == 1) {
        final cachedData = _cacheService.getCachedQuotes();
        if (cachedData != null) {
          final quotes = cachedData.map((json) => QuoteModel.fromJson(json)).toList();
          return Right(quotes);
        }
      }

      if (await _networkInfo.isConnected) {
        final quotes = await _apiService.getQuotes(
          page: page,
          perPage: perPage,
          search: search,
          featured: featured,
        );
        
        if (page == 1) {
          await _cacheService.cacheQuotes(
            quotes.map((quote) => quote.toJson()).toList(),
          );
        }
        
        return Right(quotes);
      } else {
        final cachedData = _cacheService.getCachedQuotes();
        if (cachedData != null) {
          final quotes = cachedData.map((json) => QuoteModel.fromJson(json)).toList();
          return Right(quotes);
        }
        return const Left(NetworkFailure(
          message: 'Aucune connexion internet et aucune donnée en cache',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  Future<Either<Failure, QuoteModel>> getRandomQuote() async {
    try {
      if (await _networkInfo.isConnected) {
        final quote = await _apiService.getRandomQuote();
        return Right(quote);
      } else {
        return const Left(NetworkFailure(
          message: 'Connexion internet requise',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Categories
  Future<Either<Failure, List<CategoryModel>>> getCategories({String? type}) async {
    try {
      if (await _networkInfo.isConnected) {
        final categories = await _apiService.getCategories(type: type);
        return Right(categories);
      } else {
        return const Left(NetworkFailure(
          message: 'Connexion internet requise',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Social Links
  Future<Either<Failure, List<SocialLinkModel>>> getSocialLinks() async {
    try {
      if (await _networkInfo.isConnected) {
        final socialLinks = await _apiService.getSocialLinks();
        return Right(socialLinks);
      } else {
        return const Left(NetworkFailure(
          message: 'Connexion internet requise',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Search
  Future<Either<Failure, Map<String, dynamic>>> search(String query) async {
    try {
      if (await _networkInfo.isConnected) {
        final results = await _apiService.search(query);
        return Right(results);
      } else {
        return const Left(NetworkFailure(
          message: 'Connexion internet requise pour la recherche',
        ));
      }
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Contact
  Future<Either<Failure, Map<String, dynamic>>> sendContactMessage({
    required String name,
    required String email,
    String? phone,
    required String subject,
    required String message,
    String? city,
    String? country,
  }) async {
    try {
      if (await _networkInfo.isConnected) {
        final result = await _apiService.sendContactMessage(
          name: name,
          email: email,
          phone: phone,
          subject: subject,
          message: message,
          city: city,
          country: country,
        );
        return Right(result);
      } else {
        return const Left(NetworkFailure(
          message: 'Connexion internet requise pour envoyer un message',
        ));
      }
    } on ValidationException catch (e) {
      return Left(ValidationFailure(message: e.message, errors: e.errors));
    } on ServerException catch (e) {
      return Left(ServerFailure(message: e.message, statusCode: e.statusCode));
    } on NetworkException catch (e) {
      return Left(NetworkFailure(message: e.message));
    } catch (e) {
      return Left(ServerFailure(message: 'Erreur inconnue: $e'));
    }
  }

  // Analytics
  Future<void> incrementView(String type, int id) async {
    try {
      if (await _networkInfo.isConnected) {
        await _apiService.incrementView(type, id);
      }
    } catch (e) {
      debugPrint('Error incrementing view: $e');
      // Non-critical, don't throw
    }
  }

  Future<void> incrementShare(String type, int id) async {
    try {
      if (await _networkInfo.isConnected) {
        await _apiService.incrementShare(type, id);
      }
    } catch (e) {
      debugPrint('Error incrementing share: $e');
      // Non-critical, don't throw
    }
  }
}
