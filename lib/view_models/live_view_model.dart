import 'package:flutter/material.dart';
import '../core/api/live_user_api_manager.dart';
import 'auth_view_model.dart';
import '../../data/models/response_models/live_response_model.dart';

class LiveViewModel extends ChangeNotifier {
  final LiveApiManager _apiManager;
   AuthViewModel authVM;

  LiveViewModel(this._apiManager, this.authVM);

  List<LiveResponseModel> _liveUsers = [];
  bool _isLoading = false;

  List<LiveResponseModel> get liveUsers => _liveUsers;
  bool get isLoading => _isLoading;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  Future<void> loadLiveUsers() async {
    try {
      _setLoading(true);
      final token = authVM.currentUser?.jwtToken;
      if (token == null) return;

      _liveUsers = await _apiManager.getLiveUsers(token);
    } finally {
      _setLoading(false);
    }
  }
}
