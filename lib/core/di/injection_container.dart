import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../services/permission_service.dart';
import '../utils/photo_manager_wrapper.dart';
import '../../features/gallery/data/datasources/gallery_data_source.dart';
import '../../features/gallery/data/repositories/gallery_repository_impl.dart';
import '../../features/gallery/domain/repositories/i_gallery_repository.dart';
import '../../features/gallery/domain/usecases/get_gallery_images.dart';
import '../../features/gallery/presentation/bloc/gallery_bloc.dart';
import '../../features/trash/data/datasources/local_file_data_source.dart';
import '../../features/trash/data/models/trash_metadata.dart';
import '../../features/trash/data/repositories/trash_repository_impl.dart';
import '../../features/trash/domain/repositories/i_trash_repository.dart';
import '../../features/trash/domain/usecases/move_to_trash.dart';
import '../../features/trash/domain/usecases/get_trash_images.dart';
import '../../features/trash/domain/usecases/restore_from_trash.dart';
import '../../features/trash/domain/usecases/permanently_delete.dart';
import '../../features/trash/domain/usecases/cleanup_expired_trash.dart';
import '../../features/trash/presentation/bloc/trash_bloc.dart';

final sl = GetIt.instance;

Future<void> init() async {
  // External
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open(
    [TrashMetadataSchema],
    directory: dir.path,
  );
  sl.registerLazySingleton(() => isar);

  // Core
  sl.registerLazySingleton(() => PhotoManagerWrapper());
  sl.registerLazySingleton<PermissionService>(() => PermissionServiceImpl(sl()));

  // Features - Gallery
  // Bloc
  sl.registerFactory(() => GalleryBloc(
        getGalleryImages: sl(),
        moveToTrash: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => GetGalleryImages(sl()));

  // Repository
  sl.registerLazySingleton<IGalleryRepository>(
    () => GalleryRepositoryImpl(dataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<GalleryDataSource>(() => GalleryDataSourceImpl());

  // Features - Trash
  // Bloc
  sl.registerFactory(() => TrashBloc(
        getTrashImages: sl(),
        restoreFromTrash: sl(),
        permanentlyDelete: sl(),
      ));

  // Use cases
  sl.registerLazySingleton(() => MoveToTrash(sl()));
  sl.registerLazySingleton(() => GetTrashImages(sl()));
  sl.registerLazySingleton(() => RestoreFromTrash(sl()));
  sl.registerLazySingleton(() => PermanentlyDelete(sl()));
  sl.registerLazySingleton(() => CleanupExpiredTrash(sl()));

  // Repository
  sl.registerLazySingleton<ITrashRepository>(
    () => TrashRepositoryImpl(isar: sl(), localFileDataSource: sl()),
  );

  // Data sources
  sl.registerLazySingleton<LocalFileDataSource>(() => LocalFileDataSourceImpl());
}
