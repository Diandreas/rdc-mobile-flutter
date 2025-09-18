import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:share_plus/share_plus.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:photo_view/photo_view.dart';
import 'package:photo_view/photo_view_gallery.dart';
import '../../../data/models/photo_model.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/date_utils.dart';
import '../../widgets/common/loading_widget.dart';
import '../../blocs/photo_detail/photo_detail_bloc.dart';

class PhotoDetailScreen extends StatefulWidget {
  final PhotoModel photo;
  final List<PhotoModel>? photos;
  final int? initialIndex;

  const PhotoDetailScreen({
    super.key,
    required this.photo,
    this.photos,
    this.initialIndex,
  });

  @override
  State<PhotoDetailScreen> createState() => _PhotoDetailScreenState();
}

class _PhotoDetailScreenState extends State<PhotoDetailScreen> {
  bool _isFavorite = false;
  bool _showAppBar = true;
  late PageController _pageController;
  int _currentIndex = 0;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // S'assurer que le bloc est initialisé avant d'envoyer l'événement
    if (_currentIndex == 0) {
      _currentIndex = widget.initialIndex ?? 0;
      _pageController = PageController(initialPage: _currentIndex);
      
      // Utiliser un délai pour s'assurer que le contexte est prêt
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<PhotoDetailBloc>().add(LoadPhotoDetailEvent(id: widget.photo.id));
        }
      });
    }
  }
  
  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex ?? 0;
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: BlocBuilder<PhotoDetailBloc, PhotoDetailState>(
        builder: (context, state) {
          if (state is PhotoDetailLoading) {
            return const LoadingWidget();
          }
          
          PhotoModel photoDetail = widget.photo;
          if (state is PhotoDetailLoaded) {
            photoDetail = state.photo;
          }

          List<PhotoModel> photos = widget.photos ?? [photoDetail];

          return Stack(
            children: [
              // Gallery viewer
              _buildPhotoGallery(photos),
              
              // App bar overlay
              if (_showAppBar) _buildAppBarOverlay(context, photos[_currentIndex]),
              
              // Info overlay
              if (_showAppBar) _buildInfoOverlay(context, photos[_currentIndex]),
            ],
          );
        },
      ),
    );
  }

  Widget _buildPhotoGallery(List<PhotoModel> photos) {
    if (photos.length == 1) {
      return GestureDetector(
        onTap: _toggleOverlays,
        child: PhotoView(
          imageProvider: CachedNetworkImageProvider(photos.first.imageUrl),
          minScale: PhotoViewComputedScale.contained,
          maxScale: PhotoViewComputedScale.covered * 3.0,
          initialScale: PhotoViewComputedScale.contained,
          heroAttributes: PhotoViewHeroAttributes(tag: photos.first.id),
          loadingBuilder: (context, event) => const Center(
            child: CircularProgressIndicator(
              color: AppColors.primaryBlue,
            ),
          ),
          errorBuilder: (context, error, stackTrace) => Container(
            color: Colors.grey[900],
            child: const Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.broken_image,
                    size: 80,
                    color: Colors.white54,
                  ),
                  SizedBox(height: 16),
                  Text(
                    'Impossible de charger l\'image',
                    style: TextStyle(color: Colors.white54),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    }

    return PhotoViewGallery.builder(
      scrollPhysics: const BouncingScrollPhysics(),
      builder: (BuildContext context, int index) {
        return PhotoViewGalleryPageOptions(
          imageProvider: CachedNetworkImageProvider(photos[index].imageUrl),
          minScale: PhotoViewComputedScale.contained,
          maxScale: PhotoViewComputedScale.covered * 3.0,
          initialScale: PhotoViewComputedScale.contained,
          heroAttributes: PhotoViewHeroAttributes(tag: photos[index].id),
        );
      },
      itemCount: photos.length,
      loadingBuilder: (context, event) => const Center(
        child: CircularProgressIndicator(
          color: AppColors.primaryBlue,
        ),
      ),
      backgroundDecoration: const BoxDecoration(color: Colors.black),
      pageController: _pageController,
      onPageChanged: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
    );
  }

  Widget _buildAppBarOverlay(BuildContext context, PhotoModel photo) {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.black.withValues(alpha: 0.7),
              Colors.transparent,
            ],
          ),
        ),
        child: SafeArea(
          child: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
              style: IconButton.styleFrom(
                backgroundColor: Colors.black.withValues(alpha: 0.5),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            ),
            title: widget.photos != null 
              ? Text(
                  '${_currentIndex + 1} / ${widget.photos!.length}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                  ),
                )
              : null,
            centerTitle: true,
            actions: [
              IconButton(
                icon: Icon(
                  _isFavorite ? Icons.favorite : Icons.favorite_border,
                  color: Colors.white,
                ),
                onPressed: _toggleFavorite,
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.share, color: Colors.white),
                onPressed: () => _sharePhoto(photo),
                style: IconButton.styleFrom(
                  backgroundColor: Colors.black.withValues(alpha: 0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInfoOverlay(BuildContext context, PhotoModel photo) {
    return Positioned(
      bottom: 0,
      left: 0,
      right: 0,
      child: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: [
              Colors.black.withValues(alpha: 0.8),
              Colors.transparent,
            ],
          ),
        ),
        child: SafeArea(
          child: Container(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // Titre
                if (photo.title.isNotEmpty) ...[
                  Text(
                    photo.title,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
                
                // Description
                if (photo.description.isNotEmpty) ...[
                  Text(
                    photo.description,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      color: Colors.white70,
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),
                ],
                
                // Métadonnées
                Row(
                  children: [
                    // Catégorie
                    if (photo.category != null) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                        decoration: BoxDecoration(
                          color: AppColors.primaryBlue,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          photo.category!.name,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                    ],
                    
                    // Date
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time,
                          size: 14,
                          color: Colors.white54,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          AppDateUtils.formatDate(AppDateUtils.parseDate(photo.publishedAt ?? photo.createdAt)!),
                          style: const TextStyle(
                            color: Colors.white54,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                    
                    const Spacer(),
                    
                    // Auteur
                    if (photo.author != null) ...[
                      Row(
                        children: [
                          const Icon(
                            Icons.person,
                            size: 14,
                            color: Colors.white54,
                          ),
                          const SizedBox(width: 4),
                          Text(
                            photo.author!,
                            style: const TextStyle(
                              color: Colors.white54,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
                
                const SizedBox(height: 16),
                
                // Boutons d'action
                Row(
                  children: [
                    // Bouton Info détaillée
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _showDetailDialog(context, photo),
                        icon: const Icon(Icons.info_outline, size: 18),
                        label: const Text('Détails'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white.withValues(alpha: 0.2),
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 8),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      ),
                    ),
                    
                    const SizedBox(width: 12),
                    
                    // Bouton Télécharger
                    ElevatedButton(
                      onPressed: () => _downloadPhoto(photo),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.all(8),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      child: const Icon(Icons.download, size: 18),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _toggleOverlays() {
    setState(() {
      _showAppBar = !_showAppBar;
    });
  }

  void _toggleFavorite() {
    setState(() {
      _isFavorite = !_isFavorite;
    });
    
    // Afficher un message
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(_isFavorite 
          ? 'Photo ajoutée aux favoris' 
          : 'Photo retirée des favoris'
        ),
        backgroundColor: _isFavorite ? AppColors.success : AppColors.warning,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  void _sharePhoto(PhotoModel photo) {
    String shareText = photo.title;
    if (photo.description.isNotEmpty) {
      shareText += '\n\n${photo.description}';
    }
    shareText += '\n\nVia l\'application officielle du Président RCA';
    
    Share.share(
      shareText,
      subject: photo.title,
    );
  }

  void _downloadPhoto(PhotoModel photo) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: const Text('Téléchargement de la photo...'),
        backgroundColor: AppColors.info,
        action: SnackBarAction(
          label: 'OK',
          textColor: Colors.white,
          onPressed: () {},
        ),
      ),
    );
    
    // TODO: Implémenter le téléchargement de la photo
  }

  void _showDetailDialog(BuildContext context, PhotoModel photo) {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.cardBackground(context),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Container(
        padding: const EdgeInsets.all(20),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.8,
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Handle bar
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: AppColors.border(context),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            
            const SizedBox(height: 20),
            
            Text(
              'Informations détaillées',
              style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary(context),
              ),
            ),
            
            const SizedBox(height: 16),
            
            _buildDetailRow('Titre', photo.title),
            if (photo.description.isNotEmpty)
              _buildDetailRow('Description', photo.description),
            if (photo.category != null)
              _buildDetailRow('Catégorie', photo.category!.name),
            if (photo.author != null)
              _buildDetailRow('Auteur', photo.author!),
            _buildDetailRow('Date de publication', 
              AppDateUtils.formatDate(AppDateUtils.parseDate(photo.publishedAt ?? photo.createdAt)!)),
            _buildDetailRow('Ajouté le', 
              AppDateUtils.formatDate(AppDateUtils.parseDate(photo.createdAt)!)),
            
            const SizedBox(height: 20),
          ],
        ),
      ),
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 100,
            child: Text(
              label,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: AppColors.textSecondary(context),
              ),
            ),
          ),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                color: AppColors.textPrimary(context),
              ),
            ),
          ),
        ],
      ),
    );
  }
}