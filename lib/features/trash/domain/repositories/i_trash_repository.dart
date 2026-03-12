import '../entities/trash_image.dart';

abstract class ITrashRepository {
  Future<void> moveToTrash(String assetId, String originalPath);
  Future<void> restoreFromTrash(TrashImage image);
  Future<void> deleteForever(TrashImage image);
  Future<List<TrashImage>> getTrashImages();
  Future<void> cleanupExpired(int daysThreshold);
}
