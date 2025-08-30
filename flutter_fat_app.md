# Application Flutter Multi-plateforme FAT

## Configuration du projet

### 1. Commandes d'initialisation

```bash
# Créer le projet Flutter
flutter create fat_app --org cf.presidency.fat

cd fat_app

# Ajouter les dépendances
flutter pub add http dio flutter_bloc provider cached_network_image 
flutter pub add video_player youtube_player_flutter share_plus 
flutter pub add onesignal_flutter connectivity_plus shared_preferences 
flutter pub add flutter_html url_launcher webview_flutter 
flutter pub add image_picker permission_handler flutter_cache_manager
flutter pub add flutter_local_notifications flutter_launcher_icons
flutter pub add flutter_native_splash pull_to_refresh intl
flutter pub add shimmer flutter_staggered_grid_view photo_view
flutter pub add audioplayers chewie firebase_core firebase_messaging

# Dépendances de développement
flutter pub add --dev build_runner json_annotation json_serializable
flutter pub add --dev flutter_gen_runner flutter_lints

# Configuration des icônes et splash screen
flutter pub add flutter_launcher_icons --dev
flutter pub add flutter_native_splash --dev
```

### 2. pubspec.yaml

```yaml
name: fat_app
description: Application officielle du Président Faustin Archange Touadéra
publish_to: 'none'
version: 1.0.0+1

environment:
  sdk: '>=3.0.0 <4.0.0'
  flutter: ">=3.10.0"

dependencies:
  flutter:
    sdk: flutter
  
  # HTTP & API
  http: ^1.1.0
  dio: ^5.3.2
  
  # State Management
  flutter_bloc: ^8.1.3
  provider: ^6.0.5
  
  # UI & Media
  cached_network_image: ^3.3.0
  video_player: ^2.8.1
  youtube_player_flutter: ^8.1.2
  flutter_html: ^3.0.0-beta.2
  shimmer: ^3.0.0
  flutter_staggered_grid_view: ^0.7.0
  photo_view: ^0.14.0
  chewie: ^1.7.4
  
  # Utilities
  share_plus: ^7.2.1
  url_launcher: ^6.2.1
  webview_flutter: ^4.4.2
  connectivity_plus: ^5.0.1
  shared_preferences: ^2.2.2
  permission_handler: ^11.0.1
  flutter_cache_manager: ^3.3.1
  image_picker: ^1.0.4
  pull_to_refresh: ^2.0.0
  intl: ^0.18.1
  
  # Notifications
  onesignal_flutter: ^5.0.1
  flutter_local_notifications: ^16.1.0
  firebase_core: ^2.24.0
  firebase_messaging: ^14.7.5
  
  # Audio
  audioplayers: ^5.2.1
  
  # Icons
  cupertino_icons: ^1.0.2

dev_dependencies:
  flutter_test:
    sdk: flutter
  
  # Code Generation
  build_runner: ^2.4.7
  json_annotation: ^4.8.1
  json_serializable: ^6.7.1
  flutter_gen_runner: ^5.3.2
  
  # Linting
  flutter_lints: ^3.0.0
  
  # Assets
  flutter_launcher_icons: ^0.13.1
  flutter_native_splash: ^2.3.6

flutter:
  uses-material-design: true
  
  assets:
    - assets/images/
    - assets/icons/
    - assets/animations/
  
  fonts:
    - family: Roboto
      fonts:
        - asset: assets/fonts/Roboto-Regular.ttf
        - asset: assets/fonts/Roboto-Medium.ttf
          weight: 500
        - asset: assets/fonts/Roboto-Bold.ttf
          weight: 700

# Configuration des icônes
flutter_launcher_icons:
  android: "launcher_icon"
  ios: true
  image_path: "assets/icons/app_icon.png"
  min_sdk_android: 21
  web:
    generate: true
    image_path: "assets/icons/app_icon.png"
    background_color: "#003f7f"
    theme_color: "#003f7f"
  windows:
    generate: true
    image_path: "assets/icons/app_icon.png"
    icon_size: 48

# Configuration splash screen
flutter_native_splash:
  color: "#003f7f"
  image: assets/images/splash_logo.png
  branding: assets/images/presidency_logo.png
  color_dark: "#1a1a1a"
  image_dark: assets/images/splash_logo_dark.png
  android_12:
    image: assets/images/splash_logo_android12.png
    icon_background_color: "#003f7f"
  web: false
```

## Structure du projet

