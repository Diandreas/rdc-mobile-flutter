import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../data/repositories/content_repository.dart';
import 'rca_info_event.dart';
import 'rca_info_state.dart';

class RcaInfoBloc extends Bloc<RcaInfoEvent, RcaInfoState> {
  final ContentRepository _contentRepository;

  RcaInfoBloc({required ContentRepository contentRepository})
      : _contentRepository = contentRepository,
        super(RcaInfoInitial()) {
    on<LoadRcaInfo>(_onLoadRcaInfo);
  }

  Future<void> _onLoadRcaInfo(
    LoadRcaInfo event,
    Emitter<RcaInfoState> emit,
  ) async {
    emit(RcaInfoLoading());

    try {
      // Pour l'instant, on simule le chargement des données RCA
      // Dans une vraie implémentation, on pourrait charger des données depuis l'API
      await Future.delayed(const Duration(seconds: 1));
      
      emit(RcaInfoLoaded());
    } catch (e) {
      emit(RcaInfoError(message: e.toString()));
    }
  }
}