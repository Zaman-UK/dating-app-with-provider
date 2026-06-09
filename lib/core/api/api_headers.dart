     import 'api_config.dart';

class ApiHeaders {
  /// 🔹 Basic header (no auth)
  static Map<String, String> basic() {
    return {
      'Content-Type': 'application/json',
      'X-Appwrite-Project': ApiConfig.projectId,
    };
  }

  /// 🔹 When you have JWT (for storage, database, protected routes)
  static Map<String, String> withJwt(String jwt) {
    return {
      'Content-Type': 'application/json',
      'X-Appwrite-Project': ApiConfig.projectId,
      'X-Appwrite-JWT': jwt,
    };
  }

  /// 🔹 When you have Session Secret (ONLY for generating JWT)
  static Map<String, String> withSession(String sessionSecret) {
    return {
      'Content-Type': 'application/json',
      'X-Appwrite-Project': ApiConfig.projectId,
      'X-Appwrite-Session': sessionSecret,
    };
  }
}
