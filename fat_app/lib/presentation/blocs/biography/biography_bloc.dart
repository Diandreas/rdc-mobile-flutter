import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/biography_model.dart';
import '../../../data/repositories/content_repository.dart';
import '../../../core/errors/failures.dart';

// Events
abstract class BiographyEvent extends Equatable {
  const BiographyEvent();

  @override
  List<Object?> get props => [];
}

class LoadBiographyEvent extends BiographyEvent {}

class RefreshBiographyEvent extends BiographyEvent {}

// States
abstract class BiographyState extends Equatable {
  const BiographyState();

  @override
  List<Object?> get props => [];
}

class BiographyInitial extends BiographyState {}

class BiographyLoading extends BiographyState {}

class BiographyLoaded extends BiographyState {
  final BiographyModel biography;

  const BiographyLoaded({required this.biography});

  @override
  List<Object> get props => [biography];
}

class BiographyError extends BiographyState {
  final String message;

  const BiographyError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class BiographyBloc extends Bloc<BiographyEvent, BiographyState> {
  final ContentRepository _contentRepository;

  BiographyBloc(this._contentRepository) : super(BiographyInitial()) {
    on<LoadBiographyEvent>(_onLoadBiography);
    on<RefreshBiographyEvent>(_onRefreshBiography);
  }

  Future<void> _onLoadBiography(
    LoadBiographyEvent event,
    Emitter<BiographyState> emit,
  ) async {
    emit(BiographyLoading());

    final result = await _contentRepository.getBiography();

    emit(result.fold(
      (failure) => BiographyError(_mapFailureToMessage(failure)),
      (biography) => BiographyLoaded(biography: biography),
    ));
  }

  Future<void> _onRefreshBiography(
    RefreshBiographyEvent event,
    Emitter<BiographyState> emit,
  ) async {
    final currentState = state;
    if (currentState is BiographyLoaded) {
      emit(BiographyLoading());
      final result = await _contentRepository.getBiography();
      emit(result.fold(
        (failure) => BiographyError(_mapFailureToMessage(failure)),
        (biography) => BiographyLoaded(biography: biography),
      ));
    }
  }

  String _mapFailureToMessage(Failure failure) {
    switch (failure.runtimeType) {
      case ServerFailure:
        return 'Erreur serveur. Veuillez réessayer plus tard.';
      case NetworkFailure:
        return 'Erreur de connexion. Vérifiez votre connexion internet.';
      case CacheFailure:
        return 'Erreur de cache. Veuillez réessayer.';
      default:
        return 'Une erreur inattendue s\'est produite.';
    }
  }
}