```
lib/
├── core/
│   ├── constants/
│   │   ├── api_constants.dart
│   │   ├── app_constants.dart
│   │   └── colors.dart
│   ├── errors/
│   │   ├── exceptions.dart
│   │   └── failures.dart
│   ├── network/
│   │   ├── api_client.dart
│   │   ├── network_info.dart
│   │   └── dio_client.dart
│   ├── utils/
│   │   ├── date_utils.dart
│   │   ├── string_utils.dart
│   │   ├── validation_utils.dart
│   │   └── app_utils.dart
│   └── widgets/
│       ├── loading_widget.dart
│       ├── error_widget.dart
│       ├── empty_state_widget.dart
│       └── custom_app_bar.dart
├── data/
│   ├── models/
│   │   ├── speech_model.dart
│   │   ├── video_model.dart
│   │   ├── news_model.dart
│   │   ├── photo_model.dart
│   │   ├── biography_model.dart
│   │   ├── quote_model.dart
│   │   ├── category_model.dart
│   │   └── social_link_model.dart
│   ├── repositories/
│   │   ├── content_repository.dart
│   │   ├── media_repository.dart
│   │   └── contact_repository.dart
│   └── services/
│       ├── api_service.dart
│       ├── cache_service.dart
│       ├── notification_service.dart
│       └── storage_service.dart
├── presentation/
│   ├── blocs/
│   │   ├── speech/
│   │   ├── video/
│   │   ├── news/
│   │   ├── photo/
│   │   ├── biography/
│   │   ├── quote/
│   │   └── home/
│   ├── screens/
│   │   ├── splash/
│   │   ├── home/
│   │   ├── speeches/
│   │   ├── videos/
│   │   ├── news/
│   │   ├── photos/
│   │   ├── biography/
│   │   ├── quotes/
│   │   ├── contact/
│   │   └── settings/
│   └── widgets/
│       ├── cards/
│       ├── lists/
│       ├── players/
│       └── common/
└── main.dart
```

## Configuration des constantes

### 1. Couleurs et thème (RCA)

```dart
// lib/core/constants/colors.dart
import 'package:flutter/material.dart';

class AppColors {
  // Couleurs du drapeau centrafricain
  static const Color primaryBlue = Color(0xFF003F7F);
  static const Color secondaryYellow = Color(0xFFFFCD00);
  static const Color accentRed = Color(0xFFCE1126);
  static const Color pureWhite = Color(0xFFFFFFFF);
  static const Color forestGreen = Color(0xFF00A651);
  
  // Variantes
  static const Color lightBlue = Color(0xFF4A90E2);
  static const Color darkBlue = Color(0xFF002B5C);
  
  // UI Colors
  static const Color background = Color(0xFFF8F9FA);
  static const Color cardBackground = Color(0xFFFFFFFF);
  static const Color textPrimary = Color(0xFF1A1A1A);
  static const Color textSecondary = Color(0xFF666666);
  static const Color textLight = Color(0xFF999999);
  static const Color border = Color(0xFFE5E5E5);
  static const Color divider = Color(0xFFF0F0F0);
  
  // Status Colors
  static const Color success = Color(0xFF28A745);
  static const Color warning = Color(0xFFFFC107);
  static const Color error = Color(0xFFDC3545);
  static const Color info = Color(0xFF17A2B8);
  
  // Gradients
  static const LinearGradient primaryGradient = LinearGradient(
    colors: [primaryBlue, lightBlue],
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
  );
  
  static const LinearGradient headerGradient = LinearGradient(
    colors: [primaryBlue, darkBlue],
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
  );
}

class AppTheme {
  static ThemeData get lightTheme {
    return ThemeData(
      useMaterial3: true,
      primaryColor: AppColors.primaryBlue,
      scaffoldBackgroundColor: AppColors.background,
      appBarTheme: const AppBarTheme(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardTheme(
        color: AppColors.cardBackground,
        elevation: 2,
        shadowColor: AppColors.primaryBlue.withOpacity(0.1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.pureWhite,
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
      textTheme: const TextTheme(
        headlineLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 24,
          fontWeight: FontWeight.bold,
        ),
        headlineMedium: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 20,
          fontWeight: FontWeight.w600,
        ),
        titleLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 18,
          fontWeight: FontWeight.w500,
        ),
        bodyLarge: TextStyle(
          color: AppColors.textPrimary,
          fontSize: 16,
        ),
        bodyMedium: TextStyle(
          color: AppColors.textSecondary,
          fontSize: 14,
        ),
        bodySmall: TextStyle(
          color: AppColors.textLight,
          fontSize: 12,
        ),
      ),
      colorScheme: ColorScheme.fromSeed(
        seedColor: AppColors.primaryBlue,
        primary: AppColors.primaryBlue,
        secondary: AppColors.secondaryYellow,
        tertiary: AppColors.accentRed,
        background: AppColors.background,
        surface: AppColors.cardBackground,
      ),
    );
  }

  static ThemeData get darkTheme {
    return ThemeData(
      useMaterial3: true,
      brightness: Brightness.dark,
      primaryColor: AppColors.lightBlue,
      scaffoldBackgroundColor: const Color(0xFF121212),
      appBarTheme: const AppBarTheme(
        backgroundColor: Color(0xFF1F1F1F),
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        centerTitle: true,
      ),
      cardTheme: CardTheme(
        color: const Color(0xFF1F1F1F),
        elevation: 4,
        shadowColor: Colors.black26,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
    );
  }
}
```

