part of 'video_detail_bloc.dart';

abstract class VideoDetailEvent extends Equatable {
  const VideoDetailEvent();

  @override
  List<Object> get props => [];
}

class LoadVideoDetailsEvent extends VideoDetailEvent {
  final int id;

  const LoadVideoDetailsEvent({required this.id});

  @override
  List<Object> get props => [id];
}
