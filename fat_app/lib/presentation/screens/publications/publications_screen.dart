import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/widgets/error_widget.dart' as app_error;
import '../../../data/models/publication_model.dart';
import '../../blocs/publications/publications_bloc.dart';
import '../../blocs/publications/publications_event.dart';
import '../../blocs/publications/publications_state.dart';
import '../../widgets/common/loading_widget.dart';
import '../../../core/constants/api_config.dart';
import '../../widgets/pdf_thumbnail_preview.dart';

class PublicationsScreen extends StatefulWidget {
  const PublicationsScreen({super.key});

  @override
  State<PublicationsScreen> createState() => _PublicationsScreenState();
}

class _PublicationsScreenState extends State<PublicationsScreen> {
  @override
  void initState() {
    super.initState();
    context.read<PublicationsBloc>().add(LoadPublications());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Publications'),
      ),
      body: BlocBuilder<PublicationsBloc, PublicationsState>(
        builder: (context, state) {
          if (state is PublicationsInitial || state is PublicationsLoading) {
            return const LoadingWidget();
          } else if (state is PublicationsLoaded) {
            return _buildPublicationsList(state.publications);
          } else if (state is PublicationsError) {
            return app_error.ErrorWidget(
              message: state.message,
              onRetry: () {
                context.read<PublicationsBloc>().add(LoadPublications());
              },
            );
          }
          return const SizedBox();
        },
      ),
    );
  }

  Widget _buildPdfPreview(String pdfUrl, PublicationModel publication) {
    return PdfThumbnailPreview(
      pdfUrl: pdfUrl,
      width: double.infinity,
      height: 260,
      fit: BoxFit.contain,
      onTap: () {
        _downloadPublication(publication);
      },
      placeholder: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: const [
            Icon(Icons.picture_as_pdf, size: 50, color: Colors.grey),
            SizedBox(height: 8),
            Text('Chargement de l\'aperçu...'),
          ],
        ),
      ),
      errorWidget: const Center(
        child: Icon(Icons.picture_as_pdf, size: 50, color: Colors.grey),
      ),
    );
  }

  Widget _buildPublicationsList(List<PublicationModel> publications) {
    if (publications.isEmpty) {
      return const Center(
        child: Text('Aucune publication disponible'),
      );
    }

    return RefreshIndicator(
      onRefresh: () async {
        context.read<PublicationsBloc>().add(RefreshPublications());
      },
      child: ListView.builder(
        itemCount: publications.length,
        itemBuilder: (context, index) {
          final publication = publications[index];
          // Construire l'URL complète du PDF
          String pdfUrl = publication.filePath;
          if (!pdfUrl.startsWith('http')) {
            pdfUrl = '${ApiConfig.getCurrentBaseUrl()}$pdfUrl';
          }
          pdfUrl = pdfUrl.replaceAll(RegExp(r'(?<!:)/+'), '/');

          final fileName = publication.filePath.split('/').isNotEmpty
              ? publication.filePath.split('/').last
              : publication.title;

          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ClipRRect(
                  borderRadius: const BorderRadius.vertical(top: Radius.circular(12)),
                  child: SizedBox(
                    height: 260,
                    child: publication.previewImageUrl != null && publication.previewImageUrl!.isNotEmpty
                        ? Image.network(
                            publication.previewImageUrl!,
                            width: double.infinity,
                            height: 260,
                            fit: BoxFit.cover,
                            headers: publication.httpHeaders,
                            loadingBuilder: (context, child, loadingProgress) {
                              if (loadingProgress == null) return child;
                              return const Center(child: CircularProgressIndicator());
                            },
                            errorBuilder: (context, error, stackTrace) {
                              return _buildPdfPreview(pdfUrl, publication);
                            },
                          )
                        : _buildPdfPreview(pdfUrl, publication),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 12, 12, 6),
                  child: Text(
                    publication.title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.w600,
                        ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
                  child: Text(
                    fileName,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodySmall,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 0, 12, 14),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        icon: const Icon(Icons.picture_as_pdf),
                        label: const Text('Ouvrir le PDF'),
                        onPressed: () => _downloadPublication(publication),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _downloadPublication(PublicationModel publication) async {
    // Construire la même URL complète que pour l'aperçu
    String pdfUrl = publication.filePath;
    if (!pdfUrl.startsWith('http')) {
      pdfUrl = '${ApiConfig.getCurrentBaseUrl()}$pdfUrl';
    }
    pdfUrl = pdfUrl.replaceAll(RegExp(r'(?<!:)/+'), '/');
    final Uri url = Uri.parse(pdfUrl);
    try {
      // Pour le web, on ouvre le PDF dans un nouvel onglet
      await launchUrl(
        url,
        webOnlyWindowName: '_blank',
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Impossible d\'ouvrir le fichier PDF'),
            duration: Duration(seconds: 2),
          ),
        );
      }
    }
  }
}
