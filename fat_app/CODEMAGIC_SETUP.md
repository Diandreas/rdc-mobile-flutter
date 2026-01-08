# Guide de Configuration Codemagic pour iOS

Ce guide vous aidera à configurer Codemagic pour builder votre application iOS sans Mac.

## Prérequis

### 1. Compte Apple Developer
- Vous avez déjà un compte Apple Developer ✓
- URL: https://developer.apple.com

### 2. Compte Codemagic
- Créer un compte sur https://codemagic.io
- Connecter votre repository Git (GitHub, GitLab, Bitbucket)

## Étape 1: Préparer les Certificats iOS

### Option A: Laisser Codemagic Gérer Automatiquement (Recommandé)

Codemagic peut créer et gérer vos certificats automatiquement via l'App Store Connect API.

**Créer une Clé API App Store Connect:**

1. Connectez-vous à https://appstoreconnect.apple.com
2. Allez dans **Users and Access** > **Keys** (onglet Integrations)
3. Cliquez sur **Generate API Key** ou le bouton **+**
4. Nom: `Codemagic CI`
5. Accès: **App Manager** ou **Admin**
6. Cliquez sur **Generate**
7. **Téléchargez immédiatement** le fichier `.p8` (vous ne pourrez pas le re-télécharger)
8. Notez:
   - **Issuer ID** (en haut de la page)
   - **Key ID** (dans la liste des clés)

### Option B: Créer les Certificats Manuellement

Si vous préférez créer vos certificats manuellement:

1. **Certificate Signing Request (CSR):**
   - Utilisez un service en ligne comme https://certificatetools.com
   - Ou demandez à quelqu'un avec un Mac

2. **Dans Apple Developer Console:**
   - Allez sur https://developer.apple.com/account/resources/certificates
   - **Certificates** > Create > **iOS Distribution**
   - Upload votre CSR
   - Téléchargez le certificat (.cer)

3. **Convertir en P12:**
   - Utilisez OpenSSL ou un service en ligne
   - Définissez un mot de passe

4. **Provisioning Profile:**
   - **Identifiers** > Create App ID: `cf.presidency.fat.fatApp`
   - **Profiles** > Create > **App Store Distribution**
   - Sélectionnez votre App ID et certificat
   - Téléchargez le .mobileprovision

## Étape 2: Enregistrer Votre App dans App Store Connect

1. Connectez-vous à https://appstoreconnect.apple.com
2. **My Apps** > **+** > **New App**
3. Remplissez:
   - **Platform:** iOS
   - **Name:** Fat App (ou le nom que vous voulez)
   - **Primary Language:** French
   - **Bundle ID:** `cf.presidency.fat.fatApp`
   - **SKU:** `fat-app-001` (identifiant unique)
4. Créez l'app
5. Notez l'**Apple ID** de l'app (visible dans App Information)

## Étape 3: Configurer Codemagic

### 3.1 Ajouter Votre Projet

1. Dans Codemagic, cliquez sur **Add application**
2. Connectez votre repository Git
3. Sélectionnez votre projet `fat_app`

### 3.2 Configurer les Variables d'Environnement

Dans Codemagic:
1. Allez dans **App Settings**
2. **Environment variables**
3. Créez un groupe nommé `app_store_credentials`
4. Ajoutez les variables suivantes:

#### Si vous utilisez l'Option A (API Key):

| Variable | Valeur | Secure |
|----------|--------|--------|
| `APP_STORE_CONNECT_ISSUER_ID` | Votre Issuer ID | ✓ |
| `APP_STORE_CONNECT_KEY_IDENTIFIER` | Votre Key ID | ✓ |
| `APP_STORE_CONNECT_PRIVATE_KEY` | Contenu du fichier .p8 | ✓ |
| `APP_STORE_ID` | Apple ID de votre app | - |
| `CERTIFICATE_PRIVATE_KEY` | (Codemagic le générera) | ✓ |

#### Si vous utilisez l'Option B (Certificats manuels):

| Variable | Valeur | Secure |
|----------|--------|--------|
| `APP_STORE_CONNECT_ISSUER_ID` | Votre Issuer ID | ✓ |
| `APP_STORE_CONNECT_KEY_IDENTIFIER` | Votre Key ID | ✓ |
| `APP_STORE_CONNECT_PRIVATE_KEY` | Contenu du fichier .p8 | ✓ |
| `APP_STORE_ID` | Apple ID de votre app | - |
| `CERTIFICATE_PRIVATE_KEY` | Contenu P12 en base64 | ✓ |
| `CERTIFICATE_PASSWORD` | Mot de passe P12 | ✓ |

