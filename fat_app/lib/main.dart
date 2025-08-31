import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'core/constants/colors.dart';
import 'core/network/dio_client.dart';
import 'core/network/network_info.dart';
import 'data/services/api_service.dart';
import 'data/services/cache_service.dart';
import 'data/services/storage_service.dart';
import 'data/repositories/content_repository.dart';
import 'presentation/blocs/home/home_bloc.dart';
import 'presentation/screens/splash/splash_screen.dart';
import 'presentation/screens/main/main_screen.dart';
import 'presentation/screens/biography/biography_screen.dart';
import 'presentation/screens/contact/contact_screen.dart';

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
        Provider<NetworkInfo>(
          create: (_) => NetworkInfoImpl(Connectivity()),
        ),
        ProxyProvider<StorageService, CacheService>(
          update: (_, storageService, __) => CacheService(storageService),
        ),
        ProxyProvider<DioClient, ApiService>(
          update: (_, dioClient, __) => ApiService(dioClient),
        ),
        ProxyProvider3<ApiService, CacheService, NetworkInfo, ContentRepository>(
          update: (_, apiService, cacheService, networkInfo, __) => 
              ContentRepository(apiService, cacheService, networkInfo),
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
          '/biography': (context) => const BiographyScreen(),
          '/quotes': (context) => const Scaffold(
            body: Center(child: Text('Citations - À implémenter')),
          ),
          '/speeches': (context) => const Scaffold(
            body: Center(child: Text('Discours - À implémenter')),
          ),
          '/videos': (context) => const Scaffold(
            body: Center(child: Text('Vidéos - À implémenter')),
          ),
          '/news': (context) => const Scaffold(
            body: Center(child: Text('Actualités - À implémenter')),
          ),
          '/photos': (context) => const Scaffold(
            body: Center(child: Text('Photos - À implémenter')),
          ),
          '/contact': (context) => const ContactScreen(),
          '/search': (context) => const Scaffold(
            body: Center(child: Text('Recherche - À implémenter')),
          ),
          '/settings': (context) => const Scaffold(
            body: Center(child: Text('Paramètres - À implémenter')),
          ),
          '/about': (context) => const Scaffold(
            body: Center(child: Text('À propos - À implémenter')),
          ),
          '/social': (context) => const Scaffold(
            body: Center(child: Text('Réseaux sociaux - À implémenter')),
          ),
          '/rca-info': (context) => const Scaffold(
            body: Center(child: Text('Présentation RCA - À implémenter')),
          ),
        },
      ),
    );
  }
}
