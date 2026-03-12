import '../entities/trash_image.dart';
import '../repositories/i_trash_repository.dart';

class GetTrashImages {
  final ITrashRepository repository;

  GetTrashImages(this.repository);

  Future<List<TrashImage>> call() {
    return repository.getTrashImages();
  }
}
