import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/video_model.dart';
import '../../../data/repositories/content_repository.dart';
import '../../../core/errors/failures.dart';

// Events
abstract class VideosEvent extends Equatable {
  const VideosEvent();

  @override
  List<Object?> get props => [];
}

class LoadVideosEvent extends VideosEvent {
  final bool? featured;
  final String? search;

  const LoadVideosEvent({this.featured, this.search});

  @override
  List<Object?> get props => [featured, search];
}

class LoadMoreVideosEvent extends VideosEvent {}

class RefreshVideosEvent extends VideosEvent {}

class SearchVideosEvent extends VideosEvent {
  final String query;

  const SearchVideosEvent({required this.query});

  @override
  List<Object> get props => [query];
}

// States
abstract class VideosState extends Equatable {
  const VideosState();

  @override
  List<Object?> get props => [];
}

class VideosInitial extends VideosState {}

class VideosLoading extends VideosState {}

class VideosLoaded extends VideosState {
  final List<VideoModel> videos;
  final bool hasMore;
  final bool isLoadingMore;

  const VideosLoaded({
    required this.videos,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [videos, hasMore, isLoadingMore];

  VideosLoaded copyWith({
    List<VideoModel>? videos,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return VideosLoaded(
      videos: videos ?? this.videos,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class VideosError extends VideosState {
  final String message;

  const VideosError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class VideosBloc extends Bloc<VideosEvent, VideosState> {
  final ContentRepository _contentRepository;
  int _currentPage = 1;
  bool _hasMore = true;
  String? _currentSearch;
  bool? _currentFeatured;

  VideosBloc(this._contentRepository) : super(VideosInitial()) {
    on<LoadVideosEvent>(_onLoadVideos);
    on<LoadMoreVideosEvent>(_onLoadMoreVideos);
    on<RefreshVideosEvent>(_onRefreshVideos);
    on<SearchVideosEvent>(_onSearchVideos);
  }

  Future<void> _onLoadVideos(
    LoadVideosEvent event,
    Emitter<VideosState> emit,
  ) async {
    emit(VideosLoading());
    _currentPage = 1;
    _currentSearch = event.search;
    _currentFeatured = event.featured;

    final result = await _contentRepository.getVideos(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(VideosError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(VideosLoaded(
          videos: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onLoadMoreVideos(
    LoadMoreVideosEvent event,
    Emitter<VideosState> emit,
  ) async {
    if (!_hasMore) return;

    final currentState = state;
    if (currentState is VideosLoaded) {
      emit(currentState.copyWith(isLoadingMore: true));
    }

    _currentPage++;

    final result = await _contentRepository.getVideos(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(VideosError(_getErrorMessage(failure))),
      (paginatedResponse) {
        if (currentState is VideosLoaded) {
          final updatedVideos = [...currentState.videos, ...paginatedResponse.data];
          
          _hasMore = paginatedResponse.meta?.currentPage != null &&
              paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
          
          emit(VideosLoaded(
            videos: updatedVideos,
            hasMore: _hasMore,
            isLoadingMore: false,
          ));
        }
      },
    );
  }

  Future<void> _onRefreshVideos(
    RefreshVideosEvent event,
    Emitter<VideosState> emit,
  ) async {
    _currentPage = 1;

    final result = await _contentRepository.getVideos(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(VideosError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(VideosLoaded(
          videos: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onSearchVideos(
    SearchVideosEvent event,
    Emitter<VideosState> emit,
  ) async {
    emit(VideosLoading());
    _currentPage = 1;
    _currentSearch = event.query;

    final result = await _contentRepository.getVideos(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(VideosError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(VideosLoaded(
          videos: paginatedResponse.data,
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