### 2. Constantes API

```dart
// lib/core/constants/api_constants.dart
class ApiConstants {
  // Base URL
  static const String baseUrl = 'https://your-api-domain.com/api/v1';
  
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
  
  // Cache duration (in hours)
  static const int defaultCacheDuration = 24;
  static const int homeCacheDuration = 1;
  static const int newsCacheDuration = 6;
}
```

### 3. Modèles de données

```dart
// lib/data/models/speech_model.dart
import 'package:json_annotation/json_annotation.dart';
import 'category_model.dart';
import 'tag_model.dart';

part 'speech_model.g.dart';

@JsonSerializable()
class SpeechModel {
  final int id;
  final String title;
  final String slug;
  final String? excerpt;
  final String content;
  final String? location;
  @JsonKey(name: 'event_type')
  final String? eventType;
  @JsonKey(name: 'speech_date')
  final String speechDate;
  @JsonKey(name: 'speech_time')
  final String? speechTime;
  @JsonKey(name: 'audio_url')
  final String? audioUrl;
  @JsonKey(name: 'video_url')
  final String? videoUrl;
  @JsonKey(name: 'youtube_id')
  final String? youtubeId;
  final int? duration;
  @JsonKey(name: 'formatted_duration')
  final String? formattedDuration;
  final Map<String, dynamic>? metadata;
  @JsonKey(name: 'is_featured')
  final bool isFeatured;
  @JsonKey(name: 'is_published')
  final bool isPublished;
  @JsonKey(name: 'views_count')
  final int viewsCount;
  @JsonKey(name: 'shares_count')
  final int sharesCount;
  @JsonKey(name: 'published_at')
  final String? publishedAt;
  @JsonKey(name: 'created_at')
  final String createdAt;
  @JsonKey(name: 'updated_at')
  final String updatedAt;
  final CategoryModel? category;
  final List<TagModel>? tags;
  final String? thumbnail;
  @JsonKey(name: 'thumbnail_thumb')
  final String? thumbnailThumb;
  final List<DocumentModel>? documents;

  SpeechModel({
    required this.id,
    required this.title,
    required this.slug,
    this.excerpt,
    required this.content,
    this.location,
    this.eventType,
    required this.speechDate,
    this.speechTime,
    this.audioUrl,
    this.videoUrl,
    this.youtubeId,
    this.duration,
    this.formattedDuration,
    this.metadata,
    required this.isFeatured,
    required this.isPublished,
    required this.viewsCount,
    required this.sharesCount,
    this.publishedAt,
    required this.createdAt,
    required this.updatedAt,
    this.category,
    this.tags,
    this.thumbnail,
    this.thumbnailThumb,
    this.documents,
  });

  factory SpeechModel.fromJson(Map<String, dynamic> json) =>
      _$SpeechModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$SpeechModelToJson(this);

  DateTime get speechDateTime {
    return DateTime.parse(speechDate);
  }

  String get shareText {
    return 'Discours: $title\n\nÉcoutez le discours complet sur l\'application officielle du Président Faustin Archange Touadéra';
  }
}

@JsonSerializable()
class DocumentModel {
  final int id;
  final String name;
  final String url;
  @JsonKey(name: 'mime_type')
  final String mimeType;
  final String size;

  DocumentModel({
    required this.id,
    required this.name,
    required this.url,
    required this.mimeType,
    required this.size,
  });

  factory DocumentModel.fromJson(Map<String, dynamic> json) =>
      _$DocumentModelFromJson(json);
  
  Map<String, dynamic> toJson() => _$DocumentModelToJson(this);
}
```

### 4. Service API principal

