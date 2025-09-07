import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/photo_model.dart';
import '../../../data/repositories/content_repository.dart';
import '../../../core/errors/failures.dart';

// Events
abstract class PhotosEvent extends Equatable {
  const PhotosEvent();

  @override
  List<Object?> get props => [];
}

class LoadPhotosEvent extends PhotosEvent {
  final bool? featured;
  final String? search;

  const LoadPhotosEvent({this.featured, this.search});

  @override
  List<Object?> get props => [featured, search];
}

class LoadMorePhotosEvent extends PhotosEvent {}

class RefreshPhotosEvent extends PhotosEvent {}

class SearchPhotosEvent extends PhotosEvent {
  final String query;

  const SearchPhotosEvent({required this.query});

  @override
  List<Object> get props => [query];
}

// States
abstract class PhotosState extends Equatable {
  const PhotosState();

  @override
  List<Object?> get props => [];
}

class PhotosInitial extends PhotosState {}

class PhotosLoading extends PhotosState {}

class PhotosLoaded extends PhotosState {
  final List<PhotoModel> photos;
  final bool hasMore;
  final bool isLoadingMore;

  const PhotosLoaded({
    required this.photos,
    required this.hasMore,
    this.isLoadingMore = false,
  });

  @override
  List<Object?> get props => [photos, hasMore, isLoadingMore];

  PhotosLoaded copyWith({
    List<PhotoModel>? photos,
    bool? hasMore,
    bool? isLoadingMore,
  }) {
    return PhotosLoaded(
      photos: photos ?? this.photos,
      hasMore: hasMore ?? this.hasMore,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }
}

class PhotosError extends PhotosState {
  final String message;

  const PhotosError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class PhotosBloc extends Bloc<PhotosEvent, PhotosState> {
  final ContentRepository _contentRepository;
  int _currentPage = 1;
  bool _hasMore = true;
  String? _currentSearch;
  bool? _currentFeatured;

  PhotosBloc(this._contentRepository) : super(PhotosInitial()) {
    on<LoadPhotosEvent>(_onLoadPhotos);
    on<LoadMorePhotosEvent>(_onLoadMorePhotos);
    on<RefreshPhotosEvent>(_onRefreshPhotos);
    on<SearchPhotosEvent>(_onSearchPhotos);
  }

  Future<void> _onLoadPhotos(
    LoadPhotosEvent event,
    Emitter<PhotosState> emit,
  ) async {
    emit(PhotosLoading());
    _currentPage = 1;
    _currentSearch = event.search;
    _currentFeatured = event.featured;

    final result = await _contentRepository.getPhotos(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(PhotosError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(PhotosLoaded(
          photos: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onLoadMorePhotos(
    LoadMorePhotosEvent event,
    Emitter<PhotosState> emit,
  ) async {
    if (!_hasMore) return;

    final currentState = state;
    if (currentState is PhotosLoaded) {
      emit(currentState.copyWith(isLoadingMore: true));
    }

    _currentPage++;

    final result = await _contentRepository.getPhotos(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(PhotosError(_getErrorMessage(failure))),
      (paginatedResponse) {
        if (currentState is PhotosLoaded) {
          final updatedPhotos = [...currentState.photos, ...paginatedResponse.data];
          
          _hasMore = paginatedResponse.meta?.currentPage != null &&
              paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
          
          emit(PhotosLoaded(
            photos: updatedPhotos,
            hasMore: _hasMore,
            isLoadingMore: false,
          ));
        }
      },
    );
  }

  Future<void> _onRefreshPhotos(
    RefreshPhotosEvent event,
    Emitter<PhotosState> emit,
  ) async {
    _currentPage = 1;

    final result = await _contentRepository.getPhotos(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(PhotosError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(PhotosLoaded(
          photos: paginatedResponse.data,
          hasMore: _hasMore,
        ));
      },
    );
  }

  Future<void> _onSearchPhotos(
    SearchPhotosEvent event,
    Emitter<PhotosState> emit,
  ) async {
    emit(PhotosLoading());
    _currentPage = 1;
    _currentSearch = event.query;

    final result = await _contentRepository.getPhotos(
      page: _currentPage,
      search: _currentSearch,
      featured: _currentFeatured,
    );

    result.fold(
      (failure) => emit(PhotosError(_getErrorMessage(failure))),
      (paginatedResponse) {
        _hasMore = paginatedResponse.meta?.currentPage != null &&
            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);
        
        emit(PhotosLoaded(
          photos: paginatedResponse.data,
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
