import 'package:video_generator/domain/entities/media_entity.dart';

abstract class VideoRepository {
  Future<MediaAsset?> pickImage();
  Future<MediaAsset?> pickAudio();
  Future<String?> generateVideo({
    required String imagePath,
    required String audioPath,
    required Function(int) onProgress,
  });
  Future<void> shareVideo(String videoPath);
}
