import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/speech_model.dart';
import '../../blocs/speeches/speeches_bloc.dart';
import '../cards/speech_card.dart';
import 'search_delegate.dart';

class SpeechesSearchDelegate extends BaseSearchDelegate<SpeechModel?> {
  SpeechesSearchDelegate() : super(searchHint: 'Rechercher dans les discours...');

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return buildEmptyResults('Entrez un terme de recherche');
    }

    // Utiliser le bloc existant ou en créer un nouveau
    final bloc = context.read<SpeechesBloc>();
    
    // Déclencher la recherche côté client
    if (bloc.state is! SpeechesLoading) {
      bloc.add(SearchSpeechesEvent(query: query));
    }

    return BlocBuilder<SpeechesBloc, SpeechesState>(
      builder: (context, state) {
        if (state is SpeechesLoading) {
          return buildLoading();
        }

        if (state is SpeechesError) {
          return buildErrorWidget(
            state.message,
            () => bloc.add(SearchSpeechesEvent(query: query)),
          );
        }

        if (state is SpeechesLoaded) {
          // Le filtrage est déjà fait dans le bloc
          if (state.speeches.isEmpty) {
            return buildEmptyResults('Aucun discours trouvé pour "$query"');
          }

          return ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: state.speeches.length,
            itemBuilder: (context, index) {
              final speech = state.speeches[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 16),
                child: SpeechCard(
                  speech: speech,
                  onTap: () {
                    close(context, speech);
                    Navigator.pushNamed(
                      context,
                      '/speech-detail',
                      arguments: speech,
                    );
                  },
                  highlightQuery: query,
                ),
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
      'Nation',
      'Développement',
      'Paix',
      'Unité',
      'Réconciliation',
      'Économie',
      'Éducation',
      'Jeunesse',
      'Femmes',
      'Agriculture',
      'Sécurité',
      'Démocratie',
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