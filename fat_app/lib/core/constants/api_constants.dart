class ApiConstants {
  // Base URL - À adapter selon votre domaine Laravel
  static const String baseUrl = 'https://fatrca.srv696182.hstgr.cloud/api/v1';
  
  // Endpoints publics
  static const String homeEndpoint = '/app/home';
  static const String welcomeEndpoint = '/app/welcome';
  static const String speechesEndpoint = '/speeches';
  static const String videosEndpoint = '/videos';
  static const String newsEndpoint = '/news';
  static const String photosEndpoint = '/photos';
  static const String biographyEndpoint = '/biography';
  static const String quotesEndpoint = '/quotes';
  static const String randomQuoteEndpoint = '/quotes/random';
  static const String socialLinksEndpoint = '/social-links';
  static const String categoriesEndpoint = '/categories';
  static const String tagsEndpoint = '/tags';
  static const String searchEndpoint = '/search';
  static const String contactEndpoint = '/contact';
  static const String appConfigEndpoint = '/app/config';
  static const String presidentialActsEndpoint = '/social-links';
  static const String nominationsEndpoint = '/nominations';
  
  // Headers
  static const Map<String, String> headers = {
    'Content-Type': 'application/json',
    'Accept': 'application/json',
  };
  
  // Timeouts
  static const int connectTimeout = 30000; // 30 seconds
  static const int receiveTimeout = 30000; // 30 seconds
  static const int sendTimeout = 30000; // 30 seconds
}

class CacheConstants {
  static const String homeCache = 'home_cache';
  static const String speechesCache = 'speeches_cache';
  static const String videosCache = 'videos_cache';
  static const String newsCache = 'news_cache';
  static const String photosCache = 'photos_cache';
  static const String biographyCache = 'biography_cache';
  static const String quotesCache = 'quotes_cache';
  static const String publicationsCache = 'publications_cache';
  static const String rcaInfoCache = 'rca_info_cache';
  static const String internationalNewsCache = 'international_news_cache';

  // Cache duration (in hours)
  static const int defaultCacheDuration = 24;
  static const int homeCacheDuration = 1;
  static const int newsCacheDuration = 6;
}
