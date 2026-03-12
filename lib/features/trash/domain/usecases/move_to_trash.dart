import '../repositories/i_trash_repository.dart';

class MoveToTrash {
  final ITrashRepository repository;

  MoveToTrash(this.repository);

  Future<void> call(String assetId, String originalPath) {
    return repository.moveToTrash(assetId, originalPath);
  }
}
