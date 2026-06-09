import 'package:appwrite/appwrite.dart';
import '../core/api/profile_api_manager.dart';
import '../core/api/account_api_manager.dart';
import '../core/session/session_manager.dart';
import '../data/models/request_models/login_request_model.dart';
import '../data/models/request_models/signup_request_model.dart';
import '../data/models/response_models/login_response_model.dart';
import 'base_view_model.dart';

class AuthViewModel extends BaseViewModel {
  final AccountApiManager accountApiManager;
  final ProfileApiManager profileApiManager;
  AuthViewModel({
    required this.accountApiManager,
    required this.profileApiManager,
  });

  LoginResponseModel? _currentUser;
  LoginResponseModel? get currentUser => _currentUser;

  // ================= SIGNUP =================
  Future<bool> signup(String email, String password) async {
    setLoading(true);
    clearError();

    try {
      final request = SignupRequestModel(
        userId: ID.unique(), // SDK generates unique ID
        email: email,
        password: password,
      );

      // Call signup, no need to store userId locally
      await accountApiManager.signup(request);

      // Auto login after signup
      return await login(email, password);
    } catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  // ================= LOGIN =================
  Future<bool> login(String email, String password) async {
    setLoading(true);
    clearError();

    try {
      final request = LoginRequestModel(email: email, password: password);

      final session = await accountApiManager.login(request);

      _currentUser = session;

      await SessionManager.save([
        _currentUser!.userId!,
        _currentUser!.sessionId!,
        _currentUser!.jwtToken!,
      ]);

      notifyListeners();
      return true;
    } catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  // ================= AUTO LOGIN =================
  Future<bool> tryAutoLogin() async {
    final session = await SessionManager.load();
    if (session == null || session.length < 3) return false;

    _currentUser = LoginResponseModel(
      userId: session[0],
      sessionId: session[1],
      jwtToken: session[2],
    );

    notifyListeners();
    return true;
  }

  // ================= RESET PASSWORD =================
  Future<bool> resetPassword(String email) async {
    setLoading(true);
    clearError();

    try {
      await accountApiManager.resetPassword(email);
      return true;
    } catch (e) {
      setError(e.toString());
      return false;
    } finally {
      setLoading(false);
    }
  }

  Future<bool> hasProfile() async {
    if (_currentUser == null || _currentUser?.userId == null) {
      return false;
    }

    try {
      final profile = await profileApiManager.getProfileByUserId(
        _currentUser!.userId!,
      );

      return profile != null;
    } catch (_) {
      return false;
    }
  }

  Future<String> resolveInitialRoute() async {
    // Try auto login first
    if (_currentUser == null) {
      final success = await tryAutoLogin();
      if (!success) return '/login';
    }

    // Check if profile exists
    final hasProfileResult = await hasProfile();
    return hasProfileResult ? '/home' : '/profileRegisterView';
  }

  // ================= LOGOUT =================
  // ================= LOGOUT =================
  Future<void> logout() async {
    await accountApiManager.logout();
    await SessionManager.clear();
    _currentUser = null;
    notifyListeners();
  }
}
