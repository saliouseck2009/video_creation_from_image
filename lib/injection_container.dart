import 'package:get_it/get_it.dart';
import 'package:video_generator/data/repositories/video_repository_impl.dart';
import 'package:video_generator/domain/repositories/video_repository.dart';
import 'package:video_generator/domain/usecases/generate_video.dart';
import 'package:video_generator/domain/usecases/pick_audio.dart';
import 'package:video_generator/domain/usecases/pick_image.dart';
import 'package:video_generator/domain/usecases/share_video.dart';
import 'package:video_generator/presentation/bloc/video_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // Bloc
  sl.registerFactory(
    () => VideoBloc(
      pickImage: sl(),
      pickAudio: sl(),
      generateVideo: sl(),
      shareVideo: sl(),
    ),
  );

  // Use cases
  sl.registerLazySingleton(() => PickImage(sl()));
  sl.registerLazySingleton(() => PickAudio(sl()));
  sl.registerLazySingleton(() => GenerateVideo(sl()));
  sl.registerLazySingleton(() => ShareVideo(sl()));

  // Repository
  sl.registerLazySingleton<VideoRepository>(
    () => VideoRepositoryImpl(),
  );
}
