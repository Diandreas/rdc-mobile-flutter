import 'package:flutter/material.dart';
import '../../../core/constants/app_constants.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white, // Fond blanc
      body: SingleChildScrollView(
        child: Column(
          children: [
            // En-tête avec "ACCUEIL"
            _buildHeader(context),
            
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
          children: const [
            Text(
              'ACCUEIL',
              style: TextStyle(
                color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMainContainer(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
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
                color: Colors.grey.shade300,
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
              style: const TextStyle(
              color: Colors.black,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              letterSpacing: 1.5,
              ),
              textAlign: TextAlign.center,
            ),
            
          const SizedBox(height: 8),
            
          const Text(
              AppConstants.presidentTitle,
            style: TextStyle(
              color: Colors.black,
                fontSize: 14,
                fontWeight: FontWeight.w400,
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
          backgroundColor: const Color(0xFF003F7F), // Bleu RCA
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 15),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(25),
          ),
          elevation: 3,
      ),
      child: const Text(
        'Vous souhaite la bienvenue',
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
      // Première rangée - Violet
      {
        'title': 'DISCOURS ET\nCITATIONS',
        'icon': Icons.mic,
        'color': const Color(0xFF8B5CF6), // Violet
        'route': '/quotes',
      },
      {
        'title': 'ACTUALITÉS\nRÉCENTES',
        'icon': Icons.newspaper,
        'color': const Color(0xFF8B5CF6), // Violet
        'route': '/news',
      },
      // Deuxième rangée - Vert
      {
        'title': 'BIOGRAPHIE',
        'icon': Icons.person_outline,
        'color': const Color(0xFF10B981), // Vert
        'route': '/biography',
      },
      {
        'title': 'ACTES DU CHEF DE\nL\'ÉTAT',
        'icon': Icons.settings,
        'color': const Color(0xFF10B981), // Vert
        'route': '/speeches',
      },
      // Troisième rangée - Jaune-vert
      {
        'title': 'VIDÉOS',
        'icon': Icons.play_circle_outline,
        'color': const Color(0xFF84CC16), // Jaune-vert
        'route': '/videos',
      },
      {
        'title': 'GALERIE',
        'icon': Icons.photo_library,
        'color': const Color(0xFF84CC16), // Jaune-vert
        'route': '/photos',
      },
      // Quatrième rangée - Rouge
      {
        'title': 'PRÉSENTATION DE\nLA RCA',
        'icon': Icons.present_to_all,
        'color': const Color(0xFFEF4444), // Rouge
        'route': '/rca-info',
      },
      {
        'title': 'PUBLICATIONS',
        'icon': Icons.share,
        'color': const Color(0xFFEF4444), // Rouge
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
          childAspectRatio: 1.0,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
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
            color: color,
            borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
              padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.2),
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  icon,
                size: 28,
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
                  fontSize: 11,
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
        color: Color(0xFF003F7F),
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
        color: Color(0xFF003F7F),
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
