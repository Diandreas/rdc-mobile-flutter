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
  final String? filter; // 'all' ou 'recent'

  const LoadSpeechesEvent({
    this.page = 1,
    this.categoryId,
    this.year,
    this.location,
    this.search,
    this.filter = 'all',
  });

  @override
  List<Object?> get props => [page, categoryId, year, location, search, filter];
}

class LoadMoreSpeechesEvent extends SpeechesEvent {
  final int page;
  final int? categoryId;
  final String? year;
  final String? location;
  final String? search;
  final String? filter;

  const LoadMoreSpeechesEvent({
    required this.page,
    this.categoryId,
    this.year,
    this.location,
    this.search,
    this.filter = 'all',
  });

  @override
  List<Object?> get props => [page, categoryId, year, location, search, filter];
}

class RefreshSpeechesEvent extends SpeechesEvent {
  final int? categoryId;
  final String? year;
  final String? location;
  final String? search;
  final String? filter;

  const RefreshSpeechesEvent({
    this.categoryId,
    this.year,
    this.location,
    this.search,
    this.filter = 'all',
  });

  @override
  List<Object?> get props => [categoryId, year, location, search, filter];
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
  final String currentFilter;

  const SpeechesLoaded({
    required this.speeches,
    required this.hasMoreData,
    this.isLoadingMore = false,
    required this.currentPage,
    this.currentFilter = 'all',
  });

  List<SpeechModel> get filteredSpeeches {
    if (currentFilter == 'recent') {
      return speeches.where((speech) => speech.isFeatured).toList();
    }
    return speeches;
  }

  @override
  List<Object?> get props => [speeches, hasMoreData, isLoadingMore, currentPage, currentFilter];

  SpeechesLoaded copyWith({
    List<SpeechModel>? speeches,
    bool? hasMoreData,
    bool? isLoadingMore,
    int? currentPage,
    String? currentFilter,
  }) {
    return SpeechesLoaded(
      speeches: speeches ?? this.speeches,
      hasMoreData: hasMoreData ?? this.hasMoreData,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
      currentPage: currentPage ?? this.currentPage,
      currentFilter: currentFilter ?? this.currentFilter,
    );
  }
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
      if (event.page == 1) {
        emit(SpeechesLoading());
      }

      // Charger les discours depuis l'API
      final response = await _contentRepository.getSpeeches(
        page: event.page,
        categoryId: event.categoryId,
        year: event.year,
        location: event.location,
        search: event.search,
      );

      return response.fold(
        (failure) => emit(SpeechesError(failure.message)),
        (paginatedResponse) {
          final List<SpeechModel> speeches = paginatedResponse.data;
          
          // Calculer si on a plus de données à charger
          final hasMoreData = paginatedResponse.meta?.currentPage != null &&
                            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);

          // Trier les discours par date de création (du plus récent au plus ancien)
          speeches.sort((a, b) {
            DateTime dateA = DateTime.tryParse(a.createdAt) ?? DateTime(1970);
            DateTime dateB = DateTime.tryParse(b.createdAt) ?? DateTime(1970);
            return dateB.compareTo(dateA); // ordre décroissant
          });
          
          // Créer un nouvel état avec les données chargées
          SpeechesLoaded newState;
          
          if (state is SpeechesLoaded && event.page > 1) {
            // Si c'est un chargement de page suivante, ajouter les nouveaux discours
            final currentState = state as SpeechesLoaded;
            final combinedSpeeches = [...currentState.speeches, ...speeches];
            
            // Trier à nouveau la liste combinée
            combinedSpeeches.sort((a, b) {
              DateTime dateA = DateTime.tryParse(a.createdAt) ?? DateTime(1970);
              DateTime dateB = DateTime.tryParse(b.createdAt) ?? DateTime(1970);
              return dateB.compareTo(dateA); // ordre décroissant
            });
            
            newState = currentState.copyWith(
              speeches: combinedSpeeches,
              hasMoreData: hasMoreData,
              currentPage: event.page,
              currentFilter: event.filter ?? currentState.currentFilter,
              isLoadingMore: false,
            );
          } else {
            // Si c'est un premier chargement ou un rafraîchissement
            newState = SpeechesLoaded(
              speeches: speeches,
              hasMoreData: hasMoreData,
              currentPage: event.page,
              currentFilter: event.filter ?? 'all',
            );
          }

          emit(newState);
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
      if (state is! SpeechesLoaded) return;
      
      final currentState = state as SpeechesLoaded;
      
      emit(currentState.copyWith(isLoadingMore: true));

      final result = await _contentRepository.getSpeeches(
        page: event.page,
        categoryId: event.categoryId,
        year: event.year,
        location: event.location,
        search: event.search,
      );

      return result.fold(
        (failure) => emit(SpeechesError(failure.message)),
        (paginatedResponse) {
          final hasMoreData = paginatedResponse.meta?.currentPage != null &&
                            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);

          final updatedSpeeches = [...currentState.speeches, ...paginatedResponse.data];

          emit(SpeechesLoaded(
            speeches: updatedSpeeches,
            hasMoreData: hasMoreData,
            isLoadingMore: false,
            currentPage: event.page,
            currentFilter: currentState.currentFilter,
          ));
        },
      );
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
      final currentFilter = state is SpeechesLoaded 
          ? (state as SpeechesLoaded).currentFilter 
          : 'all';
          
