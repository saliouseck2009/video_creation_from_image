import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:video_generator/core/usecases/usecase.dart';
import 'package:video_generator/domain/entities/media_entity.dart';
import 'package:video_generator/domain/usecases/generate_video.dart';
import 'package:video_generator/domain/usecases/pick_audio.dart';
import 'package:video_generator/domain/usecases/pick_image.dart';
import 'package:video_generator/domain/usecases/share_video.dart';

part 'video_event.dart';
part 'video_state.dart';

class VideoBloc extends Bloc<VideoEvent, VideoState> {
  final PickImage pickImage;
  final PickAudio pickAudio;
  final GenerateVideo generateVideo;
  final ShareVideo shareVideo;

  VideoBloc({
    required this.pickImage,
    required this.pickAudio,
    required this.generateVideo,
    required this.shareVideo,
  }) : super(const VideoState()) {
    on<PickImageEvent>(_onPickImage);
    on<PickAudioEvent>(_onPickAudio);
    on<GenerateVideoEvent>(_onGenerateVideo);
    on<ShareVideoEvent>(_onShareVideo);
    on<ResetEvent>(_onReset);
  }

  Future<void> _onPickImage(PickImageEvent event, Emitter<VideoState> emit) async {
    final result = await pickImage(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        status: VideoStatus.failure,
        errorMessage: failure.message,
      )),
      (image) => emit(state.copyWith(image: image)),
    );
  }

  Future<void> _onPickAudio(PickAudioEvent event, Emitter<VideoState> emit) async {
    final result = await pickAudio(NoParams());
    result.fold(
      (failure) => emit(state.copyWith(
        status: VideoStatus.failure,
        errorMessage: failure.message,
      )),
      (audio) => emit(state.copyWith(audio: audio)),
    );
  }

  Future<void> _onGenerateVideo(GenerateVideoEvent event, Emitter<VideoState> emit) async {
    if (state.image == null) {
      emit(state.copyWith(
        status: VideoStatus.failure,
        errorMessage: 'Please select an image first',
      ));
      return;
    }

    MediaAsset? audio = state.audio;
    if (audio == null) {
      final audioResult = await pickAudio(NoParams());
      audio = audioResult.fold((_) => null, (value) => value);
      if (audio == null) {
        emit(state.copyWith(
          status: VideoStatus.failure,
          errorMessage: 'Unable to load bundled audio',
        ));
        return;
      }
      emit(state.copyWith(audio: audio));
    }

    emit(state.copyWith(status: VideoStatus.generating, progress: 0));

    final result = await generateVideo(GenerateVideoParams(
      imagePath: state.image!.path,
      audioPath: audio.path,
      onProgress: (progress) {
        // We could emit progress here if we want, but emitting state too fast might be an issue.
        // For now, let's just ignore or maybe throttle.
      },
    ));

    result.fold(
      (failure) => emit(state.copyWith(
        status: VideoStatus.failure,
        errorMessage: failure.message,
      )),
      (videoPath) => emit(state.copyWith(
        status: VideoStatus.success,
        videoPath: videoPath,
      )),
    );
  }

  Future<void> _onShareVideo(ShareVideoEvent event, Emitter<VideoState> emit) async {
    if (state.videoPath != null) {
      await shareVideo(ShareVideoParams(videoPath: state.videoPath!));
    }
  }

  void _onReset(ResetEvent event, Emitter<VideoState> emit) {
    emit(const VideoState());
  }
}
