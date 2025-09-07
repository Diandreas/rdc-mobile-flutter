import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../data/models/quote_model.dart';
import '../../blocs/quotes/quotes_bloc.dart';
import '../../widgets/cards/quote_card.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as custom_error;
import '../../widgets/common/empty_widget.dart';
import '../../../core/constants/colors.dart';

class QuotesScreen extends StatefulWidget {
  const QuotesScreen({super.key});

  @override
  State<QuotesScreen> createState() => _QuotesScreenState();
}

class _QuotesScreenState extends State<QuotesScreen> {
  final RefreshController _refreshController = RefreshController();
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _loadQuotes();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadQuotes() {
    context.read<QuotesBloc>().add(LoadQuotesEvent());
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      context.read<QuotesBloc>().add(LoadMoreQuotesEvent());
    }
  }

  void _onRefresh() {
    context.read<QuotesBloc>().add(RefreshQuotesEvent());
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Citations'),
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
      body: BlocConsumer<QuotesBloc, QuotesState>(
        listener: (context, state) {
          if (state is QuotesError) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: AppColors.error,
              ),
            );
          }
        },
        builder: (context, state) {
          if (state is QuotesInitial || state is QuotesLoading) {
            return const LoadingWidget();
          } else if (state is QuotesError) {
            return custom_error.ErrorWidget(
              message: state.message,
              onRetry: _loadQuotes,
            );
          } else if (state is QuotesLoaded) {
            if (state.quotes.isEmpty) {
              return EmptyWidget(
                message: 'Aucune citation disponible',
                icon: Icons.format_quote,
                onRetry: _loadQuotes,
              );
            }

            return SmartRefresher(
              controller: _refreshController,
              onRefresh: _onRefresh,
              enablePullDown: true,
              enablePullUp: state.hasMore,
              onLoading: () {
                context.read<QuotesBloc>().add(LoadMoreQuotesEvent());
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: state.quotes.length,
                itemBuilder: (context, index) {
                  final quote = state.quotes[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: QuoteCard(
                      quote: quote,
                      onTap: () => _navigateToQuoteDetail(quote),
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
        title: const Text('Rechercher une citation'),
        content: TextField(
          decoration: const InputDecoration(
            hintText: 'Entrez votre recherche...',
            border: OutlineInputBorder(),
          ),
          onSubmitted: (query) {
            Navigator.pop(context);
            context.read<QuotesBloc>().add(SearchQuotesEvent(query: query));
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
        title: const Text('Filtrer les citations'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Toutes les citations'),
              leading: Radio<String>(
                value: 'all',
                groupValue: 'all',
                onChanged: (value) {
                  Navigator.pop(context);
                  context.read<QuotesBloc>().add(LoadQuotesEvent());
                },
              ),
            ),
            ListTile(
              title: const Text('Citations en vedette'),
              leading: Radio<String>(
                value: 'featured',
                groupValue: 'all',
                onChanged: (value) {
                  Navigator.pop(context);
                  context.read<QuotesBloc>().add(LoadQuotesEvent(featured: true));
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

  void _navigateToQuoteDetail(QuoteModel quote) {
    Navigator.pushNamed(
      context,
      '/quote-detail',
      arguments: quote,
    );
  }
}
