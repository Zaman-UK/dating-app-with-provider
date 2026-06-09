import '../../data/network/network_api_service.dart';
import 'api_end_points.dart';
import 'api_headers.dart';

class MyLikesApiManager {
  final NetworkApiService _apiService;

  MyLikesApiManager(this._apiService);

  /// ================================
  /// Like User
  /// ================================
  Future<void> likeUser({
    required String likerId,
    required String likedId,
    required String token,
  }) async {
    final body = {
      "documentId": "like_${likerId}_$likedId",
      "data": {
        "liker_id": likerId,
        "liked_id": likedId,
      }
    };

    await _apiService.postApi(
      ApiEndPoints.likes,
      body,
      headers: ApiHeaders.withJwt(token),
    );
  }

  /// ================================
  /// Unlike User
  /// ================================
  Future<void> unlikeUser({
    required String likerId,
    required String likedId,
    required String token,
  }) async {
    final documentId = "like_${likerId}_$likedId";

    await _apiService.deleteApi(
      '${ApiEndPoints.likes}/$documentId',
      headers: ApiHeaders.withJwt(token),
    );
  }

  /// ================================
  /// Get My Likes (I liked others)
  /// ================================
  Future<List<dynamic>> getMyLikes(
      String userId,
      String token,
      ) async {
    final url =
        '${ApiEndPoints.likes}'
        '?queries[]=equal("liker_id", ["$userId"])'
        '&queries[]=orderDesc("\$createdAt")';

    final response =
    await _apiService.getApi(url, headers: ApiHeaders.withJwt(token));

    return response?['documents'] ?? [];
  }

  /// ================================
  /// Get Users Who Liked Me
  /// ================================
  Future<List<dynamic>> getUsersWhoLikedMe(
      String userId,
      String token,
      ) async {
    final url =
        '${ApiEndPoints.likes}'
        '?queries[]=equal("liked_id", ["$userId"])'
        '&queries[]=orderDesc("\$createdAt")';

    final response =
    await _apiService.getApi(url, headers: ApiHeaders.withJwt(token));

    return response?['documents'] ?? [];
  }
}
