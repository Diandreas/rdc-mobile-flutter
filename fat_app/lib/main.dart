import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fat_app/l10n/app_localizations.dart';
import 'package:fat_app/data/services/language_service.dart';
import 'package:fat_app/presentation/blocs/language/language_bloc.dart';
import 'package:fat_app/presentation/blocs/language/language_event.dart';
import 'package:fat_app/presentation/blocs/language/language_state.dart';
import 'package:intl/intl.dart';

import 'core/constants/colors.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'core/services/connectivity_service.dart';
import 'presentation/widgets/common/offline_banner.dart';
import 'data/services/ticker_service.dart';
import 'data/services/api_service.dart';
import 'data/services/cache_service.dart';
import 'data/services/storage_service.dart';
import 'data/services/notification_service.dart';
import 'data/repositories/content_repository.dart';
import 'data/models/speech_model.dart';
import 'data/models/news_model.dart';
import 'data/models/photo_model.dart';
import 'presentation/screens/settings/settings_screen.dart';
import 'presentation/blocs/home/home_bloc.dart';
import 'presentation/blocs/speeches/speeches_bloc.dart';
import 'presentation/blocs/speeches/speech_detail_bloc.dart';
import 'presentation/blocs/quotes/quotes_bloc.dart';
import 'presentation/screens/news/news_detail_screen.dart';
import 'presentation/blocs/acts/presidential_acts_bloc.dart';
import 'presentation/blocs/theme/theme_bloc.dart';
import 'core/widgets/async_theme_bloc_provider.dart';
import 'presentation/blocs/news/news_bloc.dart';
import 'presentation/blocs/news/news_detail_bloc.dart';
import 'presentation/blocs/videos/videos_bloc.dart';
import 'presentation/blocs/photos/photos_bloc.dart';
import 'presentation/blocs/photo_detail/photo_detail_bloc.dart';
import 'presentation/blocs/rca_info/rca_info_bloc.dart';
import 'presentation/blocs/publications/publications_bloc.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/screens/publications/publications_screen.dart';
import 'presentation/screens/main/main_screen.dart';
import 'presentation/screens/biography/biography_screen.dart';
import 'presentation/screens/contact/contact_screen.dart';
import 'presentation/screens/speeches/speeches_home_screen.dart';
import 'presentation/screens/speeches/speeches_list_screen.dart';
import 'presentation/screens/speeches/speech_detail_screen.dart';
import 'presentation/screens/gallery/gallery_screen.dart';
import 'presentation/screens/photos/photo_detail_screen.dart';
import 'presentation/screens/quotes/quotes_screen.dart';
import 'presentation/screens/videos/videos_screen.dart';
import 'presentation/screens/news/news_screen.dart';
import 'presentation/screens/photos/photos_screen.dart';
import 'presentation/screens/rca_info/rca_info_screen.dart';
import 'presentation/screens/api_test/api_test_screen.dart';
import 'presentation/screens/international_news/international_news_screen.dart';
import 'presentation/screens/acts/presidential_acts_screen.dart';
import 'data/repositories/presidential_acts_repository.dart';
import 'l10n/app_localizations.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Configuration pour éviter les erreurs de mouse tracker sur Flutter Web
  if (kIsWeb) {
    // Désactiver les erreurs de mouse tracker en mode debug
    FlutterError.onError = (FlutterErrorDetails details) {
      if (details.exception.toString().contains('mouse_tracker')) {
        return; // Ignorer les erreurs de mouse tracker
      }
      FlutterError.presentError(details);
    };
  }
  
  // Configuration de l'orientation
  await SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // Configuration de l'affichage de bord à bord
  await SystemChrome.setEnabledSystemUIMode(
    SystemUiMode.edgeToEdge,
    overlays: [
      SystemUiOverlay.top,    // Affiche la barre de statut
      SystemUiOverlay.bottom, // Affiche la barre de navigation
    ],
  );

  // Configuration du style de l'interface système
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: Colors.transparent,
      systemNavigationBarDividerColor: Colors.transparent,
      systemNavigationBarIconBrightness: Brightness.dark,
    ),
  );

  // Désactive la mise en évidence de la barre de navigation
  SystemChrome.setSystemUIChangeCallback((systemOverlaysAreVisible) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.transparent,
        systemNavigationBarDividerColor: Colors.transparent,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
    );
    return Future.value(); // Retourne un Future<void> résolu
  });

  // Initialisation du storage local
  final sharedPreferences = await SharedPreferences.getInstance();
  final navigatorKey = GlobalKey<NavigatorState>();

  NotificationService.setNavigatorKey(navigatorKey);
  await NotificationService.initialize(
    enableNotifications: StorageService(sharedPreferences).areNotificationsEnabled(),
  );

  runApp(MyApp(sharedPreferences: sharedPreferences, navigatorKey: navigatorKey));
}