      final result = await _contentRepository.getSpeeches(
        page: 1,
        categoryId: event.categoryId,
        year: event.year,
        location: event.location,
        search: event.search,
      );

      return result.fold(
        (failure) => emit(SpeechesError(failure.message)),
        (paginatedResponse) {
          final hasMoreData = paginatedResponse.meta?.currentPage != null &&
                            paginatedResponse.meta!.currentPage < (paginatedResponse.meta?.lastPage ?? 1);

          emit(SpeechesLoaded(
            speeches: paginatedResponse.data,
            hasMoreData: hasMoreData,
            currentPage: 1,
            currentFilter: currentFilter,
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
      // Si la recherche est vide, on recharge les discours avec le filtre actuel
      if (event.query.isEmpty) {
        if (state is SpeechesLoaded) {
          final currentState = state as SpeechesLoaded;
          add(LoadSpeechesEvent(
            page: 1,
            filter: currentState.currentFilter,
          ));
        } else {
          add(const LoadSpeechesEvent(page: 1));
        }
        return;
      }

      // Récupérer le filtre actuel
      final currentFilter = state is SpeechesLoaded 
          ? (state as SpeechesLoaded).currentFilter 
          : 'all';

      // Si on a déjà des discours en mémoire, on filtre côté client
      if (state is SpeechesLoaded) {
        final currentState = state as SpeechesLoaded;
        final speechesToSearch = currentFilter == 'recent'
            ? currentState.speeches.where((s) => s.isFeatured).toList()
            : currentState.speeches;
            
        await _performClientSideSearch(
          emit, 
          speechesToSearch, 
          event.query,
          currentFilter: currentFilter,
        );
      } else {
        // Sinon, on charge une première page
        final response = await _contentRepository.getSpeeches(
          page: 1,
          perPage: 100, // Charger plus d'éléments pour la recherche
        );
        
        return response.fold(
          (failure) => emit(SpeechesError(failure.message)),
          (paginatedResponse) async {
            await _performClientSideSearch(
              emit, 
              paginatedResponse.data, 
              event.query,
              currentFilter: currentFilter,
            );
          },
        );
      }
    } catch (e) {
      emit(SpeechesError('Erreur lors de la recherche : ${e.toString()}'));
    }
  }

  Future<void> _performClientSideSearch(
    Emitter<SpeechesState> emit,
    List<SpeechModel> speeches,
    String query, {
    String currentFilter = 'all',
  }) async {
    // Filtrer les résultats côté client pour ne garder que ceux dont le titre correspond
    final filteredSpeeches = speeches.where((speech) => 
      speech.title.toLowerCase().contains(query.toLowerCase())
    ).toList();

    // Appliquer le filtre si nécessaire
    final finalSpeeches = currentFilter == 'recent'
        ? filteredSpeeches.where((speech) => speech.isFeatured).toList()
        : filteredSpeeches;

    emit(SpeechesLoaded(
      speeches: finalSpeeches,
      hasMoreData: false, // Pas de pagination pour la recherche
      currentPage: 1,
      currentFilter: currentFilter,
    ));
  }
}
