class AppConstants {
  // App Info
  static const String appName = 'Président FAT';
  static const String appVersion = '1.0.0';
  static const String presidentName = 'Faustin Archange TOUADERA';
  static const String presidentTitle = 'Président de la République Centrafricaine';
  static const String countryName = 'République Centrafricaine';
  
  // Pagination
  static const int defaultPageSize = 15;
  static const int photosPageSize = 20;
  static const int videosPageSize = 12;
  static const int newsPageSize = 10;
  static const int quotesPageSize = 10;
  
  // Storage Keys
  static const String themeKey = 'theme_mode';
  static const String languageKey = 'language_code';
  static const String notificationsKey = 'notifications_enabled';
  static const String firstLaunchKey = 'first_launch';
  static const String userPreferencesKey = 'user_preferences';
  
  // OneSignal
  static const String oneSignalAppId = 'YOUR_ONESIGNAL_APP_ID';

  // Firebase Cloud Messaging
  static const String fcmTopicPrefix = 'fat_';
  static const List<String> fcmTopics = [
    'all',       // topic général — reçoit toutes les notifications broadcast
    'speeches',
    'quotes',
    'news',
    'acts',
    'videos',
    'gallery',
  ];
  
  // Social Media
  static const String facebookUrl = 'https://facebook.com/PresidenceCentrafricaine';
  static const String twitterUrl = 'https://twitter.com/PresidenceCF';
  static const String youtubeUrl = 'https://youtube.com/@PresidenceCentrafricaine';
  static const String instagramUrl = 'https://instagram.com/presidencecf';
  
  // Contact Info
  static const String officialEmail = 'contact@presidence.cf';
  static const String officialPhone = '+236 XX XX XX XX';
  static const String officialAddress = 'Palais de la République, Bangui, RCA';
  
  // File Types
  static const List<String> supportedImageTypes = ['jpg', 'jpeg', 'png', 'webp'];
  static const List<String> supportedVideoTypes = ['mp4', 'mov', 'avi'];
  static const List<String> supportedAudioTypes = ['mp3', 'wav', 'aac'];
  static const List<String> supportedDocumentTypes = ['pdf', 'doc', 'docx'];
  
  // Limits
  static const int maxImageCacheSize = 100 * 1024 * 1024; // 100MB
  static const int maxVideoCacheSize = 500 * 1024 * 1024; // 500MB
  static const int maxContactMessageLength = 5000;
  static const int maxSearchQueryLength = 100;
  
  // Animation Durations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 300);
  static const Duration longAnimation = Duration(milliseconds: 500);
  
  // Date Formats
  static const String dateFormat = 'dd/MM/yyyy';
  static const String timeFormat = 'HH:mm';
  static const String dateTimeFormat = 'dd/MM/yyyy à HH:mm';
  static const String fullDateFormat = 'EEEE dd MMMM yyyy';
}
