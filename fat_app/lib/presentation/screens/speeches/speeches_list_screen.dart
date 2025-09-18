import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import '../../../core/constants/colors.dart';
import '../../blocs/speeches/speeches_bloc.dart';
import '../../widgets/cards/speech_card.dart';
import '../../widgets/common/loading_widget.dart';
import '../../widgets/common/error_widget.dart' as custom_error;
import '../../widgets/common/empty_widget.dart';
import '../../widgets/search/speeches_search_delegate.dart';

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
          // Bouton de recherche
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.pureWhite),
            onPressed: () => _showSearchDialog(),
            tooltip: 'Rechercher un discours',
          ),
          // Bouton de filtre avec indicateur
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.filter_list, color: AppColors.pureWhite),
                onPressed: () => _showFilterDialog(),
                tooltip: 'Filtrer les discours',
              ),
              // Indicateur visuel du filtre actif
              if (_selectedFilter == 'recent')
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      color: Colors.red,
                      borderRadius: BorderRadius.circular(6),
                    ),
                    constraints: const BoxConstraints(
                      minWidth: 12,
                      minHeight: 12,
                    ),
                  ),
                ),
            ],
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
            final filteredSpeeches = state.filteredSpeeches;
            
            if (filteredSpeeches.isEmpty) {
              return EmptyWidget(
                message: state.currentFilter == 'recent' 
                    ? 'Aucun discours récent disponible'
                    : 'Aucun discours disponible',
                icon: Icons.mic_off,
                onRetry: () => _loadSpeeches(),
              );
            }

            return SmartRefresher(
              controller: _refreshController,
              enablePullDown: true,
              enablePullUp: _hasMoreData && state.currentFilter != 'recent',
              onRefresh: _onRefresh,
              onLoading: () {
                if (_hasMoreData && state.currentFilter != 'recent') {
                  _currentPage++;
                  context.read<SpeechesBloc>().add(LoadMoreSpeechesEvent(
                    page: _currentPage,
                    filter: state.currentFilter,
                  ));
                } else {
                  _refreshController.loadNoData();
                }
              },
              child: ListView.builder(
                controller: _scrollController,
                padding: const EdgeInsets.all(16),
                itemCount: filteredSpeeches.length + (state.isLoadingMore ? 1 : 0),
                itemBuilder: (context, index) {
                  if (index >= filteredSpeeches.length) {
                    return const Padding(
                      padding: EdgeInsets.all(16),
                      child: Center(
                        child: CircularProgressIndicator(
                          color: AppColors.primaryBlue,
                        ),
                      ),
                    );
                  }

                  final speech = filteredSpeeches[index];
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

  void _showSearchDialog() {
    showSearch(
      context: context,
      delegate: SpeechesSearchDelegate(),
    );
  }

  // Variable pour suivre le filtre sélectionné
  String _selectedFilter = 'all';

  void _showFilterDialog() {
    // Récupérer le filtre actuel depuis le bloc
    String currentFilter = 'all';
    if (context.read<SpeechesBloc>().state is SpeechesLoaded) {
      currentFilter = (context.read<SpeechesBloc>().state as SpeechesLoaded).currentFilter;
    }
    
    // Initialiser la variable de suivi du filtre sélectionné
    String selectedFilter = currentFilter;

    showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          
          return AlertDialog(
            title: const Text(
              'Filtrer les discours',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Type de discours',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(height: 8),
                // Option: Tous les discours
                Container(
                  decoration: BoxDecoration(
                    color: selectedFilter == 'all' 
                        ? AppColors.primaryBlue.withOpacity(0.1) 
                        : null,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    title: const Text(
                      'Tous les discours',
                      style: TextStyle(fontSize: 15),
                    ),
                    leading: Radio<String>(
                      value: 'all',
                      groupValue: selectedFilter,
                      activeColor: AppColors.primaryBlue,
                      onChanged: (value) {
                        setState(() {
                          selectedFilter = value!;
                        });
                      },
                    ),
                    onTap: () {
                      setState(() {
                        selectedFilter = 'all';
                      });
                    },
                  ),
                ),
                const SizedBox(height: 4),
                // Option: Discours récents
                Container(
                  decoration: BoxDecoration(
                    color: selectedFilter == 'recent' 
                        ? AppColors.primaryBlue.withOpacity(0.1) 
                        : null,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                    title: const Text(
                      'Discours récents',
                      style: TextStyle(fontSize: 15),
                    ),
                    leading: Radio<String>(
                      value: 'recent',
                      groupValue: selectedFilter,
                      activeColor: AppColors.primaryBlue,
                      onChanged: (value) {
                        setState(() {
                          selectedFilter = value!;
                        });
                      },
                    ),
                    onTap: () {
                      setState(() {
                        selectedFilter = 'recent';
                      });
                    },
                  ),
                ),
              ],
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Annuler'),
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                  // Mettre à jour le filtre sélectionné
                  setState(() {
                    _selectedFilter = selectedFilter;
                  });
                  // Appliquer le filtre
                  context.read<SpeechesBloc>().add(
                    LoadSpeechesEvent(
                      page: 1,
                      filter: selectedFilter,
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primaryBlue,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Appliquer'),
              ),
            ],
          );
        },
      ),
    );
  }
}
