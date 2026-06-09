import 'dart:io';
import 'package:flutter_image_compress/flutter_image_compress.dart';
import 'package:path/path.dart' as p;

class ImageCompressor {
  static const int maxSizeKB = 500;

  static Future<File> compress(File file) async {
    int quality = 95;
    File? result;

    final targetPath = p.join(
      file.parent.path,
      '${DateTime.now().millisecondsSinceEpoch}.jpg',
    );

    do {
      final compressedXFile =
      await FlutterImageCompress.compressAndGetFile(
        file.absolute.path,
        targetPath,
        quality: quality,
        format: CompressFormat.jpeg,
      );

      if (compressedXFile == null) {
        throw Exception('Image compression failed');
      }

      result = File(compressedXFile.path);
      final sizeKB = result.lengthSync() ~/ 1024;

      if (sizeKB <= maxSizeKB) break;
      quality -= 10;
    } while (quality > 20);

    return result;
  }
}
