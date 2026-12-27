import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:fpdart/fpdart.dart';
import 'package:image_picker/image_picker.dart';
import 'package:zeina_seller/main.export.dart';

class FilePickerRepo {
  /// file_picker 13 can return a content:// file without a local path
  /// (Android Storage Access Framework). Copy those to a temp file so callers
  /// always get a real [File].
  Future<File> _toFile(PlatformFile picked) async {
    final path = picked.path;
    if (path != null) return File(path);
    final dir = await Directory.systemTemp.createTemp('picked_');
    final file = File('${dir.path}/${picked.name}');
    return file.writeAsBytes(await picked.readAsBytes());
  }

  FutureReport<File> pickImage([ImageSource? source]) async {
    return captureImage(source ?? ImageSource.gallery);
  }

  FutureReport<File> pickImageFromGallery() async {
    try {
      final result = await FilePicker.pickFile(
        type: FileType.custom,
        allowedExtensions: ['jpg', 'jpeg', 'png', 'jfif', 'webp', 'heif'],
      );
      if (result == null) {
        return left(Failure(TR.current.no_image_selected));
      }
      final file = await _toFile(result);

      Logger(file.path);
      return right(file);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureReport<File> captureImage(ImageSource source) async {
    final imgPicker = ImagePicker();

    final result = await imgPicker.pickImage(source: source);

    try {
      if (result == null) return left(Failure(TR.current.no_image_selected));
      final file = File(result.path);

      return right(file);
    } catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureReport<List<File>> pickFiles({
    List<String>? allowedExtensions,
    FileType type = FileType.any,
  }) async {
    try {
      final result = await FilePicker.pickFiles(
        type: allowedExtensions == null ? type : FileType.custom,
        allowedExtensions: allowedExtensions,
      );

      if (result.isEmpty) {
        return left(Failure(TR.current.no_file_selected));
      }

      return right(await Future.wait(result.map(_toFile)));
    } on PlatformException catch (e) {
      return left(Failure(e.message.toString()));
    } on Exception catch (e) {
      return left(Failure(e.toString()));
    }
  }

  FutureReport<File> pickFile({
    List<String>? allowedEx,
    FileType type = FileType.any,
  }) async {
    try {
      final t =
          (allowedEx == null || allowedEx.isEmpty) ? type : FileType.custom;

      final file = await FilePicker.pickFile(
        type: t,
        allowedExtensions: allowedEx,
      );
      if (file == null) return left(Failure(TR.current.no_file_selected));

      return right(await _toFile(file));
    } on PlatformException catch (e) {
      return left(Failure(e.message.toString()));
    } on Exception catch (e) {
      return left(Failure(e.toString()));
    }
  }
}

extension ImageSourceEx on ImageSource {
  IconData get icon {
    switch (this) {
      case ImageSource.camera:
        return Icons.camera_alt_outlined;
      case ImageSource.gallery:
        return Icons.image_outlined;
    }
  }
}
