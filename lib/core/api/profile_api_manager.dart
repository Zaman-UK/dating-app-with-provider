import 'package:appwrite/appwrite.dart';
import '../../data/models/request_models/profile_request_model.dart';
import '../../data/models/response_models/profile_response_model.dart';
import '../api/api_config.dart';

class ProfileApiManager {
  final Client client;
  late final Databases databases;
  late final Account account;

  ProfileApiManager(this.client) {
    databases = Databases(client);

    account = Account(client);
  }

  /// =========================================
  /// Get Profile By UserId
  /// =========================================
  Future<ProfileResponseModel?> getProfile(String userId) async {
    try {
      final response = await databases.listDocuments(
        databaseId: ApiConfig.databaseId,
        collectionId: ApiConfig.profilesCollectionId,
        queries: [Query.equal('user_id', userId)],
      );

      if (response.documents.isNotEmpty) {
        return ProfileResponseModel.fromJson(response.documents.first.data);
      }
      return null;
    } on AppwriteException catch (e) {
      print('❌ getProfile Error: ${e.message}');
      return null;
    }
  }

  /// =========================================
  /// Create Profile
  /// =========================================
  Future<ProfileResponseModel?> createProfile({
    required String userId,
    required ProfileRequestModel request,
  }) async {
    try {
      final response = await databases.createDocument(
        databaseId: ApiConfig.databaseId,
        collectionId: ApiConfig.profilesCollectionId,
        documentId: userId, // one profile per user
        data: request.toJson(),
        permissions: [
          Permission.read(Role.any()), // anyone can read
          Permission.update(Role.user(userId)), // only owner can update
          Permission.delete(Role.user(userId)),
        ],
      );

      return ProfileResponseModel.fromJson(response.data);
    } on AppwriteException catch (e) {
      print('❌ createProfile Error: ${e.message}');
      return null;
    }
  }

  /// =========================================
  /// Update Profile
  /// =========================================
  Future<ProfileResponseModel?> updateProfile({
    required String userId,
    required ProfileRequestModel request,
  }) async {
    try {
      final response = await databases.updateDocument(
        databaseId: ApiConfig.databaseId,
        collectionId: ApiConfig.profilesCollectionId,
        documentId: userId,
        data: request.toJson(),
      );

      return ProfileResponseModel.fromJson(response.data);
    } on AppwriteException catch (e) {
      print('❌ updateProfile Error: ${e.message}');
      return null;
    }
  }

  /// =========================================
  /// Delete Profile
  /// =================================
  Future<void> deleteProfile(String userId) async {
    try {
      await databases.deleteDocument(
        databaseId: ApiConfig.databaseId,
        collectionId: ApiConfig.profilesCollectionId,
        documentId: userId,
      );
    } on AppwriteException catch (e) {
      print('❌ deleteProfile Error: ${e.message}');
    }
  }

  /// =========================================
  /// Get Profile By Any UserId (for Lobby / Chat)
  /// =========================================
  Future<ProfileResponseModel?> getProfileByUserId(String userId) async {
    try {
      final response = await databases.listDocuments(
        databaseId: ApiConfig.databaseId,
        collectionId: ApiConfig.profilesCollectionId,
        queries: [Query.equal('user_id', userId)],
      );

      if (response.documents.isNotEmpty) {
        return ProfileResponseModel.fromJson(response.documents.first.data);
      }

      return null;
    } on AppwriteException catch (e) {
      print('❌ getProfileByUserId Error: ${e.message}');
      return null;
    }
  }
}
