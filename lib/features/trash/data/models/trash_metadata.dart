import 'package:isar/isar.dart';

part 'trash_metadata.g.dart';

@collection
class TrashMetadata {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String originalPath;

  late String trashPath;

  late DateTime deletedAt;

  late String assetId;
}
