import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gallery_cleaner/core/di/injection_container.dart';
import 'package:gallery_cleaner/core/services/permission_service.dart';
import 'package:gallery_cleaner/features/gallery/presentation/bloc/gallery_bloc.dart';
import 'package:gallery_cleaner/features/gallery/presentation/pages/gallery_page.dart';
import 'package:gallery_cleaner/features/gallery/presentation/pages/permission_page.dart';
import 'package:mocktail/mocktail.dart';
import 'package:photo_manager/photo_manager.dart';

class MockPermissionService extends Mock implements PermissionService {}
class MockGalleryBloc extends Mock implements GalleryBloc {}

void main() {
  late MockPermissionService mockPermissionService;
  late MockGalleryBloc mockGalleryBloc;

  setUp(() async {
    mockPermissionService = MockPermissionService();
    mockGalleryBloc = MockGalleryBloc();
    
    // Register the mocks in sl
    if (sl.isRegistered<PermissionService>()) {
      await sl.unregister<PermissionService>();
    }
    sl.registerLazySingleton<PermissionService>(() => mockPermissionService);

    if (sl.isRegistered<GalleryBloc>()) {
      await sl.unregister<GalleryBloc>();
    }
    sl.registerLazySingleton<GalleryBloc>(() => mockGalleryBloc);

    // Mock Bloc stream and state
    when(() => mockGalleryBloc.stream).thenAnswer((_) => const Stream.empty());
    when(() => mockGalleryBloc.state).thenReturn(GalleryInitial());
    when(() => mockGalleryBloc.close()).thenAnswer((_) async => {});
  });

  tearDown(() async {
    await sl.reset();
  });

  Widget createWidgetUnderTest() {
    return const MaterialApp(
      home: GalleryPage(),
    );
  }

  group('GalleryPage', () {
    testWidgets('shows PermissionPage when permission is not granted', (tester) async {
      when(() => mockPermissionService.currentPermissionState)
          .thenAnswer((_) async => PermissionState.denied);

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pump(); // for initState checkPermission

      expect(find.byType(PermissionPage), findsOneWidget);
    });

    testWidgets('shows Gallery content when permission is granted', (tester) async {
      when(() => mockPermissionService.currentPermissionState)
          .thenAnswer((_) async => PermissionState.authorized);
      when(() => mockGalleryBloc.state).thenReturn(GalleryLoaded(images: const []));

      await tester.pumpWidget(createWidgetUnderTest());
      await tester.pump();

      expect(find.byType(PermissionPage), findsNothing);
      expect(find.text('Gallery Cleaner'), findsOneWidget);
    });
  });
}
