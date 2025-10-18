import 'package:shared_preferences/shared_preferences.dart';

class PrefsService {
  static late SharedPreferences _prefs;

  // --- Khởi tạo SharedPreferences ---
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // --- Counter ---
  static int getCounter() => _prefs.getInt('counter') ?? 0;
  static Future<void> setCounter(int v) async => await _prefs.setInt('counter', v);

  // --- Auth ---
  static bool isLoggedIn() => _prefs.getBool('logged_in') ?? false;
  static Future<void> setLoggedIn(bool v) async => await _prefs.setBool('logged_in', v);

  static String? getUsername() => _prefs.getString('username');
  static Future<void> setUsername(String name) async => await _prefs.setString('username', name);

  // --- Theme Mode (Dark/Light) ---
  static bool? getBool(String key) => _prefs.getBool(key);
  static Future<void> setBool(String key, bool value) async => await _prefs.setBool(key, value);

  // --- Các tiện ích khác ---
  static Future<void> setString(String key, String value) async => await _prefs.setString(key, value);
  static String? getString(String key) => _prefs.getString(key);

  static Future<void> remove(String key) async => await _prefs.remove(key);
  static Future<void> clear() async => await _prefs.clear();
}
