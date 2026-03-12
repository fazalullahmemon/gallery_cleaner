import '../entities/gallery_image.dart';

abstract class IGalleryRepository {
  Future<List<GalleryImage>> getImages({int page = 0, int size = 50});
}
