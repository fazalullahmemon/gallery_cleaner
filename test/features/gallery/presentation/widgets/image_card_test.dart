import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallery_cleaner/features/gallery/domain/entities/gallery_image.dart';
import 'package:gallery_cleaner/features/gallery/presentation/widgets/image_card.dart';
import 'package:mocktail/mocktail.dart';
import 'package:photo_manager/photo_manager.dart';

class MockAssetEntity extends Mock implements AssetEntity {}

void main() {
  testWidgets('ImageCard should render', (tester) async {
    await tester.runAsync(() async {
      final mockAsset = MockAssetEntity();
      when(() => mockAsset.id).thenReturn('1');
      
      final image = GalleryImage(id: '1', asset: mockAsset);

      await tester.pumpWidget(MaterialApp(
        home: Scaffold(
          body: ImageCard(image: image),
        ),
      ));

      expect(find.byType(ImageCard), findsOneWidget);
    });
  });
}
