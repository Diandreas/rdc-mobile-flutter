import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../data/models/video_model.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/date_utils.dart';
import '../../widgets/common/loading_widget.dart';
import '../../blocs/video_detail/video_detail_bloc.dart';
import '../../widgets/cards/video_card.dart';

class VideoDetailScreen extends StatefulWidget {
  final VideoModel video;

  const VideoDetailScreen({
    super.key,
    required this.video,
  });

  @override
  State<VideoDetailScreen> createState() => _VideoDetailScreenState();
}

class _VideoDetailScreenState extends State<VideoDetailScreen> {
  bool _isFavorite = false;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    // Charger les détails complets de la vidéo
    context.read<VideoDetailBloc>().add(LoadVideoDetailsEvent(id: widget.video.id));
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      body: BlocBuilder<VideoDetailBloc, VideoDetailState>(
        builder: (context, state) {
          if (state is VideoDetailLoading) {
            return const LoadingWidget();
          }
          
          VideoModel videoDetail = widget.video;
          if (state is VideoDetailLoaded) {
            videoDetail = state.video;
          }

          return CustomScrollView(
            controller: _scrollController,
            slivers: [
              _buildSliverAppBar(context, videoDetail),
              SliverToBoxAdapter(
                child: _buildContent(context, videoDetail),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context, VideoModel video) {
    return SliverAppBar(
      expandedHeight: 80,
      pinned: true,
      backgroundColor: AppColors.primaryBlue,
      foregroundColor: AppColors.pureWhite,
      title: Text(
        'Vidéo',
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          fontSize: 20,
        ),
      ),
      centerTitle: true,
      actions: [
        IconButton(
          icon: Icon(_isFavorite ? Icons.favorite : Icons.favorite_border),
          onPressed: _toggleFavorite,
          style: IconButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            foregroundColor: AppColors.pureWhite,
          ),
        ),
        IconButton(
          icon: const Icon(Icons.share),
          onPressed: () => _shareVideo(video),
          style: IconButton.styleFrom(
            backgroundColor: Colors.white.withValues(alpha: 0.1),
            foregroundColor: AppColors.pureWhite,
          ),
        ),
        const SizedBox(width: 8),
      ],
    );
  }

  Widget _buildContent(BuildContext context, VideoModel video) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Player vidéo
        _buildVideoPlayer(context, video),
        
        // Informations de la vidéo
        _buildVideoInfo(context, video),
        
        // Description
        _buildDescription(context, video),
        
        // Vidéos suggérées
        _buildSuggestedVideos(context),
        
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _buildVideoPlayer(BuildContext context, VideoModel video) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: AspectRatio(
        aspectRatio: 16 / 9,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: [
              BoxShadow(
                color: AppColors.primaryBlue.withValues(alpha: 0.3),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                // Thumbnail de la vidéo
                if (video.thumbnailUrl != null && video.thumbnailUrl!.isNotEmpty)
                  CachedNetworkImage(
                    imageUrl: video.thumbnailUrl!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity,
                    placeholder: (context, url) => Container(
                      color: AppColors.border(context),
                      child: const Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    ),
                    errorWidget: (context, url, error) => Container(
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
                      child: const Center(
                        child: Icon(
                          Icons.video_library,
                          size: 80,
                          color: AppColors.pureWhite,
                        ),
                      ),
                    ),
                  )
                else
                  Container(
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
                    child: const Center(
                      child: Icon(
                        Icons.video_library,
                        size: 80,
                        color: AppColors.pureWhite,
                      ),
                    ),
                  ),
                
                // Overlay et bouton play
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.3),
                    ),
                    child: Center(
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: () => _playVideo(video),
                          borderRadius: BorderRadius.circular(50),
                          child: Container(
                            padding: const EdgeInsets.all(20),
                            decoration: BoxDecoration(
                              color: AppColors.primaryBlue,
                              shape: BoxShape.circle,
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.3),
                                  blurRadius: 15,
                                  offset: const Offset(0, 4),
                                ),
                              ],
                            ),
                            child: const Icon(
                              Icons.play_arrow,
                              color: Colors.white,
                              size: 40,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
                
                // Durée
                if (video.duration != null)
                  Positioned(
                    bottom: 12,
                    right: 12,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.8),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Text(
                        video.formattedDuration,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVideoInfo(BuildContext context, VideoModel video) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Catégorie et date
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  video.category?.name ?? 'Vidéo',
                  style: const TextStyle(
                    color: AppColors.pureWhite,
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const Spacer(),
              Text(
                _formatDate(video.publishedAt ?? video.createdAt),
                style: TextStyle(
                  color: AppColors.textLight(context),
                  fontSize: 12,
                ),
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Titre
          Text(
            video.title,
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textPrimary(context),
              fontWeight: FontWeight.bold,
              height: 1.3,
            ),
          ),
          
          const SizedBox(height: 16),
          
          // Métadonnées
          Row(
            children: [
              Icon(
                Icons.visibility,
                size: 16,
                color: AppColors.textLight(context),
              ),
              const SizedBox(width: 4),
              Text(
                '${video.viewsCount ?? 0} vues',
                style: TextStyle(
                  color: AppColors.textLight(context),
                  fontSize: 12,
                ),
              ),
              const SizedBox(width: 16),
              Icon(
                Icons.access_time,
                size: 16,
                color: AppColors.textLight(context),
              ),
              const SizedBox(width: 4),
              Text(
                _formatTimeAgo(video.publishedAt ?? video.createdAt),
                style: TextStyle(
                  color: AppColors.textLight(context),
                  fontSize: 12,
                ),
              ),
              if (video.author != null) ...[
                const SizedBox(width: 16),
                Icon(
                  Icons.person,
                  size: 16,
                  color: AppColors.textLight(context),
                ),
                const SizedBox(width: 4),
                Text(
                  video.author!,
                  style: TextStyle(
                    color: AppColors.textLight(context),
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
          
          const SizedBox(height: 20),
          
          // Boutons d'action
          Row(
            children: [
              Expanded(
                child: ElevatedButton.icon(
                  onPressed: () => _playVideo(video),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('Regarder'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryBlue,
                    foregroundColor: AppColors.pureWhite,
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              ElevatedButton(
                onPressed: () => _shareVideo(video),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.background(context),
                  foregroundColor: AppColors.primaryBlue,
                  padding: const EdgeInsets.all(12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: BorderSide(color: AppColors.primaryBlue),
                  ),
                ),
                child: const Icon(Icons.share),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(BuildContext context, VideoModel video) {
    if (video.description.isEmpty) return const SizedBox.shrink();
    
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground(context),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Description',
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
              color: AppColors.textPrimary(context),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            video.description,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: AppColors.textSecondary(context),
              height: 1.6,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSuggestedVideos(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Vidéos suggérées',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              color: AppColors.textPrimary(context),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 16),
          // Placeholder pour les vidéos suggérées
          Container(
            height: 200,
            decoration: BoxDecoration(
              color: AppColors.cardBackground(context),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.border(context)),
            ),
            child: Center(
              child: Text(
                'Vidéos suggérées\n(À implémenter)',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.textLight(context),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    
    // Afficher un message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite 
          ? 'Ajouté aux favoris' 
          : 'Retiré des favoris'
        ),
        backgroundColor: _isFavorite ? AppColors.success : AppColors.warning,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _shareVideo(VideoModel video) {
    String shareText = '${video.title}\n\n${video.description}';
    if (video.url.isNotEmpty) {
      shareText += '\n\nRegarder: ${video.url}';
    }
    shareText += '\n\nVia l\'application officielle du Président RCA';
    
    Share.share(
      shareText,
      subject: video.title,
    );
  }

  void _playVideo(VideoModel video) async {
    if (video.url.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('URL de la vidéo non disponible'),
          backgroundColor: AppColors.error,
        ),
      );
      return;
    }

    // Navigate to webview screen to play the video
    Navigator.pushNamed(
      context,
      '/webview',
      arguments: {
        'url': video.url,
        'title': video.title,
      },
    );
  }

  String _formatDate(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'Date inconnue';
    try {
      final DateTime? date = AppDateUtils.parseDate(dateString);
      if (date != null) {
        return AppDateUtils.formatDate(date);
      }
      return 'Date invalide';
    } catch (e) {
      return 'Date invalide';
    }
  }

  String _formatTimeAgo(String? dateString) {
    if (dateString == null || dateString.isEmpty) return 'Temps inconnu';
    try {
      final DateTime? date = AppDateUtils.parseDate(dateString);
      if (date != null) {
        return AppDateUtils.timeAgo(date);
      }
      return 'Temps invalide';
    } catch (e) {
      return 'Temps invalide';
    }
  }
}