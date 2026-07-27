
import 'package:shared_preferences/shared_preferences.dart';

class AppPreferences {
  static SharedPreferences? _pref;
  static const userID = 'userId';
  static const pass = 'password';
  static const deviceId = 'deviceId';
  static const fetchCount = 'fetch-count';
  static const latlngs = 'latlngs';
  static const fromdate = 'fromdate';
  static const todate = 'todate';
  static Future initializeSharedPrefs() async {
    _pref = await SharedPreferences.getInstance();
  }
  static Future setString(String key, String value) async {
    await _pref?.setString(key, value);
  }

  static Future setInt(String key, int value) async {
    await _pref?.setInt(key, value);
  }

  static String ? getString(String key) {
    String? value = _pref?.getString(key);
    return value ?? null;
  }

  static int? getInt(String key) {
    int? value = _pref?.getInt(key);
    return value ?? null;
  }

  static Future setStringList(String key, List<String> value) async {
    await _pref?.setStringList(key, value);
  }

  static List<String> getStringList(String key) {
    List<String>? entries = _pref?.getStringList(key);
    return entries ?? [];
  }

  static Future<bool> clearPreferences() async {
    final cleared = await _pref!.clear();
    return cleared;
  }

  static Future<bool> removeKey(String key) async {
    final remove = await _pref!.remove(key);
    return remove;
  }
}