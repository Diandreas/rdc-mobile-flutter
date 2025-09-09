import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../core/constants/colors.dart';
import '../../blocs/speeches/speeches_bloc.dart';
import '../../widgets/cards/speech_card.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as custom_error;
import '../../widgets/common/empty_widget.dart';

class SpeechesListScreen extends StatefulWidget {
  const SpeechesListScreen({super.key});

  @override
  State<SpeechesListScreen> createState() => _SpeechesListScreenState();
}

class _SpeechesListScreenState extends State<SpeechesListScreen> {
  final RefreshController _refreshController = RefreshController();
  final ScrollController _scrollController = ScrollController();
  int _currentPage = 1;
  bool _hasMoreData = true;

  @override
  void initState() {
    super.initState();
    _loadSpeeches();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _refreshController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _loadSpeeches() {
    context.read<SpeechesBloc>().add(LoadSpeechesEvent(page: _currentPage));
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      if (_hasMoreData) {
        _currentPage++;
        context.read<SpeechesBloc>().add(LoadMoreSpeechesEvent(page: _currentPage));
      }
    }
  }

  void _onRefresh() {
    _currentPage = 1;
    _hasMoreData = true;
    context.read<SpeechesBloc>().add(LoadSpeechesEvent(page: _currentPage));
    _refreshController.refreshCompleted();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background(context),
      appBar: AppBar(
        title: const Text(
          'Discours',
          style: TextStyle(
            color: AppColors.pureWhite,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: AppColors.primaryBlue,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.pureWhite),
            onPressed: () {
              // TODO: Implémenter la recherche
            },
          ),
          IconButton(
            icon: const Icon(Icons.filter_list, color: AppColors.pureWhite),
            onPressed: () {
              // TODO: Implémenter les filtres
            },
          ),
        ],
      ),
      body: BlocConsumer<SpeechesBloc, SpeechesState>(
        listener: (context, state) {
          if (state is SpeechesError) {
            String errorMessage = state.message;
            if (errorMessage.contains('does not exist')) {
              errorMessage = 'Cette fonctionnalité est actuellement indisponible. Une mise à jour du serveur est nécessaire.';
            }
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(errorMessage),
                backgroundColor: AppColors.error,
                duration: const Duration(seconds: 5),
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
          
          if (state is SpeechesLoaded) {
            _hasMoreData = state.hasMoreData;
            if (state.isLoadingMore) {
              _refreshController.loadComplete();
            }
          }
        },
        builder: (context, state) {
          if (state is SpeechesInitial || state is SpeechesLoading) {
            return const LoadingWidget();
          }

          if (state is SpeechesError) {
            return custom_error.ErrorWidget(
              message: state.message,
              onRetry: () => _loadSpeeches(),
            );
          }

          if (state is SpeechesLoaded) {
            if (state.speeches.isEmpty) {
              return EmptyWidget(
                message: 'Aucun discours disponible',
                icon: Icons.mic_off,
                onRetry: () => _loadSpeeches(),
              );
            }

            return SmartRefresher(
              controller: _refreshController,
              enablePullDown: true,
              enablePullUp: _hasMoreData,
              onRefresh: _onRefresh,
              onLoading: () {
                if (_hasMoreData) {
                  _currentPage++;
                  context.read<SpeechesBloc>().add(LoadMoreSpeechesEvent(page: _currentPage));
                }
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: state.speeches.length + (state.isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index == state.speeches.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    );
                  }

                  final speech = state.speeches[index];
                  return Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: SpeechCard(
                      speech: speech,
                      onTap: () {
                        Navigator.pushNamed(
                          context,
                          '/speech-detail',
                          arguments: speech,
                        );
                      },
                    ),
                  );
                },
              ),
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
