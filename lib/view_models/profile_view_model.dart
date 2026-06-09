import 'package:flutter/material.dart';
import '../core/api/profile_api_manager.dart';
import '../data/models/request_models/profile_request_model.dart';
import '../data/models/response_models/profile_response_model.dart';
import 'auth_view_model.dart';
import 'avatar_view_model.dart';

class ProfileViewModel extends ChangeNotifier {
  final ProfileApiManager _api;
  AuthViewModel authVM;
  AvatarViewModel avatarVM;

  ProfileResponseModel? _profile;
  bool _isLoading = false;
  String? _error;
  String? avatarUrl;

  ProfileResponseModel? get profile => _profile;
  bool get isLoading => _isLoading;
  String? get error => _error;

  ProfileViewModel({
    required ProfileApiManager api,
    required this.authVM,
    required this.avatarVM,
  }) : _api = api;

  void _setLoading(bool value) {
    _isLoading = value;
    notifyListeners();
  }

  void setAvatar(String url) {
    avatarUrl = url;
    notifyListeners();
  }

  /// Fetch current user profile
  Future<void> fetchProfile() async {
    try {
      _setLoading(true);
      final userId = authVM.currentUser?.userId;
      final token = authVM.currentUser?.jwtToken;
      if (userId == null || token == null) return;

      _profile = await _api.getProfile(userId);
    } catch (e) {
      _error = e.toString();
    } finally {
      _setLoading(false);
    }
  }

  /// Update full or partial profile
  Future<bool> updateProfile(ProfileRequestModel request) async {
    try {
      _setLoading(true);
      final userId = authVM.currentUser?.userId;
      final token = authVM.currentUser?.jwtToken;
      if (userId == null || token == null) return false;

      final updated = await _api.updateProfile(
        userId: userId,
        request: request,
      );

      if (updated != null) {
        _profile = updated;
        return true;
      }

      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  /// ================= New: Get any profile by userId =================
  Future<ProfileResponseModel?> getProfileByUserId(
    String userId,
    String token,
  ) async {
    try {
      return await _api.getProfileByUserId(userId);
    } catch (e) {
      _error = e.toString();
      return null;
    }
  }

  /// Shortcut to update only avatar
  Future<bool> updateAvatar(String avatarUrl) async {
    return await updateProfile(ProfileRequestModel(avatar: avatarUrl));
  }
}
