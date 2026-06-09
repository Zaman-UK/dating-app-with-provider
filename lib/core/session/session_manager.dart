import 'package:shared_preferences/shared_preferences.dart';

class SessionManager {
  static const String _key = 'user_session';

  /// [0]=userId, [1]=email, [2]=token, [3]=sessionId
  static Future<void> save(List<String> session) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setStringList(_key, session);
  }

  static Future<List<String>?> load() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getStringList(_key);
  }

  static Future<void> clear() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_key);
  }
}
