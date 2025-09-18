import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/speech_model.dart';
import '../common/highlighted_text.dart';

class SpeechCard extends StatelessWidget {
  final SpeechModel speech;
  final VoidCallback? onTap;
  final bool showCategory;
  final String? highlightQuery;

  const SpeechCard({
    super.key,
    required this.speech,
    this.onTap,
    this.showCategory = true,
    this.highlightQuery,
  });

  Future<void> _shareSpeech(SpeechModel speech) async {
    final String text = '''${speech.title}
    
${speech.excerpt ?? ''}

Lu le ${_formatDate(speech.speechDate)}${speech.location != null ? ' à ${speech.location}' : ''}''';
    
    await Share.share(text);
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shadowColor: AppColors.primaryBlue.withOpacity(0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // En-tête avec catégorie et date
              Row(
                children: [
                  if (showCategory && speech.category != null)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        speech.category.name,
                        style: const TextStyle(
                          color: AppColors.primaryBlue,
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  const Spacer(),
                  Text(
                    _formatDate(speech.speechDate),
                    style: TextStyle(
                      color: AppColors.textLight(context),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Titre
              HighlightedText(
                text: speech.title,
                query: highlightQuery,
                style: TextStyle(
                  color: AppColors.textPrimary(context),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  height: 1.3,
                ),
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
              ),
              
              const SizedBox(height: 8),
              
              // Extrait
              if (speech.excerpt != null && speech.excerpt!.isNotEmpty)
                Text(
                  speech.excerpt!,
                  style: TextStyle(
                    color: AppColors.textSecondary(context),
                    fontSize: 14,
                    height: 1.4,
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              
              const SizedBox(height: 12),
              
              // Informations supplémentaires
              Row(
                children: [
                  // Lieu
                  if (speech.location != null && speech.location!.isNotEmpty)
                    Expanded(
                      child: Row(
                        children: [
                          Icon(
                            Icons.location_on,
                            color: AppColors.textLight(context),
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              speech.location!,
                              style: TextStyle(
                                color: AppColors.textLight(context),
                                fontSize: 12,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  const SizedBox(width: 16),
                  
                  // Type d'événement
                  if (speech.eventType != null && speech.eventType!.isNotEmpty)
                    Expanded(
                      child: Row(
                        children: [
                          Icon(
                            Icons.event,
                            color: AppColors.textLight(context),
                            size: 16,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              speech.eventType ?? '',
                              style: TextStyle(
                                color: AppColors.textLight(context),
                                fontSize: 12,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              // Actions
              Row(
                children: [
                  // Indicateur mis en avant
                  if (speech.isFeatured)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.secondaryYellow.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.star,
                            color: AppColors.secondaryYellow,
                            size: 14,
                          ),
                          SizedBox(width: 4),
                          Text(
                            'Mis en avant',
                            style: TextStyle(
                              color: AppColors.secondaryYellow,
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  
                  const Spacer(),
                  
                  // Boutons d'action
                  Row(
                    children: [
                      // Audio
                      if (speech.audioUrl != null)
                        IconButton(
                          onPressed: () {
                            // TODO: Implémenter la lecture audio
                          },
                          icon: const Icon(
                            Icons.play_circle_outline,
                            color: AppColors.primaryBlue,
                            size: 24,
                          ),
                          tooltip: 'Écouter',
                        ),
                      
                      // Vidéo
                      if (speech.videoUrl != null)
                        IconButton(
                          onPressed: () {
                            // TODO: Implémenter la lecture vidéo
                          },
                          icon: const Icon(
                            Icons.video_library,
                            color: AppColors.primaryBlue,
                            size: 24,
                          ),
                          tooltip: 'Regarder',
                        ),
                      
                      // Partager
                      IconButton(
                        onPressed: () => _shareSpeech(speech),
                        icon: const Icon(
                          Icons.share,
                          color: AppColors.primaryBlue,
                          size: 24,
                        ),
                        tooltip: 'Partager',
                      ),
                    ],
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd MMM yyyy', 'fr_FR').format(date);
    } catch (e) {
      return dateString;
    }
  }
}
