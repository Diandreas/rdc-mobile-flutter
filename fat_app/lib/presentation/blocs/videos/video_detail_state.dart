part of 'video_detail_bloc.dart';

abstract class VideoDetailState extends Equatable {
  const VideoDetailState();

  @override
  List<Object> get props => [];
}

class VideoDetailsInitial extends VideoDetailState {}

class VideoDetailsLoading extends VideoDetailState {}

class VideoDetailsLoaded extends VideoDetailState {
  final VideoModel video;

  const VideoDetailsLoaded({required this.video});

  @override
  List<Object> get props => [video];
}

class VideoDetailsError extends VideoDetailState {
  final String message;

  const VideoDetailsError(this.message);

  @override
  List<Object> get props => [message];
}
