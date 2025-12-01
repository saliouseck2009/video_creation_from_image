import 'package:dartz/dartz.dart';
import 'package:video_generator/core/error/failures.dart';
import 'package:video_generator/core/usecases/usecase.dart';
import 'package:video_generator/domain/entities/media_entity.dart';
import 'package:video_generator/domain/repositories/video_repository.dart';

class PickAudio implements UseCase<MediaAsset?, NoParams> {
  final VideoRepository repository;

  PickAudio(this.repository);

  @override
  Future<Either<Failure, MediaAsset?>> call(NoParams params) async {
    try {
      final result = await repository.pickAudio();
      return Right(result);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}
