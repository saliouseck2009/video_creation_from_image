import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:video_generator/core/error/failures.dart';
import 'package:video_generator/core/usecases/usecase.dart';
import 'package:video_generator/domain/repositories/video_repository.dart';

class GenerateVideo implements UseCase<String?, GenerateVideoParams> {
  final VideoRepository repository;

  GenerateVideo(this.repository);

  @override
  Future<Either<Failure, String?>> call(GenerateVideoParams params) async {
    try {
      final result = await repository.generateVideo(
        imagePath: params.imagePath,
        audioPath: params.audioPath,
        onProgress: params.onProgress,
      );
      return Right(result);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}

class GenerateVideoParams extends Equatable {
  final String imagePath;
  final String audioPath;
  final Function(int) onProgress;

  const GenerateVideoParams({
    required this.imagePath,
    required this.audioPath,
    required this.onProgress,
  });

  @override
  List<Object> get props => [imagePath, audioPath];
}
