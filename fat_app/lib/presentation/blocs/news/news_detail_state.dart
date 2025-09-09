part of 'news_detail_bloc.dart';

abstract class NewsDetailState extends Equatable {
  const NewsDetailState();

  @override
  List<Object> get props => [];
}

class NewsDetailsInitial extends NewsDetailState {}

class NewsDetailsLoading extends NewsDetailState {}

class NewsDetailsLoaded extends NewsDetailState {
  final NewsModel news;

  const NewsDetailsLoaded({required this.news});

  @override
  List<Object> get props => [news];
}

class NewsDetailsError extends NewsDetailState {
  final String message;

  const NewsDetailsError(this.message);

  @override
  List<Object> get props => [message];
}