**Pour encoder P12 en base64:**
```bash
base64 -i certificate.p12 -o certificate_base64.txt
```

### 3.3 Configurer Code Signing

#### Option A (Automatique):
1. Dans Codemagic: **App Settings** > **Code signing**
2. Sélectionnez **Automatic code signing**
3. Codemagic utilisera l'API key pour créer les certificats

#### Option B (Manuel):
1. **App Settings** > **Code signing** > **iOS**
2. Upload votre **Certificate** (.p12)
3. Upload votre **Provisioning Profile** (.mobileprovision)
4. Entrez le mot de passe du certificat

### 3.4 Modifier le Email de Notification

Dans `codemagic.yaml`, ligne 65 et 101, remplacez:
```yaml
recipients:
  - votre.email@example.com
```
Par votre vraie adresse email.

## Étape 4: Lancer le Build

### Via l'Interface Codemagic:
1. Dans Codemagic, sélectionnez votre app
2. Onglet **Start new build**
3. Sélectionnez:
   - **Workflow:** `ios-workflow`
   - **Branch:** `main` (ou votre branche)
4. Cliquez sur **Start new build**

### Via Git:
```bash
git add codemagic.yaml CODEMAGIC_SETUP.md
git commit -m "Add Codemagic iOS build configuration"
git push
```

Codemagic détectera automatiquement le push et lancera un build.

## Étape 5: Vérifier le Build

1. Le build prend environ 15-20 minutes
2. Vous pouvez suivre la progression en temps réel dans Codemagic
3. Vous recevrez un email quand c'est terminé
4. Le fichier .ipa sera disponible dans les **Artifacts**

## Étape 6: Publier sur TestFlight

Si le build réussit et `submit_to_testflight: true` est activé:
- L'app sera automatiquement uploadée sur TestFlight
- Allez sur https://appstoreconnect.apple.com
- **TestFlight** > Votre app
- Ajoutez des testeurs internes/externes
- Ils pourront installer l'app via TestFlight

## Workflows Disponibles

### `ios-workflow`
- Build de production (release)
- Tests automatiques
- Publication sur TestFlight
- Durée: ~15-20 min

### `ios-debug-build`
- Build de debug plus rapide
- Pas de tests
- Pas de publication
- Durée: ~10 min
- Utile pour tester la configuration

## Troubleshooting

### Erreur: "No valid code signing"
- Vérifiez que les certificats sont bien uploadés
- Vérifiez que le Bundle ID correspond: `cf.presidency.fat.fatApp`
- Vérifiez que le Provisioning Profile contient le bon certificat

### Erreur: "Flutter packages failed"
- Vérifiez que `pubspec.yaml` est valide
- Essayez de lancer `flutter pub get` localement d'abord

### Build timeout
- Augmentez `max_build_duration` dans codemagic.yaml
- Le plan gratuit a des limites de durée

### Pods installation failed
- Vérifiez que tous les pods sont compatibles iOS
- Vérifiez le fichier `ios/Podfile`

## Coûts

### Plan Gratuit Codemagic:
- 500 minutes/mois (Mac M1)
- ~25-30 builds iOS par mois
- Suffisant pour débuter

### Si vous dépassez:
- Plans payants à partir de $199/mois
- Ou utilisez GitHub Actions (2000 min gratuites)

## Ressources Utiles

- Documentation Codemagic: https://docs.codemagic.io/flutter-code-signing/ios-code-signing/
- App Store Connect: https://appstoreconnect.apple.com
- Apple Developer: https://developer.apple.com
- Codemagic YAML Reference: https://docs.codemagic.io/yaml/yaml-getting-started/

## Prochaines Étapes

Une fois votre premier build réussi:
1. Configurez les screenshots dans App Store Connect
2. Remplissez les métadonnées (description, catégorie, etc.)
3. Testez l'app via TestFlight
4. Soumettez pour review App Store quand prêt

## Support

Si vous rencontrez des problèmes:
- Slack Codemagic: https://codemagic-community.slack.com
- Documentation: https://docs.codemagic.io
- Support email: support@codemagic.io
