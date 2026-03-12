import 'package:photo_manager/photo_manager.dart';
import '../utils/photo_manager_wrapper.dart';

abstract class PermissionService {
  Future<bool> requestGalleryPermission();
  Future<PermissionState> get currentPermissionState;
}

class PermissionServiceImpl implements PermissionService {
  final PhotoManagerWrapper _photoManager;

  PermissionServiceImpl(this._photoManager);

  @override
  Future<bool> requestGalleryPermission() async {
    final PermissionState state = await _photoManager.requestPermissionExtend();
    return state == PermissionState.authorized || state == PermissionState.limited;
  }

  @override
  Future<PermissionState> get currentPermissionState => _photoManager.getPermissionState();
}
