# Guide de dépannage - Image du président

## Problème
L'image `president.jpeg` ne s'affiche pas dans l'application malgré qu'elle soit dans le dossier `assets/images/`.

## Solutions testées ✅

1. **Vérification du fichier** ✅
   - L'image existe bien : `assets/images/president.jpeg`
   - Format valide : JPEG 1024x683 pixels
   - Configuration pubspec.yaml correcte

2. **Code mis à jour** ✅
   - Utilisation de `Image.asset()` au lieu de `CachedNetworkImage`
   - Gestion d'erreur avec fallback vers placeholder
   - Test de différents chemins possibles

## Solutions à essayer

### 1. Redémarrer complètement l'application
```bash
flutter clean
flutter pub get
flutter run --debug
```

### 2. Vérifier le chemin exact
Assurez-vous que le fichier est exactement à :
```
assets/images/president.jpeg
```

### 3. Tester avec une image plus petite
L'image actuelle fait 1024x683 pixels. Essayez de la redimensionner à 200x200 pixels.

### 4. Changer l'extension
Renommez le fichier de `.jpeg` à `.jpg` :
```bash
mv assets/images/president.jpeg assets/images/president.jpg
```

### 5. Utiliser une image PNG
Convertissez l'image en PNG :
```bash
# Avec ImageMagick (si installé)
convert assets/images/president.jpeg assets/images/president.png
```

### 6. Vérifier les permissions
```bash
ls -la assets/images/
chmod 644 assets/images/president.jpeg
```

## Code de test actuel

Le code actuel essaie automatiquement :
1. `assets/images/president.jpeg`
2. `assets/images/president.jpg` 
3. `assets/images/president.png`

Si aucune ne fonctionne, il affiche un placeholder avec le message "Aucune image trouvée".

## Prochaines étapes

1. **Lancez l'application** et vérifiez si vous voyez le message "Aucune image trouvée"
2. **Si vous voyez ce message**, l'image n'est pas trouvée par Flutter
3. **Essayez les solutions ci-dessus** une par une

## Alternative temporaire

En attendant, l'application affiche un placeholder stylisé avec :
- Fond bleu RCA
- Icône de personne
- Initiales "FAT"
- Message de debug

Cela permet à l'application de fonctionner normalement même sans l'image.


