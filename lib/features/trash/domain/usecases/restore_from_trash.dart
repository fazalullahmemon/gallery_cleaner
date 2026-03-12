import '../entities/trash_image.dart';
import '../repositories/i_trash_repository.dart';

class RestoreFromTrash {
  final ITrashRepository repository;

  RestoreFromTrash(this.repository);

  Future<void> call(TrashImage image) {
    return repository.restoreFromTrash(image);
  }
}
