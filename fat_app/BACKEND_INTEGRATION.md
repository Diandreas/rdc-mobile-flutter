# Intégration Backend Laravel

## Configuration de l'API

### 1. Modifier l'URL de base

Dans `lib/core/constants/api_constants.dart`, remplacez:

```dart
static const String baseUrl = 'https://votre-domaine.com/api/v1';
```

Par votre vraie URL Laravel, par exemple:
```dart
static const String baseUrl = 'https://presidency.cf/api/v1';
```

### 2. Endpoints disponibles

Selon le fichier `api.php` fourni, les endpoints suivants sont disponibles:

- `GET /test` - Test de l'API
- `POST /auth/login` - Connexion admin
- `GET /app/welcome` - Message de bienvenue
- `GET /categories` - Liste des catégories
- `GET /speeches` - Liste des discours
- `GET /news` - Liste des actualités  
- `GET /quotes` - Liste des citations
- `GET /social-links` - Liens des réseaux sociaux
- `POST /contact` - Envoi de message de contact

### 3. Structure de réponse attendue

Toutes les réponses de l'API Laravel suivent ce format:

```json
{
  "success": true,
  "data": { ... },
  "message": "...",
  "count": 10
}
```

### 4. Modèles Laravel requis

Assurez-vous d'avoir ces modèles dans votre backend Laravel:

- `Category` - Catégories de contenu
- `Speech` - Discours du président
- `News` - Actualités
- `Quote` - Citations
- `SocialLink` - Liens réseaux sociaux
- `ContactMessage` - Messages de contact

### 5. Test de l'API

Pour tester votre API depuis l'app:

1. Démarrez votre serveur Laravel
2. Modifiez `baseUrl` dans `api_constants.dart`
3. Lancez l'app Flutter: `flutter run`

### 6. Configuration CORS

Dans votre Laravel, assurez-vous d'avoir configuré CORS pour permettre les requêtes depuis l'app mobile:

```php
// config/cors.php
'paths' => ['api/*'],
'allowed_origins' => ['*'], // En production, spécifiez vos domaines
'allowed_methods' => ['*'],
'allowed_headers' => ['*'],
```

### 7. Gestion des erreurs

L'app Flutter gère automatiquement:

- Erreurs réseau (pas de connexion)
- Erreurs serveur (500, 404, etc.)
- Erreurs de validation (422)
- Cache automatique en mode hors ligne

### 8. Développement local

Pour tester en local:

```dart
// Utilisez cette URL pour l'émulateur Android
static const String baseUrl = 'http://10.0.2.2:8000/api/v1';

// Ou cette URL pour iOS Simulator
static const String baseUrl = 'http://localhost:8000/api/v1';
```

### 9. Authentification

L'app inclut la gestion de l'authentification pour les admins via:
- Token Bearer
- Gestion des rôles
- Session persistante

### 10. Déploiement

Avant le déploiement en production:

1. Mettre à jour `baseUrl` avec l'URL de production
2. Configurer les certificats SSL
3. Tester tous les endpoints
4. Configurer les notifications push
5. Générer les APK/IPA finaux

## Support

Pour toute question technique, contactez l'équipe de développement.
