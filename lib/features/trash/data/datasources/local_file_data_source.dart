import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

abstract class LocalFileDataSource {
  Future<String> moveToTrash(String originalPath);
  Future<void> restoreFromTrash(String trashPath, String originalPath);
  Future<void> deleteForever(String trashPath);
}

class LocalFileDataSourceImpl implements LocalFileDataSource {
  Future<Directory> get _trashDir async {
    final appDir = await getApplicationDocumentsDirectory();
    final trash = Directory(p.join(appDir.path, '.trash'));
    if (!await trash.exists()) {
      await trash.create(recursive: true);
      // Create .nomedia file for Android
      if (Platform.isAndroid) {
        final nomedia = File(p.join(trash.path, '.nomedia'));
        await nomedia.create();
      }
    }
    return trash;
  }

  @override
  Future<String> moveToTrash(String originalPath) async {
    final trash = await _trashDir;
    final fileName = p.basename(originalPath);
    final trashPath = p.join(trash.path, fileName);
    
    final file = File(originalPath);
    if (!await file.exists()) {
      throw FileSystemException('Source file does not exist', originalPath);
    }

    await file.rename(trashPath);
    return trashPath;
  }

  @override
  Future<void> restoreFromTrash(String trashPath, String originalPath) async {
    final file = File(trashPath);
    if (!await file.exists()) {
      throw FileSystemException('Trash file does not exist', trashPath);
    }

    // Ensure directory exists
    final originalDir = Directory(p.dirname(originalPath));
    if (!await originalDir.exists()) {
      await originalDir.create(recursive: true);
    }

    await file.rename(originalPath);
  }

  @override
  Future<void> deleteForever(String trashPath) async {
    final file = File(trashPath);
    if (await file.exists()) {
      await file.delete();
    }
  }
}
