import 'package:flutter_test/flutter_test.dart';
import 'package:gallery_cleaner/features/trash/domain/entities/trash_image.dart';
import 'package:gallery_cleaner/features/trash/domain/usecases/get_trash_images.dart';
import 'package:gallery_cleaner/features/trash/domain/usecases/restore_from_trash.dart';
import 'package:gallery_cleaner/features/trash/domain/usecases/permanently_delete.dart';
import 'package:gallery_cleaner/features/trash/presentation/bloc/trash_bloc.dart';
import 'package:mocktail/mocktail.dart';

class MockGetTrashImages extends Mock implements GetTrashImages {}
class MockRestoreFromTrash extends Mock implements RestoreFromTrash {}
class MockPermanentlyDelete extends Mock implements PermanentlyDelete {}

void main() {
  late TrashBloc bloc;
  late MockGetTrashImages mockGetTrashImages;
  late MockRestoreFromTrash mockRestoreFromTrash;
  late MockPermanentlyDelete mockPermanentlyDelete;

  setUp(() {
    mockGetTrashImages = MockGetTrashImages();
    mockRestoreFromTrash = MockRestoreFromTrash();
    mockPermanentlyDelete = MockPermanentlyDelete();
    bloc = TrashBloc(
      getTrashImages: mockGetTrashImages,
      restoreFromTrash: mockRestoreFromTrash,
      permanentlyDelete: mockPermanentlyDelete,
    );
  });

  tearDown(() {
    bloc.close();
  });

  final tImages = [
    TrashImage(
      id: 1,
      assetId: '1',
      originalPath: '/original/1.jpg',
      trashPath: '/trash/1.jpg',
      deletedAt: DateTime.now(),
    ),
  ];

  group('TrashBloc', () {
    test('initial state should have empty lists', () {
      expect(bloc.state, const TrashState());
    });

    test('emits [Loading, Loaded] when images are loaded successfully', () async {
      when(() => mockGetTrashImages()).thenAnswer((_) async => tImages);

      final expected = [
        const TrashState(isLoading: true),
        TrashState(images: tImages, isLoading: false),
      ];

      expectLater(bloc.stream, emitsInOrder(expected));

      bloc.add(LoadTrashImages());
    });

    test('ToggleSelection should update selectedImages set', () async {
      final image = tImages[0];
      
      bloc.add(ToggleSelection(image));
      await Future.delayed(Duration.zero);
      
      expect(bloc.state.selectedImages, {image});

      bloc.add(ToggleSelection(image));
      await Future.delayed(Duration.zero);
      
      expect(bloc.state.selectedImages, isEmpty);
    });
  });
}
