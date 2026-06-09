import 'package:flutter/material.dart';
import '../core/api/lobby_api_manager.dart';

import '../core/api/profile_api_manager.dart';
import 'auth_view_model.dart';
import '../data/models/response_models/lobby_response_model.dart';
import '../data/models/response_models/profile_response_model.dart';

class LobbyViewModel extends ChangeNotifier {
  final LobbyApiManager lobbyApi;
  final ProfileApiManager profileApi;
  AuthViewModel authVM;

  LobbyViewModel({
    required this.lobbyApi,
    required this.profileApi,
    required this.authVM,
  });

  List<LobbyResponseModel> _lobbyUsers = [];
  final Map<String, ProfileResponseModel> _profileCache = {};

  bool isLoading = false;

  List<LobbyResponseModel> get onlineUsers =>
      _lobbyUsers.where((u) => u.isOnline == true).toList();

  List<LobbyResponseModel> get offlineUsers =>
      _lobbyUsers.where((u) => u.isOnline == false).toList();

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  /// Fetch lobby users + cache profiles
  Future<void> fetchLobbyUsers() async {
    _setLoading(true);
    try {
      final userId = authVM.currentUser?.userId;
      final token = authVM.currentUser?.jwtToken;
      if (userId == null || token == null) return;

      // 1️⃣ Get lobby users
      _lobbyUsers = await lobbyApi.getLobbyUsers(userId, token);

      // 2️⃣ Cache profiles for all lobby users
      for (var lobbyUser in _lobbyUsers) {
        if (!_profileCache.containsKey(lobbyUser.userId)) {
          final profile = await profileApi.getProfileByUserId(
            lobbyUser.userId!,
          );
          if (profile != null) {
            _profileCache[lobbyUser.userId!] = profile;
          }
        }
      }
    } catch (e) {
      debugPrint("Lobby fetch error: $e");
    } finally {
      _setLoading(false);
    }
  }

  /// Helper to get profile of a lobby user
  ProfileResponseModel? getProfile(String userId) {
    return _profileCache[userId];
  }
}
