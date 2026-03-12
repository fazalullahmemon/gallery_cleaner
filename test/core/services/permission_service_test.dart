import 'package:flutter_test/flutter_test.dart';
import 'package:gallery_cleaner/core/services/permission_service.dart';
import 'package:gallery_cleaner/core/utils/photo_manager_wrapper.dart';
import 'package:mocktail/mocktail.dart';
import 'package:photo_manager/photo_manager.dart';

class MockPhotoManagerWrapper extends Mock implements PhotoManagerWrapper {}

void main() {
  late PermissionServiceImpl permissionService;
  late MockPhotoManagerWrapper mockPhotoManager;

  setUp(() {
    mockPhotoManager = MockPhotoManagerWrapper();
    permissionService = PermissionServiceImpl(mockPhotoManager);
  });

  group('PermissionService', () {
    test('requestGalleryPermission returns true when authorized', () async {
      when(() => mockPhotoManager.requestPermissionExtend())
          .thenAnswer((_) async => PermissionState.authorized);

      final result = await permissionService.requestGalleryPermission();

      expect(result, isTrue);
      verify(() => mockPhotoManager.requestPermissionExtend()).called(1);
    });

    test('requestGalleryPermission returns false when denied', () async {
      when(() => mockPhotoManager.requestPermissionExtend())
          .thenAnswer((_) async => PermissionState.denied);

      final result = await permissionService.requestGalleryPermission();

      expect(result, isFalse);
      verify(() => mockPhotoManager.requestPermissionExtend()).called(1);
    });

    test('currentPermissionState returns the state from photo manager', () async {
      when(() => mockPhotoManager.getPermissionState())
          .thenAnswer((_) async => PermissionState.authorized);

      final result = await permissionService.currentPermissionState;

      expect(result, PermissionState.authorized);
      verify(() => mockPhotoManager.getPermissionState()).called(1);
    });
  });
}
