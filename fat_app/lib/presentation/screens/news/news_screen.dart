import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../data/models/news_model.dart';
import '../../blocs/news/news_bloc.dart';
import '../../widgets/cards/news_card.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as custom_error;
import '../../widgets/common/empty_widget.dart';
import '../../../core/constants/colors.dart';

class NewsScreen extends StatefulWidget {
  const NewsScreen({super.key});

  @override
  State<NewsScreen> createState() => _NewsScreenState();
}

class _NewsScreenState extends State<NewsScreen> {
  final RefreshController _refreshController = RefreshController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadNews();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadNews() {
    context.read<NewsBloc>().add(LoadNewsEvent());
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<NewsBloc>().add(LoadMoreNewsEvent());
    }
  }

  void _onRefresh() {
    context.read<NewsBloc>().add(RefreshNewsEvent());
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Actualités'),
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: AppColors.pureWhite,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showSearchDialog(),
          ),
          IconButton(
            icon: const Icon(Icons.filter_list),
            onPressed: () => _showFilterDialog(),
          ),
        ],
      ),
      body: BlocConsumer<NewsBloc, NewsState>(
        listener: (context, state) {
          if (state is NewsError) {
            String errorMessage = state.message;
            if (errorMessage.contains('Unknown column \'views\'')) {
              errorMessage = 'Les actualités ne peuvent pas être chargées pour le moment. Le serveur nécessite une mise à jour.';
            } else if (errorMessage.contains('does not exist')) {
              errorMessage = 'Cette fonctionnalité est actuellement indisponible. Une mise à jour du serveur est nécessaire.';
            }
            print('NewsScreen Error: $errorMessage'); // Debug print
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                backgroundColor: AppColors.errorColor(context),
                duration: const Duration(seconds: 10), // Increased duration
                action: SnackBarAction(
                  label: 'OK',
                  textColor: AppColors.pureWhite,
                  onPressed: () {
                    ScaffoldMessenger.of(context).hideCurrentSnackBar();
                  },
                ),
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is NewsInitial || state is NewsLoading) {
            return const LoadingWidget();
          } else if (state is NewsError) {
            return custom_error.ErrorWidget(
              message: state.message,
              onRetry: _loadNews,
            );
          } else if (state is NewsLoaded) {
            if (state.news.isEmpty) {
              return EmptyWidget(
                message: 'Aucune actualité disponible',
                icon: Icons.article,
                onRetry: _loadNews,
              );
            }

            return SmartRefresher(
              controller: _refreshController,
              onRefresh: _onRefresh,
              enablePullDown: true,
              enablePullUp: state.hasMore,
              onLoading: () {
                context.read<NewsBloc>().add(LoadMoreNewsEvent());
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: state.news.length,
                itemBuilder: (context, index) {
                  final news = state.news[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: NewsCard(
                      news: news,
                      onTap: () => _navigateToNewsDetail(news),
                    ),
                  );
                },
              ),
            );
          }

          return const LoadingWidget();
        },
      ),
    );
  }

  void _showSearchDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Rechercher une actualité'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: 'Entrez votre recherche...',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (query) {
            Navigator.pop(context);
            context.read<NewsBloc>().add(SearchNewsEvent(query: query));
          },
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Annuler'),
          ),
          ElevatedButton(
            onPressed: () {
              // Handle search
              Navigator.pop(context);
            },
            child: const Text('Rechercher'),
          ),
        ],
      ),
    );
  }

  void _showFilterDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Filtrer les actualités'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Toutes les actualités'),
              leading: Radio<String>(
                value: 'all',
                groupValue: 'all',
                onChanged: (value) {
                  Navigator.pop(context);
                  context.read<NewsBloc>().add(LoadNewsEvent());
                },
              ),
            ),
            ListTile(
              title: const Text('Actualités en vedette'),
              leading: Radio<String>(
                value: 'featured',
                groupValue: 'all',
                onChanged: (value) {
                  Navigator.pop(context);
                  context.read<NewsBloc>().add(LoadNewsEvent(featured: true));
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Fermer'),
          ),
        ],
      ),
    );
  }

  void _navigateToNewsDetail(NewsModel news) {
    Navigator.pushNamed(
      context,
      '/news-detail',
      arguments: news,
    );
  }
}
