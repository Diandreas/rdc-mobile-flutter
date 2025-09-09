import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fat_app/data/models/news_model.dart';
import 'package:fat_app/data/repositories/content_repository.dart';
import 'package:fat_app/core/errors/failures.dart';

part 'news_detail_event.dart';
part 'news_detail_state.dart';

class NewsDetailBloc extends Bloc<NewsDetailEvent, NewsDetailState> {
  final ContentRepository _contentRepository;

  NewsDetailBloc(this._contentRepository) : super(NewsDetailsInitial()) {
    on<LoadNewsDetailsEvent>(_onLoadNewsDetails);
  }

  Future<void> _onLoadNewsDetails(
    LoadNewsDetailsEvent event,
    Emitter<NewsDetailState> emit,
  ) async {
    emit(NewsDetailsLoading());
    final result = await _contentRepository.getNewsDetail(event.id);
    result.fold(
      (failure) => emit(NewsDetailsError(_getErrorMessage(failure))),
      (news) => emit(NewsDetailsLoaded(news: news)),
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