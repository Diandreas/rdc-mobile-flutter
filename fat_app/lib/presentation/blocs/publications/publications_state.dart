import 'package:equatable/equatable.dart';
import '../../../data/models/publication_model.dart';

abstract class PublicationsState extends Equatable {
  const PublicationsState();

  @override
  List<Object> get props => [];
}

class PublicationsInitial extends PublicationsState {}

class PublicationsLoading extends PublicationsState {}

class PublicationsLoaded extends PublicationsState {
  final List<PublicationModel> publications;

  const PublicationsLoaded(this.publications);

  @override
  List<Object> get props => [publications];
}

class PublicationsError extends PublicationsState {
  final String message;

  const PublicationsError(this.message);

  @override
  List<Object> get props => [message];
}