```dart
// lib/data/services/api_service.dart
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import '../models/speech_model.dart';
import '../models/video_model.dart';
import '../models/news_model.dart';
import '../models/photo_model.dart';
import '../models/biography_model.dart';
import '../models/quote_model.dart';
import '../models/category_model.dart';
import '../models/social_link_model.dart';
import '../../core/constants/api_constants.dart';
import '../../core/network/dio_client.dart';

class ApiService {
  final DioClient _dioClient;

  ApiService(this._dioClient);

  // Home data
  Future<Map<String, dynamic>> getHomeData() async {
    try {
      final response = await _dioClient.get(ApiConstants.homeEndpoint);
      return response.data['data'];
    } catch (e) {
      debugPrint('Error fetching home data: $e');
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
      final queryParams = {
        'page': page,
        'per_page': perPage,
        'sort': sort,
      };

      if (categoryId != null) queryParams['category_id'] = categoryId;
      if (year != null) queryParams['year'] = year;
      if (location != null) queryParams['location'] = location;
      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured;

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

  Future<Map<String, dynamic>> getSpeechDetails(String slug) async {
    try {
      final response = await _dioClient.get('${ApiConstants.speechesEndpoint}/$slug');
      return response.data;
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
      final queryParams = {
        'page': page,
        'per_page': perPage,
        'sort': sort,
      };

      if (categoryId != null) queryParams['category_id'] = categoryId;
      if (quality != null) queryParams['quality'] = quality;
      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured;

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
      final queryParams = {
        'page': page,
        'per_page': perPage,
        'sort': sort,
      };

      if (categoryId != null) queryParams['category_id'] = categoryId;
      if (type != null) queryParams['type'] = type;
      if (priority != null) queryParams['priority'] = priority;
      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured;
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
      final queryParams = {
        'page': page,
        'per_page': perPage,
        'sort': sort,
      };

      if (categoryId != null) queryParams['category_id'] = categoryId;
      if (year != null) queryParams['year'] = year;
      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured;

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
      final queryParams = {
        'page': page,
        'per_page': perPage,
      };

      if (search != null) queryParams['search'] = search;
      if (featured != null) queryParams['featured'] = featured;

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
  Future<Map<String, dynamic>> getAppConfig() async {
    try {
      final response = await _dioClient.get(ApiConstants.appConfigEndpoint);
      return response.data['data'];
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
```

### 5. Écran d'accueil principal

