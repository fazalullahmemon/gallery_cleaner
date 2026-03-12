import 'package:gallery_cleaner/core/utils/logger.dart';
import '../../domain/entities/gallery_image.dart';
import '../../domain/repositories/i_gallery_repository.dart';
import '../datasources/gallery_data_source.dart';

class GalleryRepositoryImpl implements IGalleryRepository {
  final GalleryDataSource dataSource;

  GalleryRepositoryImpl({required this.dataSource});

  @override
  Future<List<GalleryImage>> getImages({int page = 0, int size = 50}) {
    logger.i('Fetching gallery images: page=$page, size=$size');
    return dataSource.getGalleryImages(page: page, size: size);
  }
}
