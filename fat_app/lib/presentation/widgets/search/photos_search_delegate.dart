import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/photo_model.dart';
import '../../blocs/photos/photos_bloc.dart';
import '../cards/photo_card.dart';
import 'search_delegate.dart';

class PhotosSearchDelegate extends BaseSearchDelegate<PhotoModel?> {
  PhotosSearchDelegate() : super(searchHint: 'Rechercher dans les photos...');

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return buildEmptyResults('Entrez un terme de recherche');
    }

    return BlocProvider.value(
      value: context.read<PhotosBloc>()..add(SearchPhotosEvent(query: query)),
      child: BlocBuilder<PhotosBloc, PhotosState>(
        builder: (context, state) {
          if (state is PhotosLoading) {
            return buildLoading();
          }

          if (state is PhotosError) {
            return buildErrorWidget(
              state.message,
              () => context.read<PhotosBloc>().add(SearchPhotosEvent(query: query)),
            );
          }

          if (state is PhotosLoaded) {
            if (state.photos.isEmpty) {
              return buildEmptyResults('Aucune photo trouvée pour "$query"');
            }

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.85,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: state.photos.length,
              itemBuilder: (context, index) {
                final photo = state.photos[index];
                return PhotoCard(
                  photo: photo,
                  onTap: () {
                    close(context, photo);
                    Navigator.pushNamed(
                      context,
                      '/photo-detail',
                      arguments: photo,
                    );
                  },
                  highlightQuery: query,
                );
              },
            );
          }

          return buildEmptyResults('Entrez un terme de recherche');
        },
      ),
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
      'Portrait officiel',
      'Cérémonie',
      'Visite',
      'Rencontre',
      'Conseil des ministres',
      'Événement',
      'Inauguration',
      'Réception',
      'Déplacement',
      'Audience',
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
}