import 'package:equatable/equatable.dart';

enum MediaType { image, audio, video }

class MediaAsset extends Equatable {
  final String path;
  final MediaType type;
  final String? name;

  const MediaAsset({
    required this.path,
    required this.type,
    this.name,
  });

  @override
  List<Object?> get props => [path, type, name];
}
