import 'package:equatable/equatable.dart';

class TrashImage extends Equatable {
  final int id;
  final String assetId;
  final String originalPath;
  final String trashPath;
  final DateTime deletedAt;

  const TrashImage({
    required this.id,
    required this.assetId,
    required this.originalPath,
    required this.trashPath,
    required this.deletedAt,
  });

  @override
  List<Object?> get props => [id, assetId, originalPath, trashPath, deletedAt];
}
