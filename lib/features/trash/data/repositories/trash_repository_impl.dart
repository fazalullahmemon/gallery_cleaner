import 'package:isar/isar.dart';
import 'package:gallery_cleaner/core/utils/logger.dart';
import '../../domain/entities/trash_image.dart';
import '../../domain/repositories/i_trash_repository.dart';
import '../datasources/local_file_data_source.dart';
import '../models/trash_metadata.dart';

class TrashRepositoryImpl implements ITrashRepository {
  final Isar isar;
  final LocalFileDataSource localFileDataSource;

  TrashRepositoryImpl({required this.isar, required this.localFileDataSource});

  @override
  Future<void> moveToTrash(String assetId, String originalPath) async {
    logger.i('Moving asset to trash: $assetId, path: $originalPath');
    final trashPath = await localFileDataSource.moveToTrash(originalPath);
    
    final metadata = TrashMetadata()
      ..assetId = assetId
      ..originalPath = originalPath
      ..trashPath = trashPath
      ..deletedAt = DateTime.now();

    await isar.writeTxn(() async {
      await isar.trashMetadatas.put(metadata);
    });
  }

  @override
  Future<void> restoreFromTrash(TrashImage image) async {
    logger.i('Restoring image from trash: ${image.assetId}');
    await localFileDataSource.restoreFromTrash(image.trashPath, image.originalPath);
    await isar.writeTxn(() async {
      await isar.trashMetadatas.delete(image.id);
    });
  }

  @override
  Future<void> deleteForever(TrashImage image) async {
    logger.i('Permanently deleting image: ${image.assetId}');
    await localFileDataSource.deleteForever(image.trashPath);
    await isar.writeTxn(() async {
      await isar.trashMetadatas.delete(image.id);
    });
  }

  @override
  Future<List<TrashImage>> getTrashImages() async {
    logger.d('Fetching all trash images');
    final metadatas = await isar.trashMetadatas.where().findAll();
    return metadatas.map((m) => TrashImage(
      id: m.id,
      assetId: m.assetId,
      originalPath: m.originalPath,
      trashPath: m.trashPath,
      deletedAt: m.deletedAt,
    )).toList();
  }

  @override
  Future<void> cleanupExpired(int daysThreshold) async {
    logger.i('Cleaning up expired trash (older than $daysThreshold days)');
    final threshold = DateTime.now().subtract(Duration(days: daysThreshold));
    final expired = await isar.trashMetadatas
        .filter()
        .deletedAtLessThan(threshold)
        .findAll();

    logger.i('Found ${expired.length} expired items');
    for (final metadata in expired) {
      await localFileDataSource.deleteForever(metadata.trashPath);
      await isar.writeTxn(() async {
        await isar.trashMetadatas.delete(metadata.id);
      });
    }
  }
}
