import 'package:shared_preferences/shared_preferences.dart';

class PreferenceManager {
  PreferenceManager._internal();

  static final PreferenceManager _instance = PreferenceManager._internal();

  factory PreferenceManager() => _instance;

  static late SharedPreferences _prefs;

  static Future<void> initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }

  static Future<void> setData<T>({required String key, required T value}) async {
    if (value is int) {
      await _prefs.setInt(key, value);
    } else if (value is String) {
      await _prefs.setString(key, value);
    } else if (value is bool) {
      await _prefs.setBool(key, value);
    } else if (value is double) {
      await _prefs.setDouble(key, value);
    } else if (value is List<String>) {
      await _prefs.setStringList(key, value);
    } else {
      throw Exception("Type ${T.toString()} is not supported by PreferenceManager");
    }
  }

  static T? getData<T>({required String key}) {
    if (!_prefs.containsKey(key)) return null;

    final value = _prefs.get(key);

    if (value is T) return value;

    return null;
  }

  static Future<void> clearPrefs() async => await _prefs.clear();

  static bool isKeyExists(String key) => _prefs.containsKey(key);

  static Future<bool> removeKey(String key) async => await _prefs.remove(key);
}
