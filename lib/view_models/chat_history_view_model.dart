import 'package:flutter/material.dart';
import '../core/api/chat_history_api_manager.dart';
import '../core/api/profile_api_manager.dart';
import '../core/api/lobby_api_manager.dart';
import '../data/models/response_models/lobby_response_model.dart';

class ChatHistoryItem {
  final String userId;
  final String name;
  final String? avatar;
  final bool isOnline;
  final String? lastMessage;


  ChatHistoryItem({
    required this.userId,
    required this.name,
    this.avatar,
    required this.isOnline,
    this.lastMessage,

  });
}

class ChatHistoryViewModel extends ChangeNotifier {
  final ChatHistoryApiManager chatApi;
  final ProfileApiManager profileApi;
  final LobbyApiManager lobbyApi;


  ChatHistoryViewModel({
    required this.chatApi,
    required this.profileApi,
    required this.lobbyApi,

  });

  bool _isLoading = false;
  bool get isLoading => _isLoading;



  final List<ChatHistoryItem> _chatList = [];
  List<ChatHistoryItem> get chatList => _chatList;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  /// Fetch all chat history for current user
  Future<void> fetchChatHistory(String currentUserId, String token) async {
    _setLoading(true);
    _chatList.clear();

    try {
      // 1️⃣ Get chat history
      final chats = await chatApi.getChatHistory(currentUserId, token);

      for (var chat in chats) {
        // 2️⃣ Determine the other user
        final otherUserId = chat.senderId == currentUserId
            ? chat.receiverId
            : chat.senderId;

        if (otherUserId == null) continue;

        // 3️⃣ Get profile (pass token)
        final profile = await profileApi.getProfile(otherUserId);

        // 4️⃣ Get lobby info (all users, then find the one we want)
        final lobbyList = await lobbyApi.getLobbyUsers(currentUserId, token);
        final lobby = lobbyList.cast<LobbyResponseModel?>().firstWhere(
          (l) => l?.userId == otherUserId,
          orElse: () => null,
        );

        _chatList.add(
          ChatHistoryItem(
            userId: otherUserId,
            name: profile?.name ?? 'User',
            avatar: profile?.avatar,
            isOnline: lobby?.isOnline ?? false,
            lastMessage: chat.message,
          ),
        );
      }
    } catch (e) {
      debugPrint('Error fetching chat history: $e');
    } finally {
      _setLoading(false);
    }
  }
}
