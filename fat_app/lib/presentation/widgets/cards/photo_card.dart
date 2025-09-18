import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../../data/models/photo_model.dart';
import '../../../core/constants/colors.dart';
import '../../../core/utils/date_utils.dart';
import '../common/highlighted_text.dart';

class PhotoCard extends StatelessWidget {
  final PhotoModel photo;
  final VoidCallback? onTap;
  final String? highlightQuery;

  const PhotoCard({
    super.key,
    required this.photo,
    this.onTap,
    this.highlightQuery,
  });

  @override
  Widget build(BuildContext context) {
    // Choisir la meilleure URL disponible (miniature si fournie, sinon l'image principale)
    final String imageUrlToUse =
        (photo.thumbnailUrl != null && photo.thumbnailUrl!.isNotEmpty)
            ? photo.thumbnailUrl!
            : photo.imageUrl;

    // Certains CDN (ex: Facebook scontent) filtrent selon l'User-Agent/Referer.
    final Map<String, String> httpHeaders = {
      'User-Agent':
          'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/124.0 Safari/537.36',
      'Accept': 'image/avif,image/webp,image/apng,image/*,*/*;q=0.8',
      // Referer facultatif mais utile pour certains hôtes
      'Referer': 'https://www.facebook.com/',
      'Accept-Language': 'fr-FR,fr;q=0.9,en-US;q=0.8,en;q=0.7',
      'Connection': 'keep-alive',
    };

    return Card(
      elevation: 4,
      shadowColor: AppColors.primaryBlue.withValues(alpha: 0.2),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Image
            Expanded(
              child: ClipRRect(
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                ),
                child: Stack(
                  children: [
                    if (imageUrlToUse.isEmpty)
                      Container(
                        color: AppColors.border(context),
                        alignment: Alignment.center,
                        child: const Icon(
                          Icons.photo_library,
                          color: AppColors.primaryBlue,
                          size: 40,
                        ),
                      )
                    else
                      CachedNetworkImage(
                        imageUrl: imageUrlToUse,
                        fit: BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        httpHeaders: httpHeaders,
                        placeholder: (context, url) => Container(
                          color: AppColors.border(context),
                          child: const Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primaryBlue,
                            ),
                          ),
                        ),
                        errorWidget: (context, url, error) => Container(
                          color: AppColors.border(context),
                          alignment: Alignment.center,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Icon(
                                Icons.broken_image_outlined,
                                color: AppColors.primaryBlue,
                                size: 40,
                              ),
                              const SizedBox(height: 6),
                              Text(
                                'Image indisponible',
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                      color: AppColors.primaryBlue,
                                      fontWeight: FontWeight.w600,
                                    ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              // Affiche un petit message technique en debug pour comprendre les erreurs CDN
                              Text(
                                '${error}'.split('\n').first,
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: AppColors.textLight(context),
                                      fontSize: 10,
                                    ),
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      ),
                    
                    // Overlay avec effet hover
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withValues(alpha: 0.1),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            // Contenu
            Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Titre
                  HighlightedText(
                    text: photo.title,
                    query: highlightQuery,
                    style: Theme.of(context).textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: AppColors.textPrimary(context),
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  
                  const SizedBox(height: 4),
                  
                  // Description
                  if (photo.description.isNotEmpty) ...[
                    Text(
                      photo.description,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.textSecondary(context),
                      ),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const SizedBox(height: 8),
                  ],
                  
                  // Footer
                  Row(
                    children: [
                      Icon(
                        Icons.access_time,
                        size: 12,
                        color: AppColors.textLight(context),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        AppDateUtils.timeAgo(AppDateUtils.parseDate(photo.publishedAt) ?? DateTime.now()),
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textLight(context),
                        ),
                      ),
                      const Spacer(),
                      if (photo.author != null) ...[
                        Icon(
                          Icons.person,
                          size: 12,
                          color: AppColors.textLight(context),
                        ),
                        const SizedBox(width: 4),
                        Text(
                          photo.author!,
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.textLight(context),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ],
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
