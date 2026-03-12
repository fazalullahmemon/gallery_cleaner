import 'package:flutter_test/flutter_test.dart';
import 'package:gallery_cleaner/features/gallery/domain/entities/gallery_image.dart';
import 'package:gallery_cleaner/features/gallery/domain/repositories/i_gallery_repository.dart';
import 'package:gallery_cleaner/features/gallery/domain/usecases/get_gallery_images.dart';
import 'package:mocktail/mocktail.dart';
import 'package:photo_manager/photo_manager.dart';

class MockGalleryRepository extends Mock implements IGalleryRepository {}
class MockAssetEntity extends Mock implements AssetEntity {}

void main() {
  late GetGalleryImages usecase;
  late MockGalleryRepository mockRepository;

  setUp(() {
    mockRepository = MockGalleryRepository();
    usecase = GetGalleryImages(mockRepository);
  });

  final tImages = [
    GalleryImage(id: '1', asset: MockAssetEntity()),
  ];

  test('should get images from the repository', () async {
    when(() => mockRepository.getImages(page: any(named: 'page'), size: any(named: 'size')))
        .thenAnswer((_) async => tImages);

    final result = await usecase(page: 0, size: 50);

    expect(result, tImages);
    verify(() => mockRepository.getImages(page: 0, size: 50)).called(1);
  });
}
