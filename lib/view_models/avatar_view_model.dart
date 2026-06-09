import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../core/api/avatar_api_manager.dart';

class AvatarViewModel extends ChangeNotifier {
  final AvatarApiManager _apiManager;

  AvatarViewModel(this._apiManager) {
    // Load current avatar on init
    loadCurrentAvatar();
  }

  bool _isUploading = false;
  bool get isUploading => _isUploading;

  String? _currentAvatarUrl;
  String? get currentAvatarUrl => _currentAvatarUrl;

  void _setUploading(bool value) {
    _isUploading = value;
    notifyListeners();
  }

  void _setCurrentAvatarUrl(String? url) {
    _currentAvatarUrl = url;
    notifyListeners();
  }

  /// Pick image from gallery
  Future<XFile?> pickImage() async {
    final picker = ImagePicker();
    final picked = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80, // optional compression
    );
    return picked;
  }

  /// Upload image and update avatar URL
  Future<String?> pickAndUploadAvatar() async {
    try {
      final picked = await pickImage();
      if (picked == null) return null;

      _setUploading(true);

      final url = await _apiManager.uploadAvatar(picked);

      if (url != null) {
        _setCurrentAvatarUrl(url);
      }

      return url;
    } finally {
      _setUploading(false);
    }
  }

  /// Load existing avatar from Appwrite preferences
  Future<void> loadCurrentAvatar() async {
    try {
      final prefs = await _apiManager.account.getPrefs();
      final url = prefs.data['avatarUrl'] as String?;
      if (url != null) {
        _setCurrentAvatarUrl(url);
      }
    } catch (e) {
      debugPrint('❌ Failed to load avatar from prefs: $e');
    }
  }
}
