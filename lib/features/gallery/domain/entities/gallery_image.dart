import 'package:equatable/equatable.dart';
import 'package:photo_manager/photo_manager.dart';

class GalleryImage extends Equatable {
  final String id;
  final AssetEntity asset;

  const GalleryImage({
    required this.id,
    required this.asset,
  });

  @override
  List<Object?> get props => [id, asset];
}
