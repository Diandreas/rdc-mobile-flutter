import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/colors.dart';
import '../../blocs/videos/videos_bloc.dart';
import '../../widgets/cards/video_card.dart';
import '../../widgets/common/theme_toggle_button.dart';
import '../../../data/models/video_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    super.initState();
    // Charger les vidéos pour le carousel
    context.read<VideosBloc>().add(LoadVideosEvent(featured: true));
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
            
            // Carousel vidéo
            _buildVideoCarousel(context),
            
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
              'ACCUEIL',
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
      // Première rangée - Bleu
      {
        'title': 'DISCOURS ET\nCITATIONS',
        'icon': Icons.format_quote,
        'color': AppColors.primaryBlue,
        'route': '/speeches',
      },
      {
        'title': 'ACTUALITÉS\nRÉCENTES',
        'icon': Icons.newspaper,
        'color': AppColors.lightBlue,
        'route': '/news',
      },
      // Deuxième rangée - Vert
      {
        'title': 'BIOGRAPHIE',
        'icon': Icons.person_outline,
        'color': AppColors.forestGreen,
        'route': '/biography',
      },
      {
        'title': 'ACTES DU CHEF\nDE L\'ÉTAT',
        'icon': Icons.gavel,
        'color': AppColors.success,
        'route': '/acts',
      },
      // Troisième rangée - Jaune
      {
        'title': 'VIDÉOS',
        'icon': Icons.video_library,
        'color': AppColors.secondaryYellow,
        'route': '/videos',
      },
      {
        'title': 'GALERIE',
        'icon': Icons.photo_library,
        'color': AppColors.warning,
        'route': '/gallery',
      },
      // Quatrième rangée - Rouge  
      {
        'title': 'PRÉSENTATION\nDE LA RCA',
        'icon': Icons.info_outline,
        'color': AppColors.accentRed,
        'route': '/rca-info',
      },
      {
        'title': 'CONTACT',
        'icon': Icons.contact_mail,
        'color': AppColors.error,
        'route': '/contact',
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

  Widget _buildVideoCarousel(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Vidéos à la une',
                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: AppColors.textPrimary(context),
                ),
              ),
              const Spacer(),
              TextButton(
                onPressed: () => Navigator.pushNamed(context, '/videos'),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'Voir tout',
                      style: TextStyle(
                        color: AppColors.primaryBlue,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                      color: AppColors.primaryBlue,
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          
          BlocBuilder<VideosBloc, VideosState>(
            builder: (context, state) {
              if (state is VideosLoading) {
                return Container(
                  height: 200,
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Center(
                    child: CircularProgressIndicator(
                      color: AppColors.primaryBlue,
                    ),
                  ),
                );
              } else if (state is VideosLoaded && state.videos.isNotEmpty) {
                final videos = state.videos.take(5).toList();
                return SizedBox(
                  height: 200,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: videos.length,
                    itemBuilder: (context, index) {
                      final video = videos[index];
                      return Container(
                        width: 160,
                        margin: EdgeInsets.only(
                          right: index < videos.length - 1 ? 12 : 0,
                        ),
                        child: _buildFeaturedVideoCard(context, video),
                      );
                    },
                  ),
                );
              } else {
                return _buildVideoCarouselPlaceholder(context);
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildFeaturedVideoCard(BuildContext context, VideoModel video) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          '/video-detail',
          arguments: video,
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: Stack(
            children: [
              // Thumbnail de la vidéo
              Container(
                width: double.infinity,
                height: double.infinity,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      AppColors.primaryBlue,
                      AppColors.lightBlue,
                    ],
                  ),
                ),
                child: const Icon(
                  Icons.video_library,
                  size: 50,
                  color: AppColors.pureWhite,
                ),
              ),
              
              // Overlay gradient
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.7),
                      ],
                    ),
                  ),
                ),
              ),
              
              // Bouton play
              Center(
                child: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: AppColors.primaryBlue,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.3),
                        blurRadius: 10,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.play_arrow,
                    color: Colors.white,
                    size: 24,
                  ),
                ),
              ),
              
              // Titre et durée
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (video.duration != null)
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.black.withValues(alpha: 0.8),
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            video.formattedDuration,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 10,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      const SizedBox(height: 4),
                      Text(
                        video.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildVideoCarouselPlaceholder(BuildContext context) {
    return Container(
      height: 200,
      decoration: BoxDecoration(
        color: AppColors.primaryBlue.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.primaryBlue.withValues(alpha: 0.3),
          width: 2,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.video_library,
            size: 50,
            color: AppColors.primaryBlue.withValues(alpha: 0.7),
          ),
          const SizedBox(height: 12),
          Text(
            'Vidéos à la une',
            style: TextStyle(
              color: AppColors.primaryBlue,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            'Découvrez les dernières vidéos',
            style: TextStyle(
              color: AppColors.textSecondary(context),
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 16),
          ElevatedButton(
            onPressed: () => Navigator.pushNamed(context, '/videos'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.primaryBlue,
              foregroundColor: AppColors.pureWhite,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            child: const Text(
              'Voir toutes les vidéos',
              style: TextStyle(fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

}
