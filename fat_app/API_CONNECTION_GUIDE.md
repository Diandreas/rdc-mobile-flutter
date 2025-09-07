# Guide de Connexion API

## 🚀 Application Flutter Connectée à l'API

L'application Flutter est maintenant configurée pour se connecter à votre API Laravel. Voici comment tester et utiliser la connexion.

## 📋 Configuration Actuelle

### URL de l'API
- **URL de base** : `http://localhost:8001/api/v1`
- **Configuration** : `lib/core/constants/api_config.dart`

### Endpoints Disponibles
- ✅ `/test` - Test de connexion
- ✅ `/home` - Données d'accueil
- ✅ `/speeches` - Liste des discours
- ✅ `/news` - Actualités
- ✅ `/videos` - Vidéos
- ✅ `/photos` - Photos
- ✅ `/quotes` - Citations
- ✅ `/categories` - Catégories
- ✅ `/biographies` - Biographies
- ✅ `/contact` - Envoi de messages
- ✅ `/social-links` - Réseaux sociaux

## 🧪 Comment Tester la Connexion

### 1. Via l'Application Flutter
1. Lancez l'application : `flutter run -d web-server --web-port 8080`
2. Ouvrez http://localhost:8080 dans votre navigateur
3. Dans le menu drawer, cliquez sur "Test API"
4. Utilisez les boutons de test pour vérifier la connexion

### 2. Via l'Écran de Test API
L'écran de test API (`/api-test`) permet de :
- ✅ Tester la connexion de base
- ✅ Tester les données d'accueil
- ✅ Tester la récupération des discours
- ✅ Voir les erreurs détaillées

### 3. Via les Logs
Les requêtes API sont loggées dans la console avec :
- Requêtes envoyées
- Réponses reçues
- Erreurs détaillées

## 🔧 Configuration du Serveur Laravel

### 1. Démarrez votre serveur Laravel
```bash
cd votre-projet-laravel
php artisan serve --port=8001
```

### 2. Vérifiez les routes API
Assurez-vous que vos routes dans `routes/api.php` correspondent aux endpoints configurés.

### 3. Configuration CORS
Dans `config/cors.php` :
```php
'paths' => ['api/*'],
'allowed_origins' => ['*'], // En production, spécifiez vos domaines
'allowed_methods' => ['*'],
'allowed_headers' => ['*'],
```

## 📱 Fonctionnalités Disponibles

### Page d'Accueil
- ✅ Chargement des données depuis l'API
- ✅ Affichage des discours récents
- ✅ Citations du jour
- ✅ Actualités importantes

### Navigation
- ✅ Discours avec pagination
- ✅ Actualités avec filtres
- ✅ Vidéos et photos
- ✅ Citations
- ✅ Biographie du président

### Fonctionnalités Avancées
- ✅ Cache automatique des données
- ✅ Gestion des erreurs réseau
- ✅ Mode hors ligne
- ✅ Recherche globale

## 🐛 Résolution des Problèmes

### Erreur de Connexion
1. Vérifiez que le serveur Laravel est démarré
2. Vérifiez l'URL dans `api_config.dart`
3. Vérifiez la configuration CORS
4. Consultez les logs du serveur Laravel

### Erreur 404
1. Vérifiez que les routes API existent
2. Vérifiez l'URL de base
3. Vérifiez les endpoints dans `api_config.dart`

### Erreur 500
1. Vérifiez les logs du serveur Laravel
2. Vérifiez la structure des données retournées
3. Vérifiez les modèles Laravel

## 📊 Structure des Données Attendues

### Réponse Standard
```json
{
  "success": true,
  "data": { ... },
  "message": "...",
  "count": 10
}
```

### Données d'Accueil
```json
{
  "success": true,
  "data": {
    "featured_speeches": [...],
    "latest_news": [...],
    "featured_quotes": [...],
    "recent_videos": [...],
    "photo_gallery": [...]
  }
}
```

## 🚀 Prochaines Étapes

1. **Démarrez votre serveur Laravel** sur le port 8001
2. **Testez la connexion** via l'écran de test API
3. **Vérifiez les données** dans chaque section
4. **Configurez votre domaine** pour la production

## 📞 Support

En cas de problème :
1. Consultez les logs de l'application
2. Vérifiez la console du navigateur
3. Testez les endpoints directement avec Postman/curl
4. Vérifiez la configuration du serveur Laravel

---

**L'application est maintenant prête à être connectée à votre API Laravel !** 🎉

