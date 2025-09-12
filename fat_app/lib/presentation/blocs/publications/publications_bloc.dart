import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/content_repository.dart';
import 'publications_event.dart';
import 'publications_state.dart';

class PublicationsBloc extends Bloc<PublicationsEvent, PublicationsState> {
  final ContentRepository _contentRepository;

  PublicationsBloc({required ContentRepository contentRepository})
      : _contentRepository = contentRepository,
        super(PublicationsInitial()) {
    on<LoadPublications>(_onLoadPublications);
    on<RefreshPublications>(_onRefreshPublications);
  }

  Future<void> _onLoadPublications(
      LoadPublications event, Emitter<PublicationsState> emit) async {
    try {
      emit(PublicationsLoading());
      final publications = await _contentRepository.getPublications();
      emit(PublicationsLoaded(publications));
    } catch (e) {
      emit(PublicationsError(e.toString()));
    }
  }

  Future<void> _onRefreshPublications(
      RefreshPublications event, Emitter<PublicationsState> emit) async {
    try {
      final publications = await _contentRepository.getPublications();
      emit(PublicationsLoaded(publications));
    } catch (e) {
      emit(PublicationsError(e.toString()));
    }
  }
}
