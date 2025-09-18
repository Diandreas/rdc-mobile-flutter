import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/speech_model.dart';
import '../../../data/repositories/content_repository.dart';

// Events
abstract class SpeechesEvent extends Equatable {
  const SpeechesEvent();

  @override
  List<Object?> get props => [];
}

class LoadSpeechesEvent extends SpeechesEvent {
  final int page;
  final int? categoryId;
  final String? year;
  final String? location;
  final String? search;
  final bool? featured;

  const LoadSpeechesEvent({
    this.page = 1,
    this.categoryId,
    this.year,
    this.location,
    this.search,
    this.featured,
  });

  @override
  List<Object?> get props => [page, categoryId, year, location, search, featured];
}

class LoadMoreSpeechesEvent extends SpeechesEvent {
  final int page;
  final int? categoryId;
  final String? year;
  final String? location;
  final String? search;
  final bool? featured;

  const LoadMoreSpeechesEvent({
    required this.page,
    this.categoryId,
    this.year,
    this.location,
    this.search,
    this.featured,
  });

  @override
  List<Object?> get props => [page, categoryId, year, location, search, featured];
}

class RefreshSpeechesEvent extends SpeechesEvent {
  final int? categoryId;
  final String? year;
  final String? location;
  final String? search;
  final bool? featured;

  const RefreshSpeechesEvent({
    this.categoryId,
    this.year,
    this.location,
    this.search,
    this.featured,
  });

  @override
  List<Object?> get props => [categoryId, year, location, search, featured];
}

class SearchSpeechesEvent extends SpeechesEvent {
  final String query;

  const SearchSpeechesEvent({required this.query});

  @override
  List<Object?> get props => [query];
}

// States
abstract class SpeechesState extends Equatable {
  const SpeechesState();

  @override
  List<Object?> get props => [];
}

class SpeechesInitial extends SpeechesState {}

class SpeechesLoading extends SpeechesState {}

class SpeechesLoaded extends SpeechesState {
  final List<SpeechModel> speeches;
  final bool hasMoreData;
  final bool isLoadingMore;
  final int currentPage;

  const SpeechesLoaded({
    required this.speeches,
    required this.hasMoreData,
    this.isLoadingMore = false,
    required this.currentPage,
  });

  SpeechesLoaded copyWith({
    List<SpeechModel>? speeches,
    bool? hasMoreData,
    bool? isLoadingMore,
    int? currentPage,
  }) {
    return SpeechesLoaded(
      speeches: speeches ?? this.speeches,
      hasMoreData: hasMoreData ?? this.hasMoreData,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
    );
  }

  @override
  List<Object?> get props => [speeches, hasMoreData, isLoadingMore, currentPage];
}

class SpeechesError extends SpeechesState {
  final String message;

  const SpeechesError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class SpeechesBloc extends Bloc<SpeechesEvent, SpeechesState> {
  final ContentRepository _contentRepository;

  SpeechesBloc({required ContentRepository contentRepository})
      : _contentRepository = contentRepository,
        super(SpeechesInitial()) {
    on<LoadSpeechesEvent>(_onLoadSpeeches);
    on<LoadMoreSpeechesEvent>(_onLoadMoreSpeeches);
    on<RefreshSpeechesEvent>(_onRefreshSpeeches);
    on<SearchSpeechesEvent>(_onSearchSpeeches);
  }

  Future<void> _onLoadSpeeches(
    LoadSpeechesEvent event,
    Emitter<SpeechesState> emit,
  ) async {
    try {
      emit(SpeechesLoading());

      final result = await _contentRepository.getSpeeches(
        page: event.page,
        categoryId: event.categoryId,
        year: event.year,
        location: event.location,
        search: event.search,
        featured: event.featured,
      );

      result.fold(
        (failure) => emit(SpeechesError(failure.message)),
        (response) {
          final hasMoreData = response.meta?.currentPage != null &&
              response.meta!.currentPage < (response.meta?.lastPage ?? 1);

          emit(SpeechesLoaded(
            speeches: response.data,
            hasMoreData: hasMoreData,
            currentPage: event.page,
          ));
        },
      );
    } catch (e) {
      emit(SpeechesError(e.toString()));
    }
  }

  Future<void> _onLoadMoreSpeeches(
    LoadMoreSpeechesEvent event,
    Emitter<SpeechesState> emit,
  ) async {
    try {
      if (state is SpeechesLoaded) {
        final currentState = state as SpeechesLoaded;
        
        emit(currentState.copyWith(isLoadingMore: true));

        final result = await _contentRepository.getSpeeches(
          page: event.page,
          categoryId: event.categoryId,
          year: event.year,
          location: event.location,
          search: event.search,
          featured: event.featured,
        );

        result.fold(
          (failure) => emit(SpeechesError(failure.message)),
          (response) {
            final hasMoreData = response.meta?.currentPage != null &&
                response.meta!.currentPage < (response.meta?.lastPage ?? 1);

            final updatedSpeeches = [...currentState.speeches, ...response.data];

            emit(SpeechesLoaded(
              speeches: updatedSpeeches,
              hasMoreData: hasMoreData,
              isLoadingMore: false,
              currentPage: event.page,
            ));
          },
        );
      }
    } catch (e) {
      if (state is SpeechesLoaded) {
        final currentState = state as SpeechesLoaded;
        emit(currentState.copyWith(isLoadingMore: false));
      }
      emit(SpeechesError(e.toString()));
    }
  }

  Future<void> _onRefreshSpeeches(
    RefreshSpeechesEvent event,
    Emitter<SpeechesState> emit,
  ) async {
    try {
      final result = await _contentRepository.getSpeeches(
        page: 1,
        categoryId: event.categoryId,
        year: event.year,
        location: event.location,
        search: event.search,
        featured: event.featured,
      );

      result.fold(
        (failure) => emit(SpeechesError(failure.message)),
        (response) {
          final hasMoreData = response.meta?.currentPage != null &&
              response.meta!.currentPage < (response.meta?.lastPage ?? 1);

          emit(SpeechesLoaded(
            speeches: response.data,
            hasMoreData: hasMoreData,
            currentPage: 1,
          ));
        },
      );
    } catch (e) {
      emit(SpeechesError(e.toString()));
    }
  }

  Future<void> _onSearchSpeeches(
    SearchSpeechesEvent event,
    Emitter<SpeechesState> emit,
  ) async {
    try {
      emit(SpeechesLoading());

      final result = await _contentRepository.getSpeeches(
        page: 1,
        search: event.query,
      );

      result.fold(
        (failure) => emit(SpeechesError(failure.message)),
        (response) {
          final hasMoreData = response.meta?.currentPage != null &&
              response.meta!.currentPage < (response.meta?.lastPage ?? 1);

          emit(SpeechesLoaded(
            speeches: response.data,
            hasMoreData: hasMoreData,
            currentPage: 1,
          ));
        },
      );
    } catch (e) {
      emit(SpeechesError(e.toString()));
    }
  }
}
