import '../../data/models/response_models/chat_history_reponse_model.dart';
import '../../data/network/network_api_service.dart';
import 'api_end_points.dart';
import 'api_headers.dart';

class ChatHistoryApiManager {
  final NetworkApiService _apiService;

  ChatHistoryApiManager(this._apiService);

  /// ================================
  /// Fetch messages for current user
  /// ================================
  Future<List<ChatHistoryResponseModel>> getChatHistory(
    String currentUserId,
    String token,
  ) async {
    final url =
        '${ApiEndPoints.chatHistory}'
        '?queries[]=equal("sender_id", ["$currentUserId"])'
        '&queries[]=orderDesc("\$createdAt")';

    final response = await _apiService.getApi(
      url,
      headers: ApiHeaders.withJwt(token),
    );

    if (response != null &&
        response['documents'] != null &&
        response['documents'].isNotEmpty) {
      return (response['documents'] as List)
          .map((json) => ChatHistoryResponseModel.fromJson(json))
          .toList();
    }

    return [];
  }

  /// ================================
  /// Delete single message
  /// ================================
  Future<void> deleteMessage(String documentId, String token) async {
    final url = '${ApiEndPoints.chatHistory}/$documentId';

    await _apiService.deleteApi(url, headers: ApiHeaders.withJwt(token));
  }

  // text messages
  Future<List<ChatHistoryResponseModel>> getConversation(
    String currentUserId,
    String otherUserId,
    String token,
  ) async {
    final url =
        '${ApiEndPoints.chatHistory}'
        '?queries[]=equal("sender_id", ["$currentUserId"])'
        '&queries[]=equal("receiver_id", ["$otherUserId"])'
        '&queries[]=orderAsc("\$createdAt")';

    final response = await _apiService.getApi(
      url,
      headers: ApiHeaders.withJwt(token),
    );

    if (response != null && response['documents'] != null) {
      return (response['documents'] as List)
          .map((json) => ChatHistoryResponseModel.fromJson(json))
          .toList();
    }

    return [];
  }

  /// ================================
  /// Clear conversation (2 users)
  /// ================================
  Future<void> clearConversation(
    String currentUserId,
    String otherUserId,
    String token,
  ) async {
    final url =
        '${ApiEndPoints.chatHistory}'
        '?queries[]=equal("sender_id", ["$currentUserId"])'
        '&queries[]=equal("receiver_id", ["$otherUserId"])';

    final response = await _apiService.getApi(
      url,
      headers: ApiHeaders.withJwt(token),
    );

    if (response != null && response['documents'] != null) {
      for (var doc in response['documents']) {
        await deleteMessage(doc['\$id'], token);
      }
    }
  }

  /// ================================
  /// Block user (using blocks collection)
  /// ================================
  Future<void> blockUser(
    String blockerId,
    String blockedId,
    String token,
  ) async {
    final body = {
      'documentId': 'block_${blockerId}_$blockedId',
      'data': {'blocker_id': blockerId, 'blocked_id': blockedId},
    };

    await _apiService.postApi(
      ApiEndPoints.blocks,
      body,
      headers: ApiHeaders.withJwt(token),
    );
  }
}
