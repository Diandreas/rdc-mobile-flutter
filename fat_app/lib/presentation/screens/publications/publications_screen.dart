import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../core/widgets/error_widget.dart' as app_error;
import '../../../data/models/publication_model.dart';
import '../../blocs/publications/publications_bloc.dart';
import '../../blocs/publications/publications_event.dart';
import '../../blocs/publications/publications_state.dart';
import '../../widgets/common/loading_widget.dart';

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
          return Card(
            margin: const EdgeInsets.all(8.0),
            child: ListTile(
              title: Text(publication.title),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (publication.description != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4.0),
                      child: Text(publication.description!),
                    ),
                  Text(
                    'Date de publication: ${publication.formattedDate}',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
              trailing: ElevatedButton.icon(
                icon: const Icon(Icons.picture_as_pdf),
                label: const Text('PDF'),
                onPressed: () {
                  _downloadPublication(publication);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Theme.of(context).colorScheme.onPrimary,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _downloadPublication(PublicationModel publication) async {
    final Uri url = Uri.parse(publication.filePath);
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
