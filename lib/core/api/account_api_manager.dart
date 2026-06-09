import 'package:appwrite/appwrite.dart';

import '../../data/models/request_models/login_request_model.dart';
import '../../data/models/request_models/signup_request_model.dart';
import '../../data/models/response_models/login_response_model.dart';
import '../../data/network/network_api_service.dart';
import 'api_config.dart';
import 'api_headers.dart';

class AccountApiManager {
  final NetworkApiService _apiService;

  AccountApiManager(this._apiService);

  // final client = Client()
  //     .setEndpoint('https://fra.cloud.appwrite.io/v1')
  //     .setProject('6987119f001467681ada');

  final client = Client()
      .setEndpoint(ApiConfig.baseUrl)
      .setProject(ApiConfig.projectId);

  late final account = Account(client);

  // ================= SIGNUP =================
  Future<String> signup(SignupRequestModel request) async {
    final user = await account.create(
      userId: request.userId, // ID.unique() from ViewModel
      email: request.email,
      password: request.password,
    );
    return user.$id;
  }

  // ================= LOGIN =================
  Future<LoginResponseModel> login(LoginRequestModel request) async {
    final session = await account.createEmailPasswordSession(
      email: request.email!,
      password: request.password!,
    );

    final jwtToken = await refreshJWT();

    return LoginResponseModel(
      userId: session.userId,
      sessionId: session.$id,
      jwtToken: jwtToken,
    );
  }

  // ================= REFRESH JWT =================
  Future<String> refreshJWT() async {
    try {
      final jwt = await account.createJWT();
      return jwt.jwt;
    } catch (e) {
      throw Exception('Failed to refresh JWT: $e');
    }
  }

  // ================= CURRENT USER =================
  Future<LoginResponseModel?> currentUser() async {
    try {
      final user = await account.get();
      final jwtToken = await refreshJWT();
      return LoginResponseModel(
        userId: user.$id,
        sessionId: '', // optional
        jwtToken: jwtToken,
      );
    } catch (_) {
      return null;
    }
  }

  // ================= LOGOUT =================
  Future<void> logout() async {
    await account.deleteSession(sessionId: 'current');
  }

  // ================= RESET PASSWORD =================
  Future<void> resetPassword(String email) async {
    final body = {'email': email};

    await _apiService.postApi(
      '${ApiConfig.baseUrl}/account/recovery',
      body,
      headers: ApiHeaders.basic(),
    );
  }
}
