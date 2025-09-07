abstract class RcaInfoState {}

class RcaInfoInitial extends RcaInfoState {}

class RcaInfoLoading extends RcaInfoState {}

class RcaInfoLoaded extends RcaInfoState {}

class RcaInfoError extends RcaInfoState {
  final String message;

  RcaInfoError({required this.message});
}

