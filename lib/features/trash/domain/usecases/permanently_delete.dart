import '../entities/trash_image.dart';
import '../repositories/i_trash_repository.dart';

class PermanentlyDelete {
  final ITrashRepository repository;

  PermanentlyDelete(this.repository);

  Future<void> call(TrashImage image) {
    return repository.deleteForever(image);
  }
}
