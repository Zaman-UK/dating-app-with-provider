import 'package:flutter/material.dart';
import '../core/api/profile_api_manager.dart';
import '../data/models/request_models/profile_request_model.dart';
import '../data/models/response_models/profile_response_model.dart';
import 'auth_view_model.dart';
import 'avatar_view_model.dart';

class ProfileRegisterViewModel extends ChangeNotifier {
  final ProfileApiManager _profileApiManager;
  AuthViewModel authVM;
  AvatarViewModel avatarVM;

  ProfileRegisterViewModel({
    required ProfileApiManager profileApiManager,
    required this.authVM,
    required this.avatarVM,
  }) : _profileApiManager = profileApiManager;

  ProfileResponseModel? _profile;
  ProfileResponseModel? get profile => _profile;

  bool isLoading = false;
  String? error;
  String? avatarUrl;

  final nameController = TextEditingController();
  final lastNameController = TextEditingController();
  final emailController = TextEditingController();
  final genderController = TextEditingController();
  final phoneController = TextEditingController();
  final heightController = TextEditingController();
  final countryController = TextEditingController();
  final interestedController = TextEditingController();
  final hobbiesController = TextEditingController();
  final bioController = TextEditingController();
  final dateOfBirthController = TextEditingController();

  void _setLoading(bool value) {
    isLoading = value;
    notifyListeners();
  }

  void setAvatar(String url) {
    avatarUrl = url;
    notifyListeners();
  }

  /// First-time profile registration
  Future<bool> registerProfile() async {
    _setLoading(true);
    error = null;

    try {
      final userId = authVM.currentUser?.userId;
      final token = authVM.currentUser?.jwtToken;
      if (userId == null || token == null) throw Exception('No logged-in user');
      debugPrint("JWT TOKEN: $token");

      final request = ProfileRequestModel(
        userId: userId,
        name: nameController.text,
        lastName: lastNameController.text,
        email: emailController.text,
        gender: genderController.text,
        phone: phoneController.text,
        height: heightController.text,
        countryCode: countryController.text,
        interested: interestedController.text,
        hobbies: hobbiesController.text,
        bio: bioController.text,
        avatar: avatarUrl, // only URL
        dateOfBirth: dateOfBirthController.text.isNotEmpty
            ? dateOfBirthController.text
            : null,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
      );

      final response = await _profileApiManager.createProfile(
        userId: userId,
        request: request,
      );

      if (response == null) {
        error = "Failed to create profile";
        return false;
      }

      _profile = response;
      return true;
    } catch (e) {
      error = e.toString();
      return false;
    } finally {
      _setLoading(false);
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    lastNameController.dispose();
    emailController.dispose();
    genderController.dispose();
    phoneController.dispose();
    heightController.dispose();
    countryController.dispose();
    interestedController.dispose();
    hobbiesController.dispose();
    bioController.dispose();
    dateOfBirthController.dispose();
    super.dispose();
  }
}
