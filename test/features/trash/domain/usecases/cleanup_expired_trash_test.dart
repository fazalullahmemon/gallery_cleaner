import 'package:flutter_test/flutter_test.dart';
import 'package:gallery_cleaner/features/trash/domain/repositories/i_trash_repository.dart';
import 'package:gallery_cleaner/features/trash/domain/usecases/cleanup_expired_trash.dart';
import 'package:mocktail/mocktail.dart';

class MockTrashRepository extends Mock implements ITrashRepository {}

void main() {
  late CleanupExpiredTrash usecase;
  late MockTrashRepository mockRepository;

  setUp(() {
    mockRepository = MockTrashRepository();
    usecase = CleanupExpiredTrash(mockRepository);
  });

  test('should call cleanupExpired on repository', () async {
    when(() => mockRepository.cleanupExpired(any())).thenAnswer((_) async => {});

    await usecase(daysThreshold: 30);

    verify(() => mockRepository.cleanupExpired(30)).called(1);
  });
}
