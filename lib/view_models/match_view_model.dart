import 'package:flutter/material.dart';
import '../../core/api/match_api_manager.dart';
import 'auth_view_model.dart';

class MatchViewModel extends ChangeNotifier {
  final MatchApiManager _apiManager;
   AuthViewModel authVM;

  MatchViewModel(this._apiManager, this.authVM);

  List<dynamic> _matches = [];
  bool _isLoading = false;

  List<dynamic> get matches => _matches;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> loadMatches() async {
    try {
      _setLoading(true);
      final userId = authVM.currentUser?.userId;
      final token = authVM.currentUser?.jwtToken;
      if (userId == null || token == null) return;

      _matches = await _apiManager.getMyMatches(userId, token);
    } finally {
      _setLoading(false);
    }
  }
}
