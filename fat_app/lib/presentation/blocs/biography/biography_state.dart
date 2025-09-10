import 'package:equatable/equatable.dart';
import '../../../data/models/biography_model.dart';

abstract class BiographyState extends Equatable {
  const BiographyState();

  @override
  List<Object> get props => [];
}

class BiographyInitial extends BiographyState {}

class BiographyLoading extends BiographyState {}

class BiographyLoaded extends BiographyState {
  final BiographyModel biography;

  const BiographyLoaded(this.biography);

  @override
  List<Object> get props => [biography];
}

class BiographyError extends BiographyState {
  final String message;

  const BiographyError(this.message);

  @override
  List<Object> get props => [message];
}
