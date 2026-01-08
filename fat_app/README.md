# Application Président FAT

Application mobile officielle du Président Faustin Archange Touadéra de la République Centrafricaine.

## Fonctionnalités

- **Page d'accueil** avec photo du président et menu principal
- **Biographie** du président
- **Discours et citations** 
- **Actualités récentes**
- **Galerie photos et vidéos**
- **Contact** avec formulaire de message
- **Recherche** dans le contenu
- **Réseaux sociaux** officiels
- **Notifications push**
- **Mode hors ligne** avec cache

## Architecture

L'application suit une architecture Clean avec:

- **Core**: Constantes, utilitaires, gestion réseau
- **Data**: Modèles, services API, repositories  
- **Presentation**: BLoCs, écrans, widgets

## Technologies

- **Flutter** 3.19.6+ pour le développement multi-plateforme
- **BLoC Pattern** pour la gestion d'état
- **Dio** pour les appels API
- **Cached Network Image** pour l'optimisation des images
- **Firebase** pour les notifications
- **OneSignal** pour les notifications push avancées

## Installation

1. Cloner le projet
2. Installer Flutter 3.19.6+
3. Exécuter `flutter pub get`
4. Générer les fichiers JSON: `dart run build_runner build`
5. Lancer l'app: `flutter run`

## Configuration

### API Backend
Modifier `lib/core/constants/api_constants.dart` avec votre URL d'API.

### Notifications push (Firebase Cloud Messaging)

1. Ajouter les fichiers Firebase :
   - `android/app/google-services.json`
   - `ios/Runner/GoogleService-Info.plist`
2. Activer les capacités Push Notifications et Background Modes (Remote notifications) dans Xcode.
3. Exécuter `flutterfire configure` si vous utilisez FlutterFire CLI.

L'app s'abonne automatiquement aux topics :
`fat_speeches`, `fat_quotes`, `fat_news`, `fat_acts`, `fat_videos`, `fat_gallery`.

### Couleurs
Les couleurs du drapeau centrafricain sont définies dans `lib/core/constants/colors.dart`.

### Notifications
Configurer OneSignal et Firebase dans `lib/core/constants/app_constants.dart`.

## Build

```bash
# Android APK
flutter build apk --release

# iOS (macOS requis)
flutter build ios --release

# Web
flutter build web --release
```

## Tests

```bash
flutter test
flutter analyze
```

## Structure du projet

```
lib/
├── core/
│   ├── constants/     # Couleurs, API, constantes app
│   ├── errors/        # Gestion d'erreurs
│   ├── network/       # Configuration réseau
│   ├── utils/         # Utilitaires
│   └── widgets/       # Widgets core
├── data/
│   ├── models/        # Modèles de données
│   ├── repositories/  # Repositories
│   └── services/      # Services API, cache, etc.
└── presentation/
    ├── blocs/         # BLoCs pour gestion d'état
    ├── screens/       # Écrans de l'app
    └── widgets/       # Widgets UI
```

## Développé pour

**Présidence de la République Centrafricaine**  
Application officielle du Président Faustin Archange Touadéra

---

🇨🇫 **République Centrafricaine** - Version 1.0.0
