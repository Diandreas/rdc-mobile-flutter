import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/video_model.dart';
import '../../blocs/videos/videos_bloc.dart';
import '../cards/video_card.dart';
import 'search_delegate.dart';

class VideosSearchDelegate extends BaseSearchDelegate<VideoModel?> {
  VideosSearchDelegate() : super(searchHint: 'Rechercher dans les vidéos...');

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return buildEmptyResults('Entrez un terme de recherche');
    }

    return BlocProvider.value(
      value: context.read<VideosBloc>()..add(SearchVideosEvent(query: query)),
      child: BlocBuilder<VideosBloc, VideosState>(
        builder: (context, state) {
          if (state is VideosLoading) {
            return buildLoading();
          }

          if (state is VideosError) {
            return buildErrorWidget(
              state.message,
              () => context.read<VideosBloc>().add(SearchVideosEvent(query: query)),
            );
          }

          if (state is VideosLoaded) {
            if (state.videos.isEmpty) {
              return buildEmptyResults('Aucune vidéo trouvée pour "$query"');
            }

            return GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemCount: state.videos.length,
              itemBuilder: (context, index) {
                final video = state.videos[index];
                return VideoCard(
                  video: video,
                  onTap: () {
                    close(context, video);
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
      'Discours',
      'Conférence',
      'Céremonie',
      'Visite officielle',
      'Rencontre',
      'Inauguration',
      'Entretien',
      'Allocution',
      'Présentation',
      'Interview',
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