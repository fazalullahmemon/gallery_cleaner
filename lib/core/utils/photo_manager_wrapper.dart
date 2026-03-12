import 'package:photo_manager/photo_manager.dart';

class PhotoManagerWrapper {
  Future<PermissionState> requestPermissionExtend() => PhotoManager.requestPermissionExtend();
  Future<PermissionState> getPermissionState() => PhotoManager.getPermissionState(
        requestOption: const PermissionRequestOption(),
      );
}
