import '../../data/network/network_api_service.dart';
import 'api_end_points.dart';
import 'api_headers.dart';

class MatchApiManager {
  final NetworkApiService _apiService;

  MatchApiManager(this._apiService);

  /// ================================
  /// Create Match
  /// ================================
  Future<void> createMatch({
    required String user1Id,
    required String user2Id,
    required String token,
  }) async {
    final body = {
      "documentId": "match_${user1Id}_$user2Id",
      "data": {"user1_id": user1Id, "user2_id": user2Id},
    };

    await _apiService.postApi(
      ApiEndPoints.match,
      body,
      headers: ApiHeaders.withJwt(token),
    );
  }

  /// ================================
  /// Get My Matches
  /// ================================
  Future<List<dynamic>> getMyMatches(String userId, String token) async {
    final url =
        '${ApiEndPoints.match}'
        '?queries[]=equal("user1_id", ["$userId"])'
        '&queries[]=orderDesc("\$createdAt")';

    final response = await _apiService.getApi(
      url,
      headers: ApiHeaders.withJwt(token),
    );

    return response?['documents'] ?? [];
  }

  /// ================================
  /// Remove Match
  /// ================================
  Future<void> removeMatch({
    required String documentId,
    required String token,
  }) async {
    await _apiService.deleteApi(
      '${ApiEndPoints.match}/$documentId',
      headers: ApiHeaders.withJwt(token),
    );
  }
}
