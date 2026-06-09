import 'package:flutter/material.dart';

import '../core/api/my_like_api_manager.dart';
import '../data/models/response_models/profile_response_model.dart';
import 'auth_view_model.dart';

class MyLikesViewModel extends ChangeNotifier {
  final MyLikesApiManager _apiManager;
   AuthViewModel? authVM;

  MyLikesViewModel(this._apiManager, {this.authVM});

  bool _isLoading = false;

  bool get isLoading => _isLoading;
  List<ProfileResponseModel> likesList = [];

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> likeUser(String likedUserId) async {
    try {
      _setLoading(true);
      final userId = authVM!.currentUser?.userId;
      final token = authVM!.currentUser?.jwtToken;
      if (userId == null || token == null) return;

      await _apiManager.likeUser(
        likerId: userId,
        likedId: likedUserId,
        token: token,
      );
    } finally {
      _setLoading(false);
    }
  }
}