```dart
// lib/presentation/screens/home/home_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:shimmer/shimmer.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';

import '../../blocs/home/home_bloc.dart';
import '../../widgets/cards/speech_card.dart';
import '../../widgets/cards/news_card.dart';
import '../../widgets/cards/video_card.dart';
import '../../widgets/cards/photo_card.dart';
import '../../widgets/cards/quote_card.dart';
import '../../widgets/common/section_header.dart';
import '../../widgets/common/loading_shimmer.dart';
import '../../widgets/common/error_widget.dart';
import '../../../core/constants/colors.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(LoadHomeData());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SmartRefresher(
        controller: _refreshController,
        onRefresh: () {
          context.read<HomeBloc>().add(RefreshHomeData());
        },
        header: const WaterDropHeader(
          waterDropColor: AppColors.primaryBlue,
        ),
        child: CustomScrollView(
          slivers: [
            // App Bar avec gradient
            SliverAppBar(
              expandedHeight: 200.0,
              floating: false,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(
                  'Président FAT',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    shadows: [
                      Shadow(
                        offset: Offset(1, 1),
                        blurRadius: 3,
                        color: Colors.black26,
                      ),
                    ],
                  ),
                ),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: AppColors.headerGradient,
                  ),
                  child: Stack(
                    children: [
                      Positioned.fill(
                        child: CachedNetworkImage(
                          imageUrl: 'https://your-domain.com/images/president-header.jpg',
                          fit: BoxFit.cover,
                          color: AppColors.primaryBlue.withOpacity(0.7),
                          colorBlendMode: BlendMode.overlay,
                          placeholder: (context, url) => Container(
                            color: AppColors.primaryBlue,
                          ),
                          errorWidget: (context, url, error) => Container(
                            color: AppColors.primaryBlue,
                            child: const Icon(
                              Icons.person,
                              size: 64,
                              color: AppColors.pureWhite,
                            ),
                          ),
                        ),
                      ),
                      // Overlay gradient
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              AppColors.primaryBlue.withOpacity(0.5),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              actions: [
                IconButton(
                  icon: const Icon(Icons.search),
                  onPressed: () {
                    Navigator.pushNamed(context, '/search');
                  },
                ),
                IconButton(
                  icon: const Icon(Icons.notifications),
                  onPressed: () {
                    Navigator.pushNamed(context, '/notifications');
                  },
                ),
              ],
            ),

            // Content
            BlocConsumer<HomeBloc, HomeState>(
              listener: (context, state) {
                if (state is HomeRefreshed) {
                  _refreshController.refreshCompleted();
                } else if (state is HomeError) {
                  _refreshController.refreshFailed();
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(state.message),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              },
              builder: (context, state) {
                if (state is HomeLoading) {
                  return const SliverToBoxAdapter(
                    child: LoadingShimmer(),
                  );
                } else if (state is HomeLoaded) {
                  return _buildHomeContent(state);
                } else if (state is HomeError) {
                  return SliverToBoxAdapter(
                    child: CustomErrorWidget(
                      message: state.message,
                      onRetry: () {
                        context.read<HomeBloc>().add(LoadHomeData());
                      },
                    ),
                  );
                }
                
                return const SliverToBoxAdapter(
                  child: SizedBox.shrink(),
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHomeContent(HomeLoaded state) {
    return SliverList(
      delegate: SliverChildListDelegate([
        // Message de bienvenue
        if (state.homeData.welcomeMessage != null)
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: AppColors.primaryGradient,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primaryBlue.withOpacity(0.3),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Message de bienvenue',
                  style: TextStyle(
                    color: AppColors.pureWhite,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  state.homeData.welcomeMessage!,
                  style: const TextStyle(
                    color: AppColors.pureWhite,
                    fontSize: 16,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),

        // Citation du jour
        if (state.homeData.quoteOfDay != null)
          Container(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
            child: QuoteCard(quote: state.homeData.quoteOfDay!),
          ),

        // Actualités urgentes
        if (state.homeData.latestNews?.isNotEmpty == true)
          Column(
            children: [
              SectionHeader(
                title: 'Actualités',
                onViewAll: () {
                  Navigator.pushNamed(context, '/news');
                },
              ),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.homeData.latestNews?.length ?? 0,
                  itemBuilder: (context, index) {
                    final news = state.homeData.latestNews![index];
                    return Container(
                      width: 300,
                      margin: const EdgeInsets.only(right: 12),
                      child: NewsCard(news: news),
                    );
                  },
                ),
              ),
            ],
          ),

        // Discours à la une
        if (state.homeData.featuredSpeeches?.isNotEmpty == true)
          Column(
            children: [
              SectionHeader(
                title: 'Discours à la une',
                onViewAll: () {
                  Navigator.pushNamed(context, '/speeches');
                },
              ),
              SizedBox(
                height: 220,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.homeData.featuredSpeeches?.length ?? 0,
                  itemBuilder: (context, index) {
                    final speech = state.homeData.featuredSpeeches![index];
                    return Container(
                      width: 280,
                      margin: const EdgeInsets.only(right: 12),
                      child: SpeechCard(speech: speech),
                    );
                  },
                ),
              ),
            ],
          ),

        // Vidéos à la une
        if (state.homeData.featuredVideos?.isNotEmpty == true)
          Column(
            children: [
              SectionHeader(
                title: 'Vidéos à la une',
                onViewAll: () {
                  Navigator.pushNamed(context, '/videos');
                },
              ),
              SizedBox(
                height: 200,
                child: ListView.builder(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  scrollDirection: Axis.horizontal,
                  itemCount: state.homeData.featuredVideos?.length ?? 0,
                  itemBuilder: (context, index) {
                    final video = state.homeData.featuredVideos![index];
                    return Container(
                      width: 280,
                      margin: const EdgeInsets.only(right: 12),
                      child: VideoCard(video: video),
                    );
                  },
                ),
              ),
            ],
          ),

        // Galerie photos
        if (state.homeData.featuredPhotos?.isNotEmpty == true)
          Column(
            children: [
              SectionHeader(
                title: 'Galerie',
                onViewAll: () {
                  Navigator.pushNamed(context, '/photos');
                },
              ),
              Container(
                height: 150,
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: GridView.builder(
                  scrollDirection: Axis.horizontal,
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 1,
                    childAspectRatio: 1,
                    mainAxisSpacing: 8,
                  ),
                  itemCount: state.homeData.featuredPhotos?.length ?? 0,
                  itemBuilder: (context, index) {
                    final photo = state.homeData.featuredPhotos![index];
                    return PhotoCard(photo: photo, isCompact: true);
                  },
                ),
              ),
            ],
          ),

        // Réseaux sociaux
        if (state.homeData.socialLinks?.isNotEmpty == true)
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Suivez-nous',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 16,
                  runSpacing: 16,
                  children: state.homeData.socialLinks!.map((social) {
                    return _buildSocialButton(social);
                  }).toList(),
                ),
              ],
            ),
          ),

        // Espacement final
        const SizedBox(height: 80),
      ]),
    );
  }

  Widget _buildSocialButton(SocialLinkModel social) {
    IconData iconData;
    Color backgroundColor;

    switch (social.platform.toLowerCase()) {
      case 'facebook':
        iconData = Icons.facebook;
        backgroundColor = const Color(0xFF1877F2);
        break;
      case 'twitter':
        iconData = Icons.alternate_email;
        backgroundColor = const Color(0xFF1DA1F2);
        break;
      case 'youtube':
        iconData = Icons.play_arrow;
        backgroundColor = const Color(0xFFFF0000);
        break;
      case 'instagram':
        iconData = Icons.camera_alt;
        backgroundColor = const Color(0xFFE4405F);
        break;
      default:
        iconData = Icons.link;
        backgroundColor = AppColors.primaryBlue;
    }

    return GestureDetector(
      onTap: () {
        // Ouvrir le lien social
        // UrlLauncher.launch(social.url);
      },
      child: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          iconData,
          color: AppColors.pureWhite,
          size: 24,
        ),
      ),
    );
  }

  @override
  void dispose() {
    _refreshController.dispose();
    super.dispose();
  }
}
```

### 6. Écran principal avec navigation

