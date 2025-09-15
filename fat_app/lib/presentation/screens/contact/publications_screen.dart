import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:dio/dio.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/constants/colors.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/constants/api_config.dart';
import '../../../core/errors/exceptions.dart';
import '../../../data/services/api_service.dart';
import '../../../data/models/publication_model.dart';
import '../../widgets/common/custom_app_bar.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/pdf_thumbnail_preview.dart';
import '../../widgets/common/loading_widget.dart';

class PublicationsScreen extends StatefulWidget {
  const PublicationsScreen({super.key});

  @override
  State<PublicationsScreen> createState() => _PublicationsScreenState();
}

class _PublicationsScreenState extends State<PublicationsScreen> {
  late ApiService _apiService;
  List<PublicationModel> _publications = [];
  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    final dio = Dio();
    dio.options.baseUrl = ApiConfig.getCurrentBaseUrl();
    dio.options.connectTimeout = ApiConfig.connectionTimeout;
    dio.options.receiveTimeout = ApiConfig.receiveTimeout;
    dio.options.headers.addAll(ApiConfig.defaultHeaders);
    _apiService = ApiService(dio);
    _loadPublications();
  }

  Future<void> _loadPublications() async {
    setState(() {
      _isLoading = true;
      _error = null;
    });

    try {
      final publications = await _apiService.getPublications();
      if (!mounted) return;
      setState(() {
        _publications = publications;
        _isLoading = false;
      });
    } on ServerException catch (e) {
      if (!mounted) return;
      setState(() {
        _error = e.message;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;
      setState(() {
        _error = 'Une erreur inattendue est survenue.';
        _isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Publications'),
      body: _buildContent(),
    );
  }

  Widget _buildContent() {
    if (_isLoading) {
      return const Center(child: LoadingWidget());
    }

    if (_error != null) {
      return _buildErrorState();
    }

    if (_publications.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: [
        // Header info
        Container(
          margin: const EdgeInsets.all(16),
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            gradient: AppColors.primaryGradient,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Publications Officielles',
                      style: TextStyle(
                        color: AppColors.pureWhite,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Consultez et téléchargez les publications officielles de la Présidence.',
                      style: const TextStyle(
                        color: AppColors.pureWhite,
                        fontSize: 14,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.library_books,
                color: AppColors.pureWhite,
                size: 32,
              ),
            ],
          ),
        ),
        
        // Publications list
        Expanded(
          child: RefreshIndicator(
            onRefresh: _loadPublications,
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              itemCount: _publications.length,
              itemBuilder: (context, index) {
                final publication = _publications[index];
                return _buildPublicationCard(publication);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPublicationCard(PublicationModel publication) {
    // Construire l'URL complète du PDF
    String pdfUrl = publication.filePath;
    debugPrint('URL du fichier PDF original: $pdfUrl');
    
    if (!pdfUrl.startsWith('http')) {
      final baseUrl = ApiConfig.getCurrentBaseUrl();
      debugPrint('URL de base de l\'API: $baseUrl');
      pdfUrl = '$baseUrl$pdfUrl';
    }
    
    pdfUrl = pdfUrl.replaceAll(RegExp(r'(?<!:)/+'), '/');
    debugPrint('URL complète du PDF après formatage: $pdfUrl');

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: AppColors.cardBackground(context),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border(context)),
        boxShadow: [
          BoxShadow(
            color: AppColors.primaryBlue.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Aperçu PDF
          ClipRRect(
            borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
            child: SizedBox(
              height: 200,
              child: PdfThumbnailPreview(
                pdfUrl: pdfUrl,
                height: 200,
                width: double.infinity,
                fit: BoxFit.cover,
                onTap: () => _downloadPublication(publication),
                placeholder: Container(
                  color: Colors.grey[200],
                  child: const Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CircularProgressIndicator(),
                        SizedBox(height: 8),
                        Text('Chargement de l\'aperçu...', 
                          style: TextStyle(color: Colors.grey, fontSize: 12)),
                      ],
                    ),
                  ),
                ),
                errorWidget: Container(
                  color: Colors.grey[100],
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.picture_as_pdf, size: 36, color: Colors.grey[400]),
                      const SizedBox(height: 8),
                      const Text('Aperçu non disponible', 
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // Détails de la publication
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: AppColors.primaryBlue.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Icon(
                        Icons.picture_as_pdf,
                        color: AppColors.primaryBlue,
                        size: 20,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            publication.title,
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary(context),
                            ),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                          if (publication.formattedDate.isNotEmpty) ...[
                            const SizedBox(height: 4),
                            Text(
                              publication.formattedDate,
                              style: TextStyle(
                                fontSize: 12,
                                color: AppColors.textSecondary(context),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                
                if (publication.description != null && publication.description!.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(
                    publication.description!,
                    style: TextStyle(
                      fontSize: 14,
                      color: AppColors.textSecondary(context),
                      height: 1.4,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
                
                const SizedBox(height: 16),
                
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () => _downloadPublication(publication),
                        icon: const Icon(Icons.download, size: 20),
                        label: const Text('Télécharger PDF'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primaryBlue,
                          foregroundColor: AppColors.pureWhite,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    IconButton(
                      onPressed: () => _sharePublication(publication),
                      icon: const Icon(Icons.share),
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.cardBackground(context),
                        foregroundColor: AppColors.primaryBlue,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                          side: BorderSide(color: AppColors.border(context)),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildErrorState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.error_outline,
              size: 64,
              color: AppColors.error,
            ),
            const SizedBox(height: 16),
            Text(
              'Erreur de chargement',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              _error ?? 'Impossible de charger les publications. Vérifiez votre connexion internet.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadPublications,
              icon: const Icon(Icons.refresh),
              label: const Text('Réessayer'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: AppColors.pureWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.library_books,
              size: 64,
              color: AppColors.textSecondary(context),
            ),
            const SizedBox(height: 16),
            Text(
              'Aucune publication disponible',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary(context),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Les publications officielles apparaîtront ici.',
              style: TextStyle(
                fontSize: 14,
                color: AppColors.textSecondary(context),
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: _loadPublications,
              icon: const Icon(Icons.refresh),
              label: const Text('Actualiser'),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primaryBlue,
                foregroundColor: AppColors.pureWhite,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _downloadPublication(PublicationModel publication) async {
    try {
      final url = await _apiService.getPublicationDownloadUrl(publication.id);
      final uri = Uri.parse(url);
      
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
        
        AppUtils.showSnackBar(
          context,
          'Téléchargement de "${publication.title}" en cours...',
          backgroundColor: AppColors.success,
        );
      } else {
        throw Exception('Impossible d\'ouvrir le lien de téléchargement');
      }
    } catch (e) {
      AppUtils.showSnackBar(
        context,
        'Erreur lors du téléchargement: ${e.toString()}',
        backgroundColor: AppColors.error,
      );
    }
  }

  Future<void> _sharePublication(PublicationModel publication) async {
    try {
      final url = await _apiService.getPublicationDownloadUrl(publication.id);
      final text = 'Consultez la publication: ${publication.title}\n\n$url';
      
      await Share.share(text, subject: publication.title);
    } catch (e) {
      if (!mounted) return;
      AppUtils.showSnackBar(
        context,
        'Erreur lors du partage: ${e.toString()}',
        backgroundColor: AppColors.error,
      );
    }
  }
}
