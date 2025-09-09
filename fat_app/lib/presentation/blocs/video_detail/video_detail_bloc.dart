import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/video_model.dart';
import '../../../data/repositories/content_repository.dart';
import '../../../core/errors/failures.dart';

// Events
abstract class VideoDetailEvent extends Equatable {
  const VideoDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadVideoDetailsEvent extends VideoDetailEvent {
  final int id;

  const LoadVideoDetailsEvent({required this.id});

  @override
  List<Object> get props => [id];
}

// States
abstract class VideoDetailState extends Equatable {
  const VideoDetailState();

  @override
  List<Object?> get props => [];
}

class VideoDetailInitial extends VideoDetailState {}

class VideoDetailLoading extends VideoDetailState {}

class VideoDetailLoaded extends VideoDetailState {
  final VideoModel video;

  const VideoDetailLoaded({required this.video});

  @override
  List<Object> get props => [video];
}

class VideoDetailError extends VideoDetailState {
  final String message;

  const VideoDetailError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class VideoDetailBloc extends Bloc<VideoDetailEvent, VideoDetailState> {
  final ContentRepository _contentRepository;

  VideoDetailBloc(this._contentRepository) : super(VideoDetailInitial()) {
    on<LoadVideoDetailsEvent>(_onLoadVideoDetails);
  }

  Future<void> _onLoadVideoDetails(
    LoadVideoDetailsEvent event,
    Emitter<VideoDetailState> emit,
  ) async {
    emit(VideoDetailLoading());
    final result = await _contentRepository.getVideoDetail(event.id);

    result.fold(
      (failure) => emit(VideoDetailError(_getErrorMessage(failure))),
      (video) => emit(VideoDetailLoaded(video: video)),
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
