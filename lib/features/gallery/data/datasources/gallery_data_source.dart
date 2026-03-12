import 'package:photo_manager/photo_manager.dart';
import '../../domain/entities/gallery_image.dart';

abstract class GalleryDataSource {
  Future<List<GalleryImage>> getGalleryImages({required int page, required int size});
}

class GalleryDataSourceImpl implements GalleryDataSource {
  @override
  Future<List<GalleryImage>> getGalleryImages({required int page, required int size}) async {
    final List<AssetPathEntity> paths = await PhotoManager.getAssetPathList(
      type: RequestType.image,
      onlyAll: true,
    );

    if (paths.isEmpty) return [];

    final List<AssetEntity> entities = await paths.first.getAssetListPaged(
      page: page,
      size: size,
    );

    return entities.map((e) => GalleryImage(id: e.id, asset: e)).toList();
  }
}
