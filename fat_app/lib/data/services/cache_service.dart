import 'package:flutter/foundation.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'storage_service.dart';
import '../../core/constants/api_constants.dart';

class CacheService {
  final StorageService _storageService;
  final DefaultCacheManager _cacheManager;

  CacheService(this._storageService) : _cacheManager = DefaultCacheManager();

  // Data caching
  Future<void> cacheHomeData(Map<String, dynamic> data) async {
    await _storageService.cacheData(
      CacheConstants.homeCache,
      data,
    );
  }

  Map<String, dynamic>? getCachedHomeData() {
    return _storageService.getCachedData(
      CacheConstants.homeCache,
      maxAgeHours: CacheConstants.homeCacheDuration,
    );
  }

  Future<void> cacheSpeeches(List<Map<String, dynamic>> speeches) async {
    await _storageService.cacheData(
      CacheConstants.speechesCache,
      {'speeches': speeches},
    );
  }

  List<Map<String, dynamic>>? getCachedSpeeches() {
    final cached = _storageService.getCachedData(
      CacheConstants.speechesCache,
      maxAgeHours: CacheConstants.defaultCacheDuration,
    );
    if (cached != null && cached['speeches'] is List) {
      return List<Map<String, dynamic>>.from(cached['speeches']);
    }
    return null;
  }

  Future<void> cacheVideos(List<Map<String, dynamic>> videos) async {
    await _storageService.cacheData(
      CacheConstants.videosCache,
      {'videos': videos},
    );
  }

  List<Map<String, dynamic>>? getCachedVideos() {
    final cached = _storageService.getCachedData(
      CacheConstants.videosCache,
      maxAgeHours: CacheConstants.defaultCacheDuration,
    );
    if (cached != null && cached['videos'] is List) {
      return List<Map<String, dynamic>>.from(cached['videos']);
    }
    return null;
  }

  Future<void> cacheNews(List<Map<String, dynamic>> news) async {
    await _storageService.cacheData(
      CacheConstants.newsCache,
      {'news': news},
    );
  }

  List<Map<String, dynamic>>? getCachedNews() {
    final cached = _storageService.getCachedData(
      CacheConstants.newsCache,
      maxAgeHours: CacheConstants.newsCacheDuration,
    );
    if (cached != null && cached['news'] is List) {
      return List<Map<String, dynamic>>.from(cached['news']);
    }
    return null;
  }

  Future<void> cachePhotos(List<Map<String, dynamic>> photos) async {
    await _storageService.cacheData(
      CacheConstants.photosCache,
      {'photos': photos},
    );
  }

  List<Map<String, dynamic>>? getCachedPhotos() {
    final cached = _storageService.getCachedData(
      CacheConstants.photosCache,
      maxAgeHours: CacheConstants.defaultCacheDuration,
    );
    if (cached != null && cached['photos'] is List) {
      return List<Map<String, dynamic>>.from(cached['photos']);
    }
    return null;
  }

  Future<void> cacheBiography(List<Map<String, dynamic>> biography) async {
    await _storageService.cacheData(
      CacheConstants.biographyCache,
      {'biography': biography},
    );
  }

  List<Map<String, dynamic>>? getCachedBiography() {
    final cached = _storageService.getCachedData(
      CacheConstants.biographyCache,
      maxAgeHours: CacheConstants.defaultCacheDuration,
    );
    if (cached != null && cached['biography'] is List) {
      return List<Map<String, dynamic>>.from(cached['biography']);
    }
    return null;
  }

  Future<void> cacheQuotes(List<Map<String, dynamic>> quotes) async {
    await _storageService.cacheData(
      CacheConstants.quotesCache,
      {'quotes': quotes},
    );
  }

  List<Map<String, dynamic>>? getCachedQuotes() {
    final cached = _storageService.getCachedData(
      CacheConstants.quotesCache,
      maxAgeHours: CacheConstants.defaultCacheDuration,
    );
    if (cached != null && cached['quotes'] is List) {
      return List<Map<String, dynamic>>.from(cached['quotes']);
    }
    return null;
  }

  // File caching
  Future<void> cacheFile(String url, String key) async {
    try {
      await _cacheManager.downloadFile(url, key: key);
    } catch (e) {
      debugPrint('Error caching file: $e');
    }
  }

  Future<String?> getCachedFilePath(String url) async {
    try {
      final fileInfo = await _cacheManager.getFileFromCache(url);
      return fileInfo?.file.path;
    } catch (e) {
      debugPrint('Error getting cached file: $e');
      return null;
    }
  }

  Future<void> clearCache() async {
    try {
      await _cacheManager.emptyCache();
      await _storageService.remove(CacheConstants.homeCache);
      await _storageService.remove(CacheConstants.speechesCache);
      await _storageService.remove(CacheConstants.videosCache);
      await _storageService.remove(CacheConstants.newsCache);
      await _storageService.remove(CacheConstants.photosCache);
      await _storageService.remove(CacheConstants.biographyCache);
      await _storageService.remove(CacheConstants.quotesCache);
    } catch (e) {
      debugPrint('Error clearing cache: $e');
    }
  }

  Future<int> getCacheSize() async {
    try {
      // À implémenter selon les besoins
      return 0;
    } catch (e) {
      return 0;
    }
  }
}
