import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fat_app/l10n/app_localizations.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/colors.dart';
import '../../widgets/common/theme_toggle_button.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SingleChildScrollView(
        child: Column(
          children: [
            // En-tête avec "ACCUEIL"
            _buildHeader(context),
            
            const SizedBox(height: 16),
            
            // Conteneur principal blanc
            _buildMainContainer(context),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Text(
AppLocalizations.of(context)?.home?.toUpperCase() ?? 'ACCUEIL',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(width: 8),
            Icon(Icons.check, color: Colors.green, size: 30),
            const Spacer(),
            const ThemeToggleButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContainer(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.1),
            blurRadius: 15,
            offset: const Offset(0, 8),
                  ),
                ],
              ),
      child: Column(
        children: [
          // Photo du président avec drapeau
          _buildPresidentSection(context),
          
          // Message de bienvenue
          _buildWelcomeMessage(context),
          
          // Menu principal en grille
          _buildMainMenu(context),
        ],
      ),
    );
  }

  Widget _buildPresidentSection(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          // Photo du président qui occupe toute la largeur
          Container(
            width: double.infinity,
            height: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(
                color: AppColors.primaryBlue.withValues(alpha: 0.3),
                width: 2,
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: _buildPresidentImage(),
            ),
          ),
          
          const SizedBox(height: 20),
          
          // Nom et titre (plus grands et mieux stylisés)
            Text(
              AppConstants.presidentName.toUpperCase(),
              style: TextStyle(
              color: AppColors.textPrimary(context),
                fontSize: 18,
                fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
          const SizedBox(height: 8),
            
          Text(
              AppConstants.presidentTitle,
            style: TextStyle(
              color: AppColors.textSecondary(context),
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
              textAlign: TextAlign.center,
            ),
          ],
      ),
    );
  }


  Widget _buildWelcomeMessage(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: ElevatedButton(
        onPressed: () {},
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.primaryBlue,
          foregroundColor: AppColors.pureWhite,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 4,
          shadowColor: AppColors.primaryBlue.withValues(alpha: 0.3),
      ),
      child: Text(
        AppLocalizations.of(context)?.welcomeMessage ?? 'Bienvenue',
        style: TextStyle(
            fontSize: 16,
          fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildMainMenu(BuildContext context) {
    final menuItems = [
      // Première rangée - Bleu
      {
        'title': AppLocalizations.of(context)?.speechesAndQuotes ?? 'DISCOURS ET CITATIONS',
        'icon': Icons.format_quote,
        'color': AppColors.primaryBlue,
        'route': '/speeches',
      },
      {
        'title': AppLocalizations.of(context)?.recentNews ?? 'ACTUALITÉS RÉCENTES',
        'icon': Icons.newspaper,
        'color': AppColors.lightBlue,
        'route': '/news',
      },
      // Deuxième rangée - Vert
      {
        'title': AppLocalizations.of(context)?.biography ?? 'BIOGRAPHIE',
        'icon': Icons.person_outline,
        'color': AppColors.forestGreen,
        'route': '/biography',
      },
      {
        'title': AppLocalizations.of(context)?.headOfStateActs ?? 'ACTES DU CHEF DE L\'ÉTAT',
        'icon': Icons.gavel,
        'color': AppColors.success,
        'route': '/acts',
      },
      // Troisième rangée - Jaune
      {
        'title': AppLocalizations.of(context)?.internationalNews ?? 'ACTUALITÉS INT.\n/ RCA',
        'icon': Icons.public,
        'color': AppColors.secondaryYellow,
        'route': '/international-news',
      },
      {
        'title': AppLocalizations.of(context)?.gallery ?? 'GALERIE',
        'icon': Icons.photo_library,
        'color': AppColors.warning,
        'route': '/gallery',
      },
      // Quatrième rangée - Rouge  
      {
        'title': AppLocalizations.of(context)?.rcaPresentation ?? 'PRÉSENTATION DE LA RCA',
        'icon': Icons.info_outline,
        'color': AppColors.accentRed,
        'route': '/rca-info',
      },
      {
        'title': AppLocalizations.of(context)?.publications ?? 'PUBLICATIONS',
        'icon': Icons.library_books,
        'color': AppColors.error,
        'route': '/publications',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(20),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 1.1,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
        ),
        itemCount: menuItems.length,
        itemBuilder: (context, index) {
          final item = menuItems[index];
          return _buildMenuItem(
            context,
            title: item['title'] as String,
            icon: item['icon'] as IconData,
            color: item['color'] as Color,
            route: item['route'] as String,
          );
        },
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context, {
    required String title,
    required IconData icon,
    required Color color,
    required String route,
  }) {
    return InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color,
                color.withValues(alpha: 0.8),
              ],
            ),
            borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.4),
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
              padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.3),
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.1),
                      blurRadius: 4,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Icon(
                  icon,
                size: 32,
                color: Colors.white,
              ),
            ),
            
            const SizedBox(height: 8),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  title,
                  style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                    fontWeight: FontWeight.bold,
                    height: 1.2,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
    );
  }

  Widget _buildPresidentImage() {
    // Utiliser votre vraie image sur toutes les plateformes
    return Image.asset(
      'assets/images/president.jpeg',
      fit: BoxFit.cover,
      width: double.infinity,
      height: 200,
      errorBuilder: (context, error, stackTrace) {
        // Si l'image locale ne se charge pas, essayer une image en ligne
        return Image.network(
          'https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=400&h=200&fit=crop&crop=face',
          fit: BoxFit.cover,
          width: double.infinity,
          height: 200,
          errorBuilder: (context, error, stackTrace) {
            return _buildPlaceholderWithMessage('Image non disponible');
          },
        );
      },
    );
  }

  Widget _tryImagePaths(List<String> paths, int index) {
    if (index >= paths.length) {
      return _buildPlaceholderWithMessage('Aucune image trouvée');
    }
    
    return Image.asset(
      paths[index],
      fit: BoxFit.cover,
      width: 120,
      height: 120,
      errorBuilder: (context, error, stackTrace) {
        return _tryImagePaths(paths, index + 1);
      },
    );
  }

  Widget _buildPlaceholderWithMessage(String message) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.primaryBlue,
        shape: BoxShape.circle,
      ),
      child: Center(
      child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
        children: [
            const Icon(
              Icons.person,
              size: 50,
              color: Colors.white,
            ),
            const SizedBox(height: 4),
            const Text(
              'FAT',
                style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                  fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              message,
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 8,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPlaceholder() {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.primaryBlue,
        shape: BoxShape.circle,
      ),
      child: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.person,
              size: 50,
              color: Colors.white,
            ),
            SizedBox(height: 4),
          Text(
              'FAT',
              style: TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }



}
