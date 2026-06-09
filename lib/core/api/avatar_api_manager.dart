import 'dart:io';
import 'package:appwrite/appwrite.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import '../../core/utils/image_compressor.dart';
import 'api_config.dart';

class AvatarApiManager {
  final Client client;
  late final Account account;
  late final Storage storage;

  AvatarApiManager({required this.client}) {
    account = Account(client);
    storage = Storage(client);
  }

  /// Upload an image and return the URL
  Future<String?> uploadAvatar(XFile imageFile) async {
    try {
      // 1️⃣ Convert XFile → File
      File file = File(imageFile.path);

      // 2️⃣ Compress Image
      final compressedFile = await ImageCompressor.compress(file);

      // 3️⃣ Create InputFile
      final inputFile = InputFile.fromPath(
        path: compressedFile.path,
        filename: 'avatar_${DateTime.now().millisecondsSinceEpoch}.jpg',
      );

      // 4️⃣ Upload to Appwrite Storage
      final response = await storage.createFile(
        bucketId: ApiConfig.avatarBucketId, // 698abd43002c726a55c9
        fileId: ID.unique(),
        file: inputFile,
        permissions: [
          Permission.read(Role.any()), // anyone can view

        ],
      );

      // 5️⃣ Build raw file URL (Free Plan compatible)
      final imageUrl =
          '${ApiConfig.baseUrl}/storage/buckets/${ApiConfig.avatarBucketId}/files/${response.$id}/view?project=${ApiConfig.projectId}';

      // 6️⃣ Save URL in Appwrite user prefs
      final prefs = await account.getPrefs();
      final updatedPrefs = prefs.data..['avatarUrl'] = imageUrl;
      await account.updatePrefs(prefs: updatedPrefs);

      return imageUrl;

    } on AppwriteException catch (e) {
      debugPrint('❌ Avatar Upload Error: ${e.message}');
      return null;
    } catch (e) {
      debugPrint('❌ Unexpected Error: $e');
      return null;
    }
  }
}