class MyApp extends StatelessWidget {
  final SharedPreferences sharedPreferences;
  final GlobalKey<NavigatorState> navigatorKey;

  const MyApp({
    super.key,
    required this.sharedPreferences,
    required this.navigatorKey,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // Services
        Provider<DioClient>(create: (_) => DioClient()),
        Provider<StorageService>(
          create: (_) => StorageService(sharedPreferences),
        ),
        Provider<NetworkInfo>(
          create: (_) => NetworkInfoImpl(Connectivity()),
        ),
        ChangeNotifierProvider<ConnectivityService>(
          create: (_) => ConnectivityService(Connectivity()),
        ),
        Provider<LanguageService>(
          create: (_) => LanguageService(sharedPreferences),
        ),
        ProxyProvider<StorageService, CacheService>(
          update: (_, storageService, __) => CacheService(storageService),
        ),
        ProxyProvider<DioClient, ApiService>(
          update: (context, dioClient, __) => ApiService(dioClient.dio),
        ),
        ProxyProvider2<ApiService, NetworkInfo, PresidentialActsRepository>(
          update: (context, apiService, networkInfo, __) => PresidentialActsRepository(
            apiService: apiService,
            networkInfo: networkInfo,
          ),
        ),
        ProxyProvider3<ApiService, CacheService, NetworkInfo, ContentRepository>(
          update: (_, apiService, cacheService, networkInfo, __) =>
              ContentRepository(
                apiService: apiService,
                cacheService: cacheService,
                networkInfo: networkInfo,
              ),
        ),
        // TickerService doit être APRÈS ContentRepository dont il dépend
        ChangeNotifierProxyProvider<ContentRepository, TickerService>(
          create: (context) => TickerService(context.read<ContentRepository>()),
          update: (_, repo, previous) => previous ?? TickerService(repo),
        ),

        // Blocs
        BlocProvider<LanguageBloc>(
          create: (context) => LanguageBloc(
            languageService: context.read<LanguageService>(),
          )..add(LoadLanguageEvent()),
        ),
        BlocProvider<HomeBloc>(
          create: (context) => HomeBloc(
            contentRepository: context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<PresidentialActsBloc>(
          create: (context) => PresidentialActsBloc(
            repository: context.read<PresidentialActsRepository>(),
          ),
        ),

        BlocProvider<SpeechesBloc>(
          create: (context) => SpeechesBloc(
            contentRepository: context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<SpeechDetailBloc>(
          create: (context) => SpeechDetailBloc(
            contentRepository: context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<QuotesBloc>(
          create: (context) => QuotesBloc(
            context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<NewsBloc>(
          create: (context) => NewsBloc(
            context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<NewsDetailBloc>(
          create: (context) => NewsDetailBloc(
            context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<VideosBloc>(
          create: (context) => VideosBloc(
            context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<PhotosBloc>(
          create: (context) => PhotosBloc(
            context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<PhotoDetailBloc>(
          create: (context) => PhotoDetailBloc(
            context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<RcaInfoBloc>(
          create: (context) => RcaInfoBloc(
            contentRepository: context.read<ContentRepository>(),
          ),
        ),
        BlocProvider<PublicationsBloc>(
          create: (context) => PublicationsBloc(
            contentRepository: context.read<ContentRepository>(),
          ),
        ),
      ],
      child: BlocBuilder<LanguageBloc, LanguageState>(
        builder: (context, languageState) {
          return AsyncThemeBlocProvider(
            child: Builder(
              builder: (context) => MaterialApp(
                title: 'Président FAT',
                debugShowCheckedModeBanner: false,
                navigatorKey: navigatorKey,
                builder: (context, child) => OfflineBanner(child: child ?? const SizedBox.shrink()),
                theme: AppTheme.lightTheme,
                darkTheme: AppTheme.darkTheme,
                themeMode: ThemeMode.system,
                locale: languageState is LanguageLoaded ? languageState.locale : const Locale('fr'),
                localizationsDelegates: const [
                  AppLocalizations.delegate,
                  GlobalMaterialLocalizations.delegate,
                  GlobalWidgetsLocalizations.delegate,
                  GlobalCupertinoLocalizations.delegate,
                ],
                supportedLocales: const [
                  Locale('fr', ''), // Français
                  Locale('en', ''), // Anglais
                ],
                localeResolutionCallback: (locale, supportedLocales) {
                  // Si la langue de l'appareil est supportée, on l'utilise
                  for (var supportedLocale in supportedLocales) {
                    if (supportedLocale.languageCode == locale?.languageCode) {
                      return supportedLocale;
                    }
                  }
                  // Sinon, on utilise le français par défaut
                  return const Locale('fr');
                },
                initialRoute: '/splash',
                routes: {
                  '/splash': (context) => const SplashScreen(),
                  '/main': (context) => const MainScreen(),
                  '/biography': (context) => const BiographyScreen(),
                  '/quotes': (context) => const QuotesScreen(),
                  '/speeches': (context) => const SpeechesHomeScreen(),
                  '/speeches-list': (context) => const SpeechesListScreen(),
                  '/speech-detail': (context) {
                    final speech = ModalRoute.of(context)!.settings.arguments as SpeechModel;
                    return SpeechDetailScreen(speech: speech);
                  },
                  '/contact': (context) => const ContactScreen(),
                  '/videos': (context) => const VideosScreen(),
                  '/news': (context) => const NewsScreen(),
                  '/photos': (context) => const PhotosScreen(),
                  '/photo-detail': (context) {
                    final photo = ModalRoute.of(context)!.settings.arguments as PhotoModel;
                    return BlocProvider.value(
                      value: context.read<PhotoDetailBloc>(),
                      child: PhotoDetailScreen(photo: photo),
                    );
                  },
                  '/contact': (context) => const ContactScreen(),
                  '/gallery': (context) => const GalleryScreen(),
                  '/search': (context) => const Scaffold(
                    body: Center(child: Text('Recherche - À implémenter')),
                  ),
                  '/settings': (context) => const SettingsScreen(),
                  '/about': (context) => const Scaffold(
                    body: Center(child: Text('À propos - À implémenter')),
                  ),
                  '/social': (context) => const Scaffold(
                    body: Center(child: Text('Réseaux sociaux - À implémenter')),
                  ),
                  '/rca-info': (context) => const RcaInfoScreen(),
                  '/international-news': (context) => const InternationalNewsScreen(),
                  '/api-test': (context) => const ApiTestScreen(),
                  '/acts': (context) => const PresidentialActsScreen(),
                  '/news-detail': (context) {
                    final news = ModalRoute.of(context)!.settings.arguments as NewsModel;
                    return NewsDetailScreen(news: news);
                  },
                  '/publications': (context) => const PublicationsScreen(),
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
