import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:fat_app/data/models/photo_model.dart';
import 'package:fat_app/data/repositories/content_repository.dart';

// Événements
abstract class PhotoDetailEvent extends Equatable {
  const PhotoDetailEvent();

  @override
  List<Object> get props => [];
}

class LoadPhotoDetailEvent extends PhotoDetailEvent {
  final String id;

  const LoadPhotoDetailEvent({required this.id});

  @override
  List<Object> get props => [id];
}

// États
abstract class PhotoDetailState extends Equatable {
  const PhotoDetailState();

  @override
  List<Object> get props => [];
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

  const PhotoDetailError({required this.message});

  @override
  List<Object> get props => [message];
}

// Bloc
class PhotoDetailBloc extends Bloc<PhotoDetailEvent, PhotoDetailState> {
  final ContentRepository contentRepository;
  StreamSubscription? _photoSubscription;

  PhotoDetailBloc({required this.contentRepository}) : super(PhotoDetailInitial()) {
    on<LoadPhotoDetailEvent>(_onLoadPhotoDetail);
  }

  Future<void> _onLoadPhotoDetail(
    LoadPhotoDetailEvent event,
    Emitter<PhotoDetailState> emit,
  ) async {
    emit(PhotoDetailLoading());

    try {
      final photo = await contentRepository.getPhotoById(event.id);
      emit(PhotoDetailLoaded(photo: photo));
    } catch (e) {
      emit(PhotoDetailError(message: 'Erreur lors du chargement des détails de la photo'));
    }
  }

  @override
  Future<void> close() {
    _photoSubscription?.cancel();
    return super.close();
  }
}
