import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/photo_model.dart';
import '../../../data/repositories/content_repository.dart';
import '../../../core/errors/failures.dart';

// Events
abstract class PhotoDetailEvent extends Equatable {
  const PhotoDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadPhotoDetailEvent extends PhotoDetailEvent {
  final int id;

  const LoadPhotoDetailEvent({required this.id});

  @override
  List<Object> get props => [id];
}

// States
abstract class PhotoDetailState extends Equatable {
  const PhotoDetailState();

  @override
  List<Object?> get props => [];
}

class PhotoDetailInitial extends PhotoDetailState {}

class PhotoDetailLoading extends PhotoDetailState {}

class PhotoDetailLoaded extends PhotoDetailState {
  final PhotoModel photo;

  const PhotoDetailLoaded({required this.photo});

  @override
  List<Object> get props => [photo];
}

class PhotoDetailError extends PhotoDetailState {
  final String message;

  const PhotoDetailError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class PhotoDetailBloc extends Bloc<PhotoDetailEvent, PhotoDetailState> {
  final ContentRepository _contentRepository;

  PhotoDetailBloc(this._contentRepository) : super(PhotoDetailInitial()) {
    on<LoadPhotoDetailEvent>(_onLoadPhotoDetail);
  }

  Future<void> _onLoadPhotoDetail(
    LoadPhotoDetailEvent event,
    Emitter<PhotoDetailState> emit,
  ) async {
    emit(PhotoDetailLoading());
    final result = await _contentRepository.getPhotoDetail(event.id);

    result.fold(
      (failure) => emit(PhotoDetailError(_getErrorMessage(failure))),
      (photo) => emit(PhotoDetailLoaded(photo: photo)),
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
