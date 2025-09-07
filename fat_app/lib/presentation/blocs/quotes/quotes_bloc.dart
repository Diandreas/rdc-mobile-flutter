import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/quote_model.dart';
import '../../../data/repositories/content_repository.dart';
import '../../../core/errors/failures.dart';

// Events
abstract class QuotesEvent extends Equatable {
  const QuotesEvent();

  @override
  List<Object?> get props => [];
}

class LoadQuotesEvent extends QuotesEvent {
  final bool? featured;
  final String? search;

  const LoadQuotesEvent({this.featured, this.search});

  @override
  List<Object?> get props => [featured, search];
}

class LoadMoreQuotesEvent extends QuotesEvent {}

class RefreshQuotesEvent extends QuotesEvent {}

class SearchQuotesEvent extends QuotesEvent {
  final String query;

  const SearchQuotesEvent({required this.query});

  @override
  List<Object> get props => [query];
}

// States
abstract class QuotesState extends Equatable {
  const QuotesState();

  @override
  List<Object?> get props => [];
}

class QuotesInitial extends QuotesState {}

class QuotesLoading extends QuotesState {}

class QuotesLoaded extends QuotesState {
  final List<QuoteModel> quotes;
  final bool hasMore;
  final bool isLoadingMore;

  const QuotesLoaded({
    required this.quotes,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [quotes, hasMore, isLoadingMore];

  QuotesLoaded copyWith({
    List<QuoteModel>? quotes,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return QuotesLoaded(
      quotes: quotes ?? this.quotes,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class QuotesError extends QuotesState {
  final String message;

  const QuotesError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class QuotesBloc extends Bloc<QuotesEvent, QuotesState> {
  final ContentRepository _contentRepository;
  int _currentPage = 1;
  bool _hasMore = true;
  String? _currentSearch;
  bool? _currentFeatured;

  QuotesBloc(this._contentRepository) : super(QuotesInitial()) {
    on<LoadQuotesEvent>(_onLoadQuotes);
    on<LoadMoreQuotesEvent>(_onLoadMoreQuotes);
    on<RefreshQuotesEvent>(_onRefreshQuotes);
    on<SearchQuotesEvent>(_onSearchQuotes);
  }

  Future<void> _onLoadQuotes(
    LoadQuotesEvent event,
    Emitter<QuotesState> emit,
  ) async {
    emit(QuotesLoading());
    _currentPage = 1;
    _currentSearch = event.search;
    _currentFeatured = event.featured;

    final result = await _contentRepository.getQuotes(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(QuotesError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(QuotesLoaded(
          quotes: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onLoadMoreQuotes(
    LoadMoreQuotesEvent event,
    Emitter<QuotesState> emit,
  ) async {
    if (!_hasMore) return;

    final currentState = state;
    if (currentState is QuotesLoaded) {
      emit(currentState.copyWith(isLoadingMore: true));
    }

    _currentPage++;

    final result = await _contentRepository.getQuotes(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(QuotesError(_getErrorMessage(failure))),
      (paginatedResponse) {
        if (currentState is QuotesLoaded) {
          final updatedQuotes = [...currentState.quotes, ...paginatedResponse.data];
          
          _hasMore = paginatedResponse.meta?.currentPage != null &&
              paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
          
          emit(QuotesLoaded(
            quotes: updatedQuotes,
            hasMore: _hasMore,
            isLoadingMore: false,
          ));
        }
      },
    );
  }

  Future<void> _onRefreshQuotes(
    RefreshQuotesEvent event,
    Emitter<QuotesState> emit,
  ) async {
    _currentPage = 1;

    final result = await _contentRepository.getQuotes(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(QuotesError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(QuotesLoaded(
          quotes: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onSearchQuotes(
    SearchQuotesEvent event,
    Emitter<QuotesState> emit,
  ) async {
    emit(QuotesLoading());
    _currentPage = 1;
    _currentSearch = event.query;

    final result = await _contentRepository.getQuotes(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(QuotesError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(QuotesLoaded(
          quotes: paginatedResponse.data,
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
