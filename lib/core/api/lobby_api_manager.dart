import '../../data/models/response_models/lobby_response_model.dart';
import '../../data/network/network_api_service.dart';
import 'api_end_points.dart';
import 'api_headers.dart';

class LobbyApiManager {
  final NetworkApiService _apiService;

  LobbyApiManager(this._apiService);

  /// =====================================
  /// Get All Users (Online first)
  /// =====================================
  Future<List<LobbyResponseModel>> getLobbyUsers(
    String currentUserId,
    String token,
  ) async {
    final url =
        '${ApiEndPoints.lobby}'
        '?queries[]=notEqual("user_id", ["$currentUserId"])'
        '&queries[]=orderDesc("is_online")'
        '&queries[]=orderDesc("\$updatedAt")';

    final response = await _apiService.getApi(
      url,
      headers: ApiHeaders.withJwt(token),
    );

    if (response != null && response['documents'] != null) {
      return (response['documents'] as List)
          .map((json) => LobbyResponseModel.fromJson(json))
          .toList();
    }

    return [];
  }

  /// =====================================
  /// Update Online Status
  /// =====================================
  Future<void> updateOnlineStatus({
    required String documentId,
    required bool isOnline,
    required String token,
  }) async {
    final url = '${ApiEndPoints.lobby}/$documentId';

    final body = {
      "data": {"is_online": isOnline},
    };

    await _apiService.patchApi(
      url,
      body,
      headers: ApiHeaders.withJwt(token),
    );
  }

  /// =====================================
  /// Get Single User Lobby Info
  /// =====================================
  Future<LobbyResponseModel?> getUserLobby(String userId, String token) async {
    final url =
        '${ApiEndPoints.lobby}'
        '?queries[]=equal("user_id", ["$userId"])';

    final response = await _apiService.getApi(
      url,
      headers: ApiHeaders.withJwt(token),
    );

    if (response != null &&
        response['documents'] != null &&
        response['documents'].isNotEmpty) {
      return LobbyResponseModel.fromJson(response['documents'][0]);
    }

    return null;
  }
}
