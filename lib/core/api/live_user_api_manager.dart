import '../../data/models/response_models/live_response_model.dart';
import '../../data/network/network_api_service.dart';
import 'api_end_points.dart';
import 'api_headers.dart';

class LiveApiManager {
  final NetworkApiService _apiService;

  LiveApiManager(this._apiService);

  /// ================================
  /// Get all live users (isOnline = true)
  /// ================================
  Future<List<LiveResponseModel>> getLiveUsers(String token) async {
    final url =
        '${ApiEndPoints.live}'
        '?queries[]=equal("is_online", [true])'
        '&queries[]=orderDesc("\$createdAt")';

    final response =
    await _apiService.getApi(url, headers: ApiHeaders.withJwt(token));

    if (response != null && response['documents'] != null) {
      return (response['documents'] as List)
          .map((json) => LiveResponseModel.fromJson(json))
          .toList();
    }

    return [];
  }

  /// ================================
  /// Start Live (set isOnline = true)
  /// ================================
  Future<void> startLive({
    required String userId,
    required String token,
    required String title,
  }) async {
    final body = {
      "documentId": userId,
      "data": {
        "user_id": userId,
        "is_online": true,
        "title": title,
      }
    };

    await _apiService.postApi(
      ApiEndPoints.live,
      body,
      headers: ApiHeaders.withJwt(token),
    );
  }

  /// ================================
  /// Stop Live (set isOnline = false)
  /// ================================
  Future<void> stopLive({
    required String userId,
    required String documentId,
    required String token,
  }) async {
    final url = '${ApiEndPoints.live}/$documentId';

    final body = {
      "data": {
        "is_online": false,
      }
    };

    await _apiService.patchApi(
      url,
      body,
      headers: ApiHeaders.withJwt(token),
    );
  }

  /// ================================
  /// Get single user live status
  /// ================================
  Future<LiveResponseModel?> getUserLiveStatus(
      String userId,
      String token,
      ) async {
    final url =
        '${ApiEndPoints.live}'
        '?queries[]=equal("user_id", ["$userId"])';

    final response =
    await _apiService.getApi(url, headers: ApiHeaders.withJwt(token));

    if (response != null &&
        response['documents'] != null &&
        response['documents'].isNotEmpty) {
      return LiveResponseModel.fromJson(response['documents'][0]);
    }

    return null;
  }
}
