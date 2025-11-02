import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const _key = 'upi_token';
  static SharedPreferences? _prefs;

  static Future<void> init() async {
    _prefs ??= await SharedPreferences.getInstance();
  }

  static Future<void> saveToken(String token) async {
    await _prefs?.setString(_key, token);
  }

  static Future<String?> getToken() async {
    return _prefs?.getString(_key);
  }

  static Future<void> clear() async {
    await _prefs?.remove(_key);
  }
}
