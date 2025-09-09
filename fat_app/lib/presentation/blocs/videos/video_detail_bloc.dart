import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fat_app/data/models/video_model.dart';
import 'package:fat_app/data/repositories/content_repository.dart';
import 'package:fat_app/core/errors/failures.dart';

part 'video_detail_event.dart';
part 'video_detail_state.dart';

class VideoDetailBloc extends Bloc<VideoDetailEvent, VideoDetailState> {
  final ContentRepository _contentRepository;

  VideoDetailBloc(this._contentRepository) : super(VideoDetailsInitial()) {
    on<LoadVideoDetailsEvent>(_onLoadVideoDetails);
  }

  Future<void> _onLoadVideoDetails(
    LoadVideoDetailsEvent event,
    Emitter<VideoDetailState> emit,
  ) async {
    emit(VideoDetailsLoading());
    final result = await _contentRepository.getVideoDetail(event.id);
    result.fold(
      (failure) => emit(VideoDetailsError(_getErrorMessage(failure))),
      (video) => emit(VideoDetailsLoaded(video: video)),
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