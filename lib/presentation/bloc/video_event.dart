part of 'video_bloc.dart';

abstract class VideoEvent extends Equatable {
  const VideoEvent();

  @override
  List<Object> get props => [];
}

class PickImageEvent extends VideoEvent {}

class PickAudioEvent extends VideoEvent {}

class GenerateVideoEvent extends VideoEvent {}

class ShareVideoEvent extends VideoEvent {}

class ResetEvent extends VideoEvent {}