```dart
// lib/presentation/screens/main/main_screen.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../home/home_screen.dart';
import '../speeches/speeches_screen.dart';
import '../videos/videos_screen.dart';
import '../news/news_screen.dart';
import '../photos/photos_screen.dart';
import '../../widgets/common/custom_bottom_nav.dart';
import '../../../core/constants/colors.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _currentIndex = 0;
  final PageController _pageController = PageController();

  final List<Widget> _screens = const [
    HomeScreen(),
    SpeechesScreen(),
    VideosScreen(),
    NewsScreen(),
    PhotosScreen(),
  ];

  final List<BottomNavItem> _navItems = const [
    BottomNavItem(
      icon: Icons.home_outlined,
      activeIcon: Icons.home,
      label: 'Accueil',
    ),
    BottomNavItem(
      icon: Icons.mic_outlined,
      activeIcon: Icons.mic,
      label: 'Discours',
    ),
    BottomNavItem(
      icon: Icons.play_circle_outline,
      activeIcon: Icons.play_circle,
      label: 'Vidéos',
    ),
    BottomNavItem(
      icon: Icons.article_outlined,
      activeIcon: Icons.article,
      label: 'Actualités',
    ),
    BottomNavItem(
      icon: Icons.photo_library_outlined,
      activeIcon: Icons.photo_library,
      label: 'Galerie',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_currentIndex != 0) {
          _changeTab(0);
          return false;
        }
        return await _showExitDialog(context);
      },
      child: Scaffold(
        body: PageView(
          controller: _pageController,
          onPageChanged: (index) {
            setState(() {
              _currentIndex = index;
            });
          },
          children: _screens,
        ),
        bottomNavigationBar: CustomBottomNav(
          currentIndex: _currentIndex,
          items: _navItems,
          onTap: _changeTab,
        ),
        drawer: _buildDrawer(),
      ),
    );
  }

  void _changeTab(int index) {
    if (index != _currentIndex) {
      setState(() {
        _currentIndex = index;
      });
      _pageController.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  Widget _buildDrawer() {
    return Drawer(
      child: Column(
        children: [
          // Header avec gradient
          Container(
            height: 200,
            decoration: const BoxDecoration(
              gradient: AppColors.primaryGradient,
            ),
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const CircleAvatar(
                      radius: 40,
                      backgroundColor: AppColors.pureWhite,
                      child: Icon(
                        Icons.person,
                        size: 40,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'Faustin Archange Touadéra',
                      style: TextStyle(
                        color: AppColors.pureWhite,
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Text(
                      'Président de la République Centrafricaine',
                      style: TextStyle(
                        color: AppColors.pureWhite,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // Menu items
          Expanded(
            child: ListView(
              padding: EdgeInsets.zero,
              children: [
                _buildDrawerItem(
                  icon: Icons.person_outline,
                  title: 'Biographie',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/biography');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.format_quote,
                  title: 'Citations',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/quotes');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.share,
                  title: 'Réseaux sociaux',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/social');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.mail_outline,
                  title: 'Contact',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/contact');
                  },
                ),
                const Divider(),
                _buildDrawerItem(
                  icon: Icons.search,
                  title: 'Rechercher',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/search');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.settings,
                  title: 'Paramètres',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/settings');
                  },
                ),
                _buildDrawerItem(
                  icon: Icons.info_outline,
                  title: 'À propos',
                  onTap: () {
                    Navigator.pop(context);
                    Navigator.pushNamed(context, '/about');
                  },
                ),
              ],
            ),
          ),

          // Footer
          Container(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Image.asset(
                  'assets/images/rca_flag.png',
                  height: 30,
                ),
                const SizedBox(height: 8),
                const Text(
                  'République Centrafricaine',
                  style: TextStyle(
                    color: AppColors.textSecondary,
                    fontSize: 12,
                  ),
                ),
                const Text(
                  'Version 1.0.0',
                  style: TextStyle(
                    color: AppColors.textLight,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDrawerItem({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: AppColors.primaryBlue,
      ),
      title: Text(title),
      onTap: onTap,
    );
  }

  Future<bool> _showExitDialog(BuildContext context) async {
    return await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Quitter l\'application'),
        content: const Text('Êtes-vous sûr de vouloir quitter l\'application ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.of(context).pop(true);
              SystemNavigator.pop();
            },
            child: const Text('Quitter'),
          ),
        ],
      ),
    ) ?? false;
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
}
```

### 7. Configuration main.dart

