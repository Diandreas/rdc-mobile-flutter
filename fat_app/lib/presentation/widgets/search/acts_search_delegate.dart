import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/social_link_model.dart';
import '../../../data/services/social_links_service.dart';
import '../../../core/constants/api_config.dart';
import '../../../core/utils/either.dart';
import 'search_delegate.dart';
import 'package:dio/dio.dart';

class ActsSearchDelegate extends BaseSearchDelegate<SocialLinkModel?> {
  final SocialLinksService _socialLinksService;

  ActsSearchDelegate()
    : _socialLinksService = SocialLinksService(_createDio()),
      super(searchHint: 'Rechercher dans les actes...');

  static Dio _createDio() {
    final dio = Dio();
    dio.options.baseUrl = ApiConfig.getCurrentBaseUrl();
    dio.options.connectTimeout = ApiConfig.connectionTimeout;
    dio.options.receiveTimeout = ApiConfig.receiveTimeout;
    dio.options.headers.addAll(ApiConfig.defaultHeaders);
    return dio;
  }

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return buildEmptyResults('Entrez un terme de recherche');
    }

    return FutureBuilder<Either<String, List<SocialLinkModel>>>(
      future: _socialLinksService.searchActs(query),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return buildLoading();
        }

        if (snapshot.hasError) {
          return buildErrorWidget(
            'Erreur de recherche: ${snapshot.error}',
            () => showResults(context),
          );
        }

        if (snapshot.hasData) {
          return snapshot.data!.fold(
            (error) => buildErrorWidget(error, () => showResults(context)),
            (acts) {
              if (acts.isEmpty) {
                return buildEmptyResults('Aucun acte trouvé pour "$query"');
              }

              return ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: acts.length,
                itemBuilder: (context, index) {
                  final act = acts[index];
                  return Card(
                    margin: const EdgeInsets.only(bottom: 12),
                    child: ListTile(
                      leading: CircleAvatar(
                        backgroundColor: Theme.of(context).primaryColor,
                        child: Icon(
                          _getActIcon(act.id.toString()),
                          color: Colors.white,
                        ),
                      ),
                      title: Text(
                        act.title,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        act.description ?? 'Aucune description',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: const Icon(Icons.arrow_forward_ios),
                      onTap: () {
                        close(context, act);
                        Navigator.pushNamed(
                          context,
                          '/act-detail',
                          arguments: act,
                        );
                      },
                    ),
                  );
                },
              );
            },
          );
        }

        return buildEmptyResults('Entrez un terme de recherche');
      },
    );
  }

  @override
  Widget buildSuggestions(BuildContext context) {
    if (query.isEmpty) {
      return _buildSearchSuggestions();
    }

    return buildResults(context);
  }

  Widget _buildSearchSuggestions() {
    final suggestions = [
      'Décret',
      'Arrêté',
      'Ordonnance',
      'Décision',
      'Nomination',
      'Promotion',
      'Mutation',
      'Création',
      'Modification',
      'Abrogation',
      'Conseil des ministres',
      'Administration',
    ];

    return ListView.builder(
      itemCount: suggestions.length,
      itemBuilder: (context, index) {
        final suggestion = suggestions[index];
        return ListTile(
          leading: const Icon(Icons.history),
          title: Text(suggestion),
          onTap: () {
            query = suggestion;
            showResults(context);
          },
        );
      },
    );
  }

  IconData _getActIcon(String actType) {
    switch (actType) {
      case '1':
        return Icons.description; // Décrets
      case '2':
        return Icons.assignment; // Arrêtés
      case '3':
        return Icons.article; // Ordonnances
      case '4':
        return Icons.assignment_ind; // Décisions
      default:
        return Icons.description;
    }
  }
}