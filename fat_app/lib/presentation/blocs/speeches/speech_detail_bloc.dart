import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';
import '../../../data/models/speech_model.dart';
import '../../../data/repositories/content_repository.dart';

// Events
abstract class SpeechDetailEvent extends Equatable {
  const SpeechDetailEvent();

  @override
  List<Object?> get props => [];
}

class LoadSpeechDetailEvent extends SpeechDetailEvent {
  final int speechId;

  const LoadSpeechDetailEvent(this.speechId);

  @override
  List<Object> get props => [speechId];
}

// States
abstract class SpeechDetailState extends Equatable {
  const SpeechDetailState();

  @override
  List<Object?> get props => [];
}

class SpeechDetailInitial extends SpeechDetailState {}

class SpeechDetailLoading extends SpeechDetailState {}

class SpeechDetailLoaded extends SpeechDetailState {
  final SpeechModel speech;

  const SpeechDetailLoaded(this.speech);

  @override
  List<Object> get props => [speech];
}

class SpeechDetailError extends SpeechDetailState {
  final String message;

  const SpeechDetailError(this.message);

  @override
  List<Object> get props => [message];
}

// BLoC
class SpeechDetailBloc extends Bloc<SpeechDetailEvent, SpeechDetailState> {
  final ContentRepository _contentRepository;

  SpeechDetailBloc({required ContentRepository contentRepository})
      : _contentRepository = contentRepository,
        super(SpeechDetailInitial()) {
    on<LoadSpeechDetailEvent>(_onLoadSpeechDetail);
  }

  Future<void> _onLoadSpeechDetail(
    LoadSpeechDetailEvent event,
    Emitter<SpeechDetailState> emit,
  ) async {
    try {
      emit(SpeechDetailLoading());

      final result = await _contentRepository.getSpeech(event.speechId);
      
      result.fold(
        (failure) => emit(SpeechDetailError(failure.message)),
        (speech) => emit(SpeechDetailLoaded(speech)),
      );
    } catch (e) {
      emit(SpeechDetailError(e.toString()));
    }
  }
}
