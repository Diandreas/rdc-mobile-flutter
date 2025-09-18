import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/models/news_model.dart';
import '../../blocs/news/news_bloc.dart';
import '../cards/news_card.dart';
import 'search_delegate.dart';

class NewsSearchDelegate extends BaseSearchDelegate<NewsModel?> {
  NewsSearchDelegate() : super(searchHint: 'Rechercher dans les actualités...');

  @override
  Widget buildResults(BuildContext context) {
    if (query.isEmpty) {
      return buildEmptyResults('Entrez un terme de recherche');
    }

    return BlocProvider.value(
      value: context.read<NewsBloc>()..add(SearchNewsEvent(query: query)),
      child: BlocBuilder<NewsBloc, NewsState>(
        builder: (context, state) {
          if (state is NewsLoading) {
            return buildLoading();
          }

          if (state is NewsError) {
            return buildErrorWidget(
              state.message,
              () => context.read<NewsBloc>().add(SearchNewsEvent(query: query)),
            );
          }

          if (state is NewsLoaded) {
            if (state.news.isEmpty) {
              return buildEmptyResults('Aucune actualité trouvée pour "$query"');
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: state.news.length,
              itemBuilder: (context, index) {
                final news = state.news[index];
                return Padding(
                  padding: const EdgeInsets.only(bottom: 16),
                  child: NewsCard(
                    news: news,
                    onTap: () {
                      close(context, news);
                      Navigator.pushNamed(
                        context,
                        '/news-detail',
                        arguments: news,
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
      'Politique',
      'Économie',
      'Social',
      'International',
      'Développement',
      'Investissement',
      'Education',
      'Santé',
      'Agriculture',
      'Infrastructure',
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