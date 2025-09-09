part of 'news_detail_bloc.dart';

abstract class NewsDetailEvent extends Equatable {
  const NewsDetailEvent();

  @override
  List<Object> get props => [];
}

class LoadNewsDetailsEvent extends NewsDetailEvent {
  final int id;

  const LoadNewsDetailsEvent({required this.id});

  @override
  List<Object> get props => [id];
}