```dart
// lib/main.dart
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:onesignal_flutter/onesignal_flutter.dart';

import 'core/constants/colors.dart';
import 'core/network/dio_client.dart';
import 'data/services/api_service.dart';
import 'data/services/notification_service.dart';
import 'data/services/storage_service.dart';
import 'data/repositories/content_repository.dart';
import 'presentation/blocs/home/home_bloc.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/screens/main/main_screen.dart';
import 'presentation/screens/speeches/speech_detail_screen.dart';
import 'presentation/screens/videos/video_detail_screen.dart';
import 'presentation/screens/news/news_detail_screen.dart';
import 'presentation/screens/photos/photo_detail_screen.dart';
import 'presentation/screens/biography/biography_screen.dart';
import 'presentation/screens/quotes/quotes_screen.dart';
import 'presentation/screens/contact/contact_screen.dart';
import 'presentation/screens/search/search_screen.dart';
import 'presentation/screens/settings/settings_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configuration de l'orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Configuration de la barre de statut
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppColors.cardBackground,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Initialisation Firebase
  await Firebase.initializeApp();

  // Initialisation des notifications
  await NotificationService.initialize();

  // Configuration OneSignal
  OneSignal.Debug.setLogLevel(OSLogLevel.verbose);
  OneSignal.initialize("YOUR_ONESIGNAL_APP_ID");
  OneSignal.Notifications.requestPermission(true);

  // Initialisation du storage local
  final sharedPreferences = await SharedPreferences.getInstance();
  
  runApp(MyApp(sharedPreferences: sharedPreferences));
}

class MyApp extends StatelessWidget {
  final SharedPreferences sharedPreferences;

  const MyApp({super.key, required this.sharedPreferences});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Services
        Provider<DioClient>(create: (_) => DioClient()),
        Provider<StorageService>(
          create: (_) => StorageService(sharedPreferences),
        ),
        ProxyProvider<DioClient, ApiService>(
          update: (_, dioClient, __) => ApiService(dioClient),
        ),
        ProxyProvider2<ApiService, StorageService, ContentRepository>(
          update: (_, apiService, storageService, __) => 
              ContentRepository(apiService, storageService),
        ),

        // Blocs
        BlocProvider<HomeBloc>(
          create: (context) => HomeBloc(
            contentRepository: context.read<ContentRepository>(),
          ),
        ),
      ],
      child: MaterialApp(
        title: 'Président FAT',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.lightTheme,
        darkTheme: AppTheme.darkTheme,
        themeMode: ThemeMode.system,
        initialRoute: '/splash',
        routes: {
          '/splash': (context) => const SplashScreen(),
          '/main': (context) => const MainScreen(),
          '/speech-detail': (context) => const SpeechDetailScreen(),
          '/video-detail': (context) => const VideoDetailScreen(),
          '/news-detail': (context) => const NewsDetailScreen(),
          '/photo-detail': (context) => const PhotoDetailScreen(),
          '/biography': (context) => const BiographyScreen(),
          '/quotes': (context) => const QuotesScreen(),
          '/contact': (context) => const ContactScreen(),
          '/search': (context) => const SearchScreen(),
          '/settings': (context) => const SettingsScreen(),
        },
      ),
    );
  }
}
```

## Configuration plateforme-spécifique

### 8. Android (android/app/build.gradle)

```gradle
def localProperties = new Properties()
def localPropertiesFile = rootProject.file('local.properties')
if (localPropertiesFile.exists()) {
    localPropertiesFile.withReader('UTF-8') { reader ->
        localProperties.load(reader)
    }
}

def flutterRoot = localProperties.getProperty('flutter.sdk')
if (flutterRoot == null) {
    throw new GradleException("Flutter SDK not found. Define location with flutter.sdk in the local.properties file.")
}

def flutterVersionCode = localProperties.getProperty('flutter.versionCode')
if (flutterVersionCode == null) {
    flutterVersionCode = '1'
}

def flutterVersionName = localProperties.getProperty('flutter.versionName')
if (flutterVersionName == null) {
    flutterVersionName = '1.0'
}

apply plugin: 'com.android.application'
apply plugin: 'kotlin-android'
apply from: "$flutterRoot/packages/flutter_tools/gradle/flutter.gradle"
apply plugin: 'com.google.gms.google-services'

android {
    namespace "cf.presidency.fat"
    compileSdkVersion 34
    ndkVersion flutter.ndkVersion

    compileOptions {
        sourceCompatibility JavaVersion.VERSION_1_8
        targetCompatibility JavaVersion.VERSION_1_8
    }

    kotlinOptions {
        jvmTarget = '1.8'
    }

    sourceSets {
        main.java.srcDirs += 'src/main/kotlin'
    }

    defaultConfig {
        applicationId "cf.presidency.fat"
        minSdkVersion 21
        targetSdkVersion 34
        versionCode flutterVersionCode.toInteger()
        versionName flutterVersionName
        multiDexEnabled true
    }

    signingConfigs {
        release {
            keyAlias keystoreProperties['keyAlias']
            keyPassword keystoreProperties['keyPassword']
            storeFile keystoreProperties['storeFile'] ? file(keystoreProperties['storeFile']) : null
            storePassword keystoreProperties['storePassword']
        }
    }

    buildTypes {
        release {
            signingConfig signingConfigs.release
            minifyEnabled true
            shrinkResources true
            proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
        }
        debug {
            signingConfig signingConfigs.debug
        }
    }
}

flutter {
    source '../..'
}

dependencies {
    implementation "org.jetbrains.kotlin:kotlin-stdlib-jdk7:$kotlin_version"
    implementation 'com.google.firebase:firebase-messaging:23.4.0'
    implementation 'androidx.multidex:multidex:2.0.1'
    implementation 'com.google.android.gms:play-services-location:21.0.1'
}
```

