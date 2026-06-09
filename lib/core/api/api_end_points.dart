import 'api_config.dart';

class ApiEndPoints {
  // Collections
  static final String profiles =
      '${ApiConfig.baseUrl}/databases/${ApiConfig.databaseId}/collections/${ApiConfig.profilesCollectionId}/documents';

  static final String lobby =
      '${ApiConfig.baseUrl}/databases/${ApiConfig.databaseId}/collections/${ApiConfig.lobbyCollectionId}/documents';

  static final String live =
      '${ApiConfig.baseUrl}/databases/${ApiConfig.databaseId}/collections/${ApiConfig.liveCollectionId}/documents';

  static final String match =
      '${ApiConfig.baseUrl}/databases/${ApiConfig.databaseId}/collections/${ApiConfig.matchCollectionId}/documents';

  static final String likes =
      '${ApiConfig.baseUrl}/databases/${ApiConfig.databaseId}/collections/${ApiConfig.likesCollectionId}/documents';

  static final String chatHistory =
      '${ApiConfig.baseUrl}/databases/${ApiConfig.databaseId}/collections/${ApiConfig.chatHistoryCollectionId}/documents';

  static final String blocks =
      '${ApiConfig.baseUrl}/databases/${ApiConfig.databaseId}/collections/BLOCKS_COLLECTION_ID/documents';
  //
  // static final String uploadAvatar =
  //
  //     '${ApiConfig.baseUrl}/storage/buckets/${ApiConfig.avatarBucketId}/files/${response.$id}/view?project=${ApiConfig.projectId}';
  //
}
