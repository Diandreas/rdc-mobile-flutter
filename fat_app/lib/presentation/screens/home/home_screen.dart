import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header avec photo du président
            _buildPresidentHeader(context),
            
            // Message de bienvenue
            _buildWelcomeMessage(context),
            
            // Menu principal en grille
            _buildMainMenu(context),
            
            // Footer
            _buildFooter(context),
          ],
        ),
      ),
    );
  }

  Widget _buildPresidentHeader(BuildContext context) {
    return Container(
      height: 300,
      decoration: const BoxDecoration(
        gradient: AppColors.headerGradient,
      ),
      child: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),
            
            // Photo du président
            Container(
              width: 120,
              height: 120,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: AppColors.pureWhite,
                  width: 4,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.3),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: ClipOval(
                child: CachedNetworkImage(
                  imageUrl: 'https://via.placeholder.com/200x200/003f7f/ffffff?text=FAT',
                  fit: BoxFit.cover,
                  placeholder: (context, url) => Container(
                    color: AppColors.pureWhite,
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                  errorWidget: (context, url, error) => Container(
                    color: AppColors.pureWhite,
                    child: const Icon(
                      Icons.person,
                      size: 60,
                      color: AppColors.primaryBlue,
                    ),
                  ),
                ),
              ),
            ),
            
            const SizedBox(height: 16),
            
            // Nom et titre
            Text(
              AppConstants.presidentName.toUpperCase(),
              style: const TextStyle(
                color: AppColors.pureWhite,
                fontSize: 18,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
              textAlign: TextAlign.center,
            ),
            
            const SizedBox(height: 4),
            
            Text(
              AppConstants.presidentTitle,
              style: const TextStyle(
                color: AppColors.pureWhite,
                fontSize: 14,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildWelcomeMessage(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.accentRed,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: AppColors.accentRed.withOpacity(0.3),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: const Text(
        'Vous souhaite la bienvenue',
        style: TextStyle(
          color: AppColors.pureWhite,
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildMainMenu(BuildContext context) {
    final menuItems = [
      {
        'title': 'BIOGRAPHIE',
        'icon': Icons.person_outline,
        'color': AppColors.primaryBlue,
        'route': '/biography',
      },
      {
        'title': 'DISCOURS ET\nCITATIONS',
        'icon': Icons.format_quote,
        'color': AppColors.lightBlue,
        'route': '/quotes',
      },
      {
        'title': 'ACTES DU CHEF DE\nL\'ÉTAT',
        'icon': Icons.description,
        'color': AppColors.accentRed,
        'route': '/speeches',
      },
      {
        'title': 'ACTUALITÉS\nRÉCENTES',
        'icon': Icons.article,
        'color': AppColors.accentRed,
        'route': '/news',
      },
      {
        'title': 'VIDÉOS',
        'icon': Icons.play_circle_outline,
        'color': AppColors.secondaryYellow,
        'route': '/videos',
      },
      {
        'title': 'GALERIE',
        'icon': Icons.photo_library,
        'color': AppColors.secondaryYellow,
        'route': '/photos',
      },
      {
        'title': 'PRÉSENTATION DE\nLA RCA',
        'icon': Icons.flag,
        'color': AppColors.forestGreen,
        'route': '/rca-info',
      },
      {
        'title': 'CONTACT',
        'icon': Icons.contact_mail,
        'color': AppColors.forestGreen,
        'route': '/contact',
      },
    ];

    return Container(
      padding: const EdgeInsets.all(16),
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
    return Card(
      elevation: 4,
      shadowColor: color.withOpacity(0.3),
      child: InkWell(
        onTap: () => Navigator.pushNamed(context, route),
        borderRadius: BorderRadius.circular(12),
        child: Container(
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(12),
            gradient: LinearGradient(
              colors: [
                color,
                color.withOpacity(0.8),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: AppColors.pureWhite.withOpacity(0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                  size: 32,
                  color: AppColors.pureWhite,
                ),
              ),
              
              const SizedBox(height: 12),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                child: Text(
                  title,
                  style: const TextStyle(
                    color: AppColors.pureWhite,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                  textAlign: TextAlign.center,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFooter(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      margin: const EdgeInsets.only(top: 20),
      decoration: const BoxDecoration(
        color: AppColors.primaryBlue,
      ),
      child: Column(
        children: [
          // Logo RCA ou texte
          Container(
            width: 60,
            height: 40,
            decoration: BoxDecoration(
              color: AppColors.pureWhite,
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Text(
                'RCA',
                style: TextStyle(
                  color: AppColors.primaryBlue,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),
          
          const SizedBox(height: 12),
          
          Text(
            '© Présidence de la République Centrafricaine',
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
              color: AppColors.pureWhite,
            ),
            textAlign: TextAlign.center,
          ),
          
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