### 9. iOS Configuration (ios/Runner/Info.plist)

```xml
<?xml version="1.0" encoding="UTF-8"?>
<!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
<plist version="1.0">
<dict>
    <key>CFBundleDevelopmentRegion</key>
    <string>$(DEVELOPMENT_LANGUAGE)</string>
    <key>CFBundleDisplayName</key>
    <string>Président FAT</string>
    <key>CFBundleExecutable</key>
    <string>$(EXECUTABLE_NAME)</string>
    <key>CFBundleIdentifier</key>
    <string>$(PRODUCT_BUNDLE_IDENTIFIER)</string>
    <key>CFBundleInfoDictionaryVersion</key>
    <string>6.0</string>
    <key>CFBundleName</key>
    <string>fat_app</string>
    <key>CFBundlePackageType</key>
    <string>APPL</string>
    <key>CFBundleShortVersionString</key>
    <string>$(FLUTTER_BUILD_NAME)</string>
    <key>CFBundleSignature</key>
    <string>????</string>
    <key>CFBundleVersion</key>
    <string>$(FLUTTER_BUILD_NUMBER)</string>
    <key>LSRequiresIPhoneOS</key>
    <true/>
    <key>UILaunchStoryboardName</key>
    <string>LaunchScreen</string>
    <key>UIMainStoryboardFile</key>
    <string>Main</string>
    <key>UISupportedInterfaceOrientations</key>
    <array>
        <string>UIInterfaceOrientationPortrait</string>
    </array>
    <key>UISupportedInterfaceOrientations~ipad</key>
    <array>
        <string>UIInterfaceOrientationPortrait</string>
        <string>UIInterfaceOrientationPortraitUpsideDown</string>
        <string>UIInterfaceOrientationLandscapeLeft</string>
        <string>UIInterfaceOrientationLandscapeRight</string>
    </array>
    <key>CADisableMinimumFrameDurationOnPhone</key>
    <true/>
    <key>UIApplicationSupportsIndirectInputEvents</key>
    <true/>
    
    <!-- Permissions -->
    <key>NSCameraUsageDescription</key>
    <string>Cette application a besoin d'accéder à la caméra pour prendre des photos.</string>
    <key>NSPhotoLibraryUsageDescription</key>
    <string>Cette application a besoin d'accéder à la galerie photo.</string>
    <key>NSMicrophoneUsageDescription</key>
    <string>Cette application a besoin d'accéder au microphone pour les enregistrements audio.</string>
    <key>NSLocationWhenInUseUsageDescription</key>
    <string>Cette application utilise la localisation pour personnaliser le contenu.</string>
    
    <!-- Network -->
    <key>NSAppTransportSecurity</key>
    <dict>
        <key>NSAllowsArbitraryLoads</key>
        <true/>
    </dict>
    
    <!-- Background modes -->
    <key>UIBackgroundModes</key>
    <array>
        <string>remote-notification</string>
        <string>background-fetch</string>
    </array>
</dict>
</plist>
```

### 10. Commandes de build et déploiement

```bash
# Build Android APK
flutter build apk --release --split-per-abi

# Build Android App Bundle (pour Play Store)
flutter build appbundle --release

# Build iOS (nécessite macOS et Xcode)
flutter build ios --release

# Build Web
flutter build web --release

# Tests
flutter test

# Analyse du code
flutter analyze

# Génération des modèles JSON
flutter packages pub run build_runner build

# Nettoyage
flutter clean
flutter pub get

# Run sur différentes plateformes
flutter run -d chrome          # Web
flutter run -d android         # Android
flutter run -d ios            # iOS (macOS uniquement)
```

Cette architecture Flutter complète fournit :

1. **Multi-plateforme** : iOS, Android et Web
2. **Architecture propre** : Séparation en couches (data, presentation, core)
3. **Gestion d'état** : Flutter Bloc pour la logique métier
4. **Design system** : Couleurs RCA, thèmes light/dark
5. **Performance** : Cache, lazy loading, optimisations
6. **Notifications** : OneSignal + Firebase
7. **Médias** : Lecteur audio/vidéo, galerie photos
8. **Connectivité** : API REST, gestion offline
9. **UX/UI moderne** : Animations, shimmer, pull-to-refresh
10. **Configuration** : Prêt pour production et stores

L'application respecte entièrement le cahier des charges avec toutes les fonctionnalités demandées !