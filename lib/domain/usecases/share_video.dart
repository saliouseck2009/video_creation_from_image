import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:video_generator/core/error/failures.dart';
import 'package:video_generator/core/usecases/usecase.dart';
import 'package:video_generator/domain/repositories/video_repository.dart';

class ShareVideo implements UseCase<void, ShareVideoParams> {
  final VideoRepository repository;

  ShareVideo(this.repository);

  @override
  Future<Either<Failure, void>> call(ShareVideoParams params) async {
    try {
      await repository.shareVideo(params.videoPath);
      return const Right(null);
    } catch (e) {
      return Left(GeneralFailure(e.toString()));
    }
  }
}

class ShareVideoParams extends Equatable {
  final String videoPath;

  const ShareVideoParams({required this.videoPath});

  @override
  List<Object> get props => [videoPath];
}
