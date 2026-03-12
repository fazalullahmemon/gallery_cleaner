import '../repositories/i_trash_repository.dart';

class CleanupExpiredTrash {
  final ITrashRepository repository;

  CleanupExpiredTrash(this.repository);

  Future<void> call({int daysThreshold = 30}) {
    return repository.cleanupExpired(daysThreshold);
  }
}
