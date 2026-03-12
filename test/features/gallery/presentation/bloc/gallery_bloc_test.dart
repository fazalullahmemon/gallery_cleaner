import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallery_cleaner/features/gallery/domain/entities/gallery_image.dart';
import 'package:gallery_cleaner/features/gallery/domain/usecases/get_gallery_images.dart';
import 'package:gallery_cleaner/features/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:gallery_cleaner/features/trash/domain/usecases/move_to_trash.dart';
import 'package:mocktail/mocktail.dart';
import 'package:photo_manager/photo_manager.dart';

class MockGetGalleryImages extends Mock implements GetGalleryImages {}
class MockMoveToTrash extends Mock implements MoveToTrash {}
class MockAssetEntity extends Mock implements AssetEntity {}
class MockFile extends Mock implements File {}

void main() {
  late GalleryBloc bloc;
  late MockGetGalleryImages mockGetGalleryImages;
  late MockMoveToTrash mockMoveToTrash;

  setUp(() {
    mockGetGalleryImages = MockGetGalleryImages();
    mockMoveToTrash = MockMoveToTrash();
    bloc = GalleryBloc(
      getGalleryImages: mockGetGalleryImages,
      moveToTrash: mockMoveToTrash,
    );
  });

  tearDown(() {
    bloc.close();
  });

  final mockAsset1 = MockAssetEntity();
  final mockAsset2 = MockAssetEntity();
  final mockFile = MockFile();

  final tImages = [
    GalleryImage(id: '1', asset: mockAsset1),
    GalleryImage(id: '2', asset: mockAsset2),
  ];

  group('GalleryBloc', () {
    test('initial state should be GalleryInitial', () {
      expect(bloc.state, GalleryInitial());
    });

    test('emits [Loading, Loaded] when images are loaded successfully', () async {
      when(() => mockGetGalleryImages(page: any(named: 'page'), size: any(named: 'size')))
          .thenAnswer((_) async => tImages);

      final expected = [
        GalleryLoading(),
        GalleryLoaded(images: tImages, hasReachedMax: true),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));

      bloc.add(LoadGalleryImages());
    });

    test('SwipeLeft should call MoveToTrash and remove the first image', () async {
      when(() => mockGetGalleryImages(page: any(named: 'page'), size: any(named: 'size')))
          .thenAnswer((_) async => tImages);
      when(() => mockAsset1.file).thenAnswer((_) async => mockFile);
      when(() => mockFile.path).thenReturn('/test/path');
      when(() => mockMoveToTrash(any(), any())).thenAnswer((_) async => {});

      // Load initial images
      bloc.add(LoadGalleryImages());
      await Future.delayed(Duration.zero);

      final expected = [
        GalleryLoaded(images: [tImages[1]], hasReachedMax: true),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));

      bloc.add(SwipeLeft(tImages[0]));
    });
  });
}
