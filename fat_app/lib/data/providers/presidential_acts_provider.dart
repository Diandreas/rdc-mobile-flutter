import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:provider/provider.dart';
import '../models/presidential_act.dart';
import '../services/presidential_acts_service.dart';

final presidentialActsServiceProvider = Provider(create: (ref) => PresidentialActsService());

final presidentialActsProvider = StateNotifierProvider<PresidentialActsNotifier, PresidentialActsState>((ref) {
  final service = ref.watch(presidentialActsServiceProvider);
  return PresidentialActsNotifier(service);
});

class PresidentialActsState {
  final List<PresidentialAct> acts;
  final bool isLoading;
  final String? error;
  final int currentPage;
  final bool hasMore;
  final String? searchQuery;
  final String? selectedCategory;

  PresidentialActsState({
    this.acts = const [],
    this.isLoading = false,
    this.error,
    this.currentPage = 1,
    this.hasMore = true,
    this.searchQuery,
    this.selectedCategory,
  });

  PresidentialActsState copyWith({
    List<PresidentialAct>? acts,
    bool? isLoading,
    String? error,
    int? currentPage,
    bool? hasMore,
    String? searchQuery,
    String? selectedCategory,
  }) {
    return PresidentialActsState(
      acts: acts ?? this.acts,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
      searchQuery: searchQuery ?? this.searchQuery,
      selectedCategory: selectedCategory ?? this.selectedCategory,
    );
  }
}

class PresidentialActsNotifier extends StateNotifier<PresidentialActsState> {
  final PresidentialActsService _service;
  static const int _limit = 10;

  PresidentialActsNotifier(this._service) : super(PresidentialActsState()) {
    loadInitialActs();
  }

  Future<void> loadInitialActs() async {
    state = state.copyWith(isLoading: true, error: null);
    try {
      final acts = await _service.getPresidentialActs(
        page: 1,
        limit: _limit,
        searchQuery: state.searchQuery,
        category: state.selectedCategory,
      );
      state = state.copyWith(
        acts: acts,
        isLoading: false,
        currentPage: 1,
        hasMore: acts.length >= _limit,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> loadMore() async {
    if (state.isLoading || !state.hasMore) return;

    state = state.copyWith(isLoading: true);
    try {
      final nextPage = state.currentPage + 1;
      final moreActs = await _service.getPresidentialActs(
        page: nextPage,
        limit: _limit,
        searchQuery: state.searchQuery,
        category: state.selectedCategory,
      );

      state = state.copyWith(
        acts: [...state.acts, ...moreActs],
        isLoading: false,
        currentPage: nextPage,
        hasMore: moreActs.length >= _limit,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: e.toString(),
      );
    }
  }

  Future<void> search(String query) async {
    state = state.copyWith(
      searchQuery: query,
      currentPage: 1,
      acts: [],
    );
    await loadInitialActs();
  }

  Future<void> filterByCategory(String category) async {
    state = state.copyWith(
      selectedCategory: category,
      currentPage: 1,
      acts: [],
    );
    await loadInitialActs();
  }

  void clearFilters() {
    state = state.copyWith(
      searchQuery: null,
      selectedCategory: null,
      currentPage: 1,
      acts: [],
    );
    loadInitialActs();
  }
}
