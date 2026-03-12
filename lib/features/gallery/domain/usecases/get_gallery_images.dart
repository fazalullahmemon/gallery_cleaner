import '../entities/gallery_image.dart';
import '../repositories/i_gallery_repository.dart';

class GetGalleryImages {
  final IGalleryRepository repository;

  GetGalleryImages(this.repository);

  Future<List<GalleryImage>> call({int page = 0, int size = 50}) {
    return repository.getImages(page: page, size: size);
  }
}
