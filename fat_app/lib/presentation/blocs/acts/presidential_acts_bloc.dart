import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/presidential_act.dart';

// Events
abstract class PresidentialActsEvent extends Equatable {
  const PresidentialActsEvent();

  @override
  List<Object> get props => [];
}

class LoadPresidentialActs extends PresidentialActsEvent {
  final int page;
  final String? searchQuery;
  final String? category;

  const LoadPresidentialActs({
    this.page = 1,
    this.searchQuery,
    this.category,
  });

  @override
  List<Object> get props => [page];
}

class LoadMorePresidentialActs extends PresidentialActsEvent {}

class RefreshPresidentialActs extends PresidentialActsEvent {}

class SearchPresidentialActs extends PresidentialActsEvent {
  final String query;

  const SearchPresidentialActs(this.query);

  @override
  List<Object> get props => [query];
}

class FilterPresidentialActs extends PresidentialActsEvent {
  final String category;

  const FilterPresidentialActs(this.category);

  @override
  List<Object> get props => [category];
}

// States
abstract class PresidentialActsState extends Equatable {
  const PresidentialActsState();

  @override
  List<Object> get props => [];
}

class PresidentialActsInitial extends PresidentialActsState {}

class PresidentialActsLoading extends PresidentialActsState {}

class PresidentialActsLoaded extends PresidentialActsState {
  final List<PresidentialAct> acts;
  final bool hasReachedEnd;
  final String? searchQuery;
  final String? selectedCategory;
  final int currentPage;

  const PresidentialActsLoaded({
    required this.acts,
    this.hasReachedEnd = false,
    this.searchQuery,
    this.selectedCategory,
    this.currentPage = 1,
  });

  @override
  List<Object> get props => [acts, hasReachedEnd, currentPage];

  PresidentialActsLoaded copyWith({
    List<PresidentialAct>? acts,
    bool? hasReachedEnd,
    String? searchQuery,
    String? selectedCategory,
    int? currentPage,
  }) {
    return PresidentialActsLoaded(
      acts: acts ?? this.acts,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

class PresidentialActsError extends PresidentialActsState {
  final String message;

  const PresidentialActsError(this.message);

  @override
  List<Object> get props => [message];
}

// Bloc
class PresidentialActsBloc extends Bloc<PresidentialActsEvent, PresidentialActsState> {
  final _pageSize = 10;

  PresidentialActsBloc() : super(PresidentialActsInitial()) {
    on<LoadPresidentialActs>(_onLoadPresidentialActs);
    on<LoadMorePresidentialActs>(_onLoadMorePresidentialActs);
    on<RefreshPresidentialActs>(_onRefreshPresidentialActs);
    on<SearchPresidentialActs>(_onSearchPresidentialActs);
    on<FilterPresidentialActs>(_onFilterPresidentialActs);
  }

  void _onLoadPresidentialActs(
    LoadPresidentialActs event,
    Emitter<PresidentialActsState> emit,
  ) async {
    try {
      emit(PresidentialActsLoading());

      // TODO: Implement API call
      // For now, using sample data
      await Future.delayed(const Duration(seconds: 1));
      final acts = List.generate(
        10,
        (index) => PresidentialAct(
          id: 'act_${event.page}_$index',
          title: 'Acte présidentiel ${event.page * 10 + index}',
          date: '2025-09-${index + 1}',
          content: 'Contenu de l\'acte ${event.page * 10 + index}',
          category: 'Décret',
          status: 'En vigueur',
        ),
      );

      emit(PresidentialActsLoaded(
        acts: acts,
        hasReachedEnd: acts.length < _pageSize,
        searchQuery: event.searchQuery,
        selectedCategory: event.category,
        currentPage: event.page,
      ));
    } catch (e) {
      emit(PresidentialActsError(e.toString()));
    }
  }

  void _onLoadMorePresidentialActs(
    LoadMorePresidentialActs event,
    Emitter<PresidentialActsState> emit,
  ) async {
    if (state is PresidentialActsLoaded) {
      final currentState = state as PresidentialActsLoaded;
      if (!currentState.hasReachedEnd) {
        try {
          // TODO: Implement API call
          // For now, using sample data
          await Future.delayed(const Duration(seconds: 1));
          final newActs = List.generate(
            10,
            (index) => PresidentialAct(
              id: 'act_${currentState.currentPage + 1}_$index',
              title: 'Acte présidentiel ${(currentState.currentPage + 1) * 10 + index}',
              date: '2025-09-${index + 1}',
              content: 'Contenu de l\'acte ${(currentState.currentPage + 1) * 10 + index}',
              category: 'Décret',
              status: 'En vigueur',
            ),
          );

          emit(currentState.copyWith(
            acts: [...currentState.acts, ...newActs],
            hasReachedEnd: newActs.length < _pageSize,
            currentPage: currentState.currentPage + 1,
          ));
        } catch (e) {
          emit(PresidentialActsError(e.toString()));
        }
      }
    }
  }

  void _onRefreshPresidentialActs(
    RefreshPresidentialActs event,
    Emitter<PresidentialActsState> emit,
  ) {
    add(const LoadPresidentialActs(page: 1));
  }

  void _onSearchPresidentialActs(
    SearchPresidentialActs event,
    Emitter<PresidentialActsState> emit,
  ) {
    add(LoadPresidentialActs(
      page: 1,
      searchQuery: event.query,
    ));
  }

  void _onFilterPresidentialActs(
    FilterPresidentialActs event,
    Emitter<PresidentialActsState> emit,
  ) {
    add(LoadPresidentialActs(
      page: 1,
      category: event.category,
    ));
  }
}
