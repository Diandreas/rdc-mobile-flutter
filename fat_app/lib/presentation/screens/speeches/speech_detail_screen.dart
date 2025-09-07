import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/constants/colors.dart';
import '../../../data/models/speech_model.dart';
import '../../blocs/speeches/speech_detail_bloc.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as custom_error;

class SpeechDetailScreen extends StatefulWidget {
  final SpeechModel speech;

  const SpeechDetailScreen({
    super.key,
    required this.speech,
  });

  @override
  State<SpeechDetailScreen> createState() => _SpeechDetailScreenState();
}

class _SpeechDetailScreenState extends State<SpeechDetailScreen> {
  @override
  void initState() {
    super.initState();
    // Charger les détails complets du discours
    context.read<SpeechDetailBloc>().add(LoadSpeechDetailEvent(widget.speech.id));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: BlocConsumer<SpeechDetailBloc, SpeechDetailState>(
        listener: (context, state) {
          if (state is SpeechDetailError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is SpeechDetailLoading) {
            return const LoadingWidget();
          }

          if (state is SpeechDetailError) {
            return custom_error.ErrorWidget(
              message: state.message,
              onRetry: () {
                context.read<SpeechDetailBloc>().add(LoadSpeechDetailEvent(widget.speech.id));
              },
            );
          }

          final speech = state is SpeechDetailLoaded ? state.speech : widget.speech;

          return CustomScrollView(
            slivers: [
              // App Bar avec image de fond
              SliverAppBar(
                expandedHeight: 300,
                pinned: true,
                backgroundColor: AppColors.primaryBlue,
                flexibleSpace: FlexibleSpaceBar(
                  background: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Image de fond ou gradient
                      Container(
                        decoration: const BoxDecoration(
                          gradient: AppColors.headerGradient,
                        ),
                      ),
                      
                      // Overlay avec contenu
                      Positioned(
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: Container(
                          padding: const EdgeInsets.all(20),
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
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // Catégorie - Fixed
                              if (speech.category != null)
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 6,
                                  ),
                                  decoration: BoxDecoration(
                                    color: AppColors.pureWhite.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Text(
                                    speech.category.name,
                                    style: const TextStyle(
                                      color: AppColors.pureWhite,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              
                              const SizedBox(height: 12),
                              
                              // Titre
                              Text(
                                speech.title,
                                style: const TextStyle(
                                  color: AppColors.pureWhite,
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  height: 1.3,
                                ),
                              ),
                              
                              const SizedBox(height: 8),
                              
                              // Date et lieu
                              Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_today,
                                    color: AppColors.pureWhite,
                                    size: 16,
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    _formatDate(speech.speechDate),
                                    style: const TextStyle(
                                      color: AppColors.pureWhite,
                                      fontSize: 14,
                                    ),
                                  ),
                                  if (speech.location.isNotEmpty) ...[
                                    const SizedBox(width: 16),
                                    const Icon(
                                      Icons.location_on,
                                      color: AppColors.pureWhite,
                                      size: 16,
                                    ),
                                    const SizedBox(width: 8),
                                    Expanded(
                                      child: Text(
                                        speech.location,
                                        style: const TextStyle(
                                          color: AppColors.pureWhite,
                                          fontSize: 14,
                                        ),
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back, color: AppColors.pureWhite),
                  onPressed: () => Navigator.pop(context),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.share, color: AppColors.pureWhite),
                    onPressed: () => _shareSpeech(speech),
                  ),
                  IconButton(
                    icon: const Icon(Icons.more_vert, color: AppColors.pureWhite),
                    onPressed: () => _showMoreOptions(context, speech),
                  ),
                ],
              ),
              
              // Contenu du discours
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Informations supplémentaires
                      if (speech.eventType.isNotEmpty) ...[
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.cardBackground,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: AppColors.primaryBlue.withValues(alpha: 0.1),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.event,
                                color: AppColors.primaryBlue,
                                size: 24,
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      'Type d\'événement',
                                      style: TextStyle(
                                        color: AppColors.textLight,
                                        fontSize: 12,
                                      ),
                                    ),
                                    Text(
                                      speech.eventType,
                                      style: const TextStyle(
                                        color: AppColors.textPrimary,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 20),
                      ],
                      
                      // Extrait
                      if (speech.excerpt.isNotEmpty) ...[
                        const Text(
                          'Extrait',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: AppColors.primaryBlue.withValues(alpha: 0.05),
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: AppColors.primaryBlue.withValues(alpha: 0.1),
                            ),
                          ),
                          child: Text(
                            speech.excerpt,
                            style: const TextStyle(
                              color: AppColors.textSecondary,
                              fontSize: 16,
                              height: 1.6,
                              fontStyle: FontStyle.italic,
                            ),
                          ),
                        ),
                        const SizedBox(height: 24),
                      ],
                      
                      // Contenu complet
                      const Text(
                        'Discours complet',
                        style: TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        speech.content,
                        style: const TextStyle(
                          color: AppColors.textPrimary,
                          fontSize: 16,
                          height: 1.6,
                        ),
                      ),
                      
                      const SizedBox(height: 32),
                      
                      // Actions
                      if (speech.audioUrl != null || speech.videoUrl != null) ...[
                        const Text(
                          'Écouter / Regarder',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Row(
                          children: [
                            if (speech.audioUrl != null)
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () => _playAudio(speech.audioUrl!),
                                  icon: const Icon(Icons.play_circle_outline),
                                  label: const Text('Écouter'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.primaryBlue,
                                    foregroundColor: AppColors.pureWhite,
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              ),
                            if (speech.audioUrl != null && speech.videoUrl != null)
                              const SizedBox(width: 16),
                            if (speech.videoUrl != null)
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () => _playVideo(speech.videoUrl!),
                                  icon: const Icon(Icons.video_library),
                                  label: const Text('Regarder'),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.accentRed,
                                    foregroundColor: AppColors.pureWhite,
                                    padding: const EdgeInsets.symmetric(vertical: 16),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(8),
                                    ),
                                  ),
                                ),
                              ),
                          ],
                        ),
                        const SizedBox(height: 32),
                      ],
                      
                      // Tags
                      if (speech.tags != null && speech.tags!.isNotEmpty) ...[
                        const Text(
                          'Mots-clés',
                          style: TextStyle(
                            color: AppColors.textPrimary,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: speech.tags!.map((tag) {
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 12,
                                vertical: 6,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primaryBlue.withValues(alpha: 0.1),
                                borderRadius: BorderRadius.circular(20),
                                border: Border.all(
                                  color: AppColors.primaryBlue.withValues(alpha: 0.3),
                                ),
                              ),
                              child: Text(
                                tag.name,
                                style: const TextStyle(
                                  color: AppColors.primaryBlue,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 32),
                      ],
                      
                      // Informations de publication
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: AppColors.cardBackground,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: AppColors.border),
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.info_outline,
                              color: AppColors.textLight,
                              size: 20,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Informations',
                                    style: TextStyle(
                                      color: AppColors.textPrimary,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    'Publié le ${_formatDate(speech.createdAt)}',
                                    style: const TextStyle(
                                      color: AppColors.textLight,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd MMMM yyyy', 'fr_FR').format(date);
    } catch (e) {
      return dateString;
    }
  }

  void _shareSpeech(SpeechModel speech) {
    final shareText = '''
Discours: ${speech.title}

${speech.excerpt}

Lisez le discours complet sur l'application officielle du Président Faustin Archange Touadéra.
''';
    
    Share.share(shareText, subject: speech.title);
  }

  void _showMoreOptions(BuildContext context, SpeechModel speech) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(20),
            topRight: Radius.circular(20),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: 12),
              decoration: BoxDecoration(
                color: AppColors.textLight,
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.share, color: AppColors.primaryBlue),
              title: const Text('Partager'),
              onTap: () {
                Navigator.pop(context);
                _shareSpeech(speech);
              },
            ),
            ListTile(
              leading: const Icon(Icons.bookmark_border, color: AppColors.primaryBlue),
              title: const Text('Sauvegarder'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implémenter la sauvegarde
              },
            ),
            ListTile(
              leading: const Icon(Icons.download, color: AppColors.primaryBlue),
              title: const Text('Télécharger'),
              onTap: () {
                Navigator.pop(context);
                // TODO: Implémenter le téléchargement
              },
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  void _playAudio(String audioUrl) async {
    try {
      if (await canLaunchUrl(Uri.parse(audioUrl))) {
        await launchUrl(Uri.parse(audioUrl));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Impossible de lire l\'audio'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }

  void _playVideo(String videoUrl) async {
    try {
      if (await canLaunchUrl(Uri.parse(videoUrl))) {
        await launchUrl(Uri.parse(videoUrl));
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Impossible de lire la vidéo'),
            backgroundColor: AppColors.error,
          ),
        );
      }
    }
  }
}
