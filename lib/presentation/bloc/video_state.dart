part of 'video_bloc.dart';

enum VideoStatus { initial, picking, generating, success, failure }

class VideoState extends Equatable {
  final MediaAsset? image;
  final MediaAsset? audio;
  final String? videoPath;
  final VideoStatus status;
  final String? errorMessage;
  final int progress;

  const VideoState({
    this.image,
    this.audio,
    this.videoPath,
    this.status = VideoStatus.initial,
    this.errorMessage,
    this.progress = 0,
  });

  VideoState copyWith({
    MediaAsset? image,
    MediaAsset? audio,
    String? videoPath,
    VideoStatus? status,
    String? errorMessage,
    int? progress,
  }) {
    return VideoState(
      image: image ?? this.image,
      audio: audio ?? this.audio,
      videoPath: videoPath ?? this.videoPath,
      status: status ?? this.status,
      errorMessage: errorMessage ?? this.errorMessage,
      progress: progress ?? this.progress,
    );
  }

  @override
  List<Object?> get props => [image, audio, videoPath, status, errorMessage, progress];
}
