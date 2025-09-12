import 'package:equatable/equatable.dart';

abstract class PublicationsEvent extends Equatable {
  const PublicationsEvent();

  @override
  List<Object> get props => [];
}

class LoadPublications extends PublicationsEvent {}

class RefreshPublications extends PublicationsEvent {}
