import '../../../data/models/home_data_model.dart';

abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final HomeDataModel homeData;

  HomeLoaded({required this.homeData});
}

class HomeRefreshed extends HomeState {
  final HomeDataModel homeData;

  HomeRefreshed({required this.homeData});
}

class HomeError extends HomeState {
  final String message;

  HomeError({required this.message});
}
