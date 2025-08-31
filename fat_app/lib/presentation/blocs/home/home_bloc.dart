import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/content_repository.dart';
import 'home_event.dart';
import 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final ContentRepository _contentRepository;

  HomeBloc({required ContentRepository contentRepository})
      : _contentRepository = contentRepository,
        super(HomeInitial()) {
    on<LoadHomeData>(_onLoadHomeData);
    on<RefreshHomeData>(_onRefreshHomeData);
  }

  Future<void> _onLoadHomeData(
    LoadHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());

    final result = await _contentRepository.getHomeData();
    
    result.fold(
      (failure) => emit(HomeError(message: failure.message)),
      (homeData) => emit(HomeLoaded(homeData: homeData)),
    );
  }

  Future<void> _onRefreshHomeData(
    RefreshHomeData event,
    Emitter<HomeState> emit,
  ) async {
    final result = await _contentRepository.getHomeData(forceRefresh: true);
    
    result.fold(
      (failure) => emit(HomeError(message: failure.message)),
      (homeData) => emit(HomeRefreshed(homeData: homeData)),
    );
  }
}
