import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/news_model.dart';
import '../../../data/repositories/content_repository.dart';
import '../../../core/errors/failures.dart';

// Events
abstract class NewsEvent extends Equatable {
  const NewsEvent();

  @override
  List<Object?> get props => [];
}

class LoadNewsEvent extends NewsEvent {
  final bool? featured;
  final String? search;
  final int? categoryId;
  final String? sortOrder;

  const LoadNewsEvent({
    this.featured,
    this.search,
    this.categoryId,
    this.sortOrder,
  });

  @override
  List<Object?> get props => [featured, search, categoryId, sortOrder];
}

class LoadMoreNewsEvent extends NewsEvent {}

class RefreshNewsEvent extends NewsEvent {}

class SearchNewsEvent extends NewsEvent {
  final String query;

  const SearchNewsEvent({required this.query});

  @override
  List<Object> get props => [query];
}

// States
abstract class NewsState extends Equatable {
  const NewsState();

  @override
  List<Object?> get props => [];
}

class NewsInitial extends NewsState {}

class NewsLoading extends NewsState {}

class NewsLoaded extends NewsState {
  final List<NewsModel> news;
  final bool hasMore;
  final bool isLoadingMore;

  const NewsLoaded({
    required this.news,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [news, hasMore, isLoadingMore];

  NewsLoaded copyWith({
    List<NewsModel>? news,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return NewsLoaded(
      news: news ?? this.news,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class NewsError extends NewsState {
  final String message;

  const NewsError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class NewsBloc extends Bloc<NewsEvent, NewsState> {
  final ContentRepository _contentRepository;
  int _currentPage = 1;
  bool _hasMore = true;
  String? _currentSearch;
  bool? _currentFeatured;
  int? _currentCategoryId;
  String? _currentSortOrder;

  NewsBloc(this._contentRepository) : super(NewsInitial()) {
    on<LoadNewsEvent>(_onLoadNews);
    on<LoadMoreNewsEvent>(_onLoadMoreNews);
    on<RefreshNewsEvent>(_onRefreshNews);
    on<SearchNewsEvent>(_onSearchNews);
  }

  Future<void> _onLoadNews(
    LoadNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    emit(NewsLoading());
    _currentPage = 1;
    _currentSearch = event.search;
    _currentFeatured = event.featured;
    _currentCategoryId = event.categoryId;
    _currentSortOrder = event.sortOrder;

    final result = await _contentRepository.getNews(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
      categoryId: _currentCategoryId,
    );

    result.fold(
      (failure) => emit(NewsError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(NewsLoaded(
          news: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onLoadMoreNews(
    LoadMoreNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    if (!_hasMore) return;

    final currentState = state;
    if (currentState is NewsLoaded) {
      emit(currentState.copyWith(isLoadingMore: true));
    }

    _currentPage++;

    final result = await _contentRepository.getNews(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
      categoryId: _currentCategoryId,
    );

    result.fold(
      (failure) => emit(NewsError(_getErrorMessage(failure))),
      (paginatedResponse) {
        if (currentState is NewsLoaded) {
          final updatedNews = [...currentState.news, ...paginatedResponse.data];
          
          _hasMore = paginatedResponse.meta?.currentPage != null &&
              paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
          
          emit(NewsLoaded(
            news: updatedNews,
            hasMore: _hasMore,
            isLoadingMore: false,
          ));
        }
      },
    );
  }

  Future<void> _onRefreshNews(
    RefreshNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    _currentPage = 1;

    final result = await _contentRepository.getNews(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
      categoryId: _currentCategoryId,
    );

    result.fold(
      (failure) => emit(NewsError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(NewsLoaded(
          news: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onSearchNews(
    SearchNewsEvent event,
    Emitter<NewsState> emit,
  ) async {
    emit(NewsLoading());
    _currentPage = 1;
    _currentSearch = event.query;

    final result = await _contentRepository.getNews(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
      categoryId: _currentCategoryId,
    );

    result.fold(
      (failure) => emit(NewsError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(NewsLoaded(
          news: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  String _getErrorMessage(Failure failure) {
    if (failure is ServerFailure) {
      return failure.message;
    } else if (failure is NetworkFailure) {
      return 'Erreur de connexion. Vérifiez votre connexion internet.';
    } else if (failure is CacheFailure) {
      return 'Erreur de cache.';
    } else {
      return 'Une erreur inattendue s\'est produite.';
    }
  }
}
