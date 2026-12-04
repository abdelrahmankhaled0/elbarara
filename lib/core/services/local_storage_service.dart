import 'package:shared_preferences/shared_preferences.dart';

// غلاف بسيط حوالين SharedPreferences عشان نحفظ داتا صغيرة على الجهاز
class LocalStorageService {
  final SharedPreferences sharedPreferences;

  LocalStorageService({required this.sharedPreferences});

  List<String> getStringList(String key) {
    return sharedPreferences.getStringList(key) ?? [];
  }

  Future<void> setStringList(String key, List<String> value) async {
    await sharedPreferences.setStringList(key, value);
  }

  String? getString(String key) => sharedPreferences.getString(key);

  Future<void> setString(String key, String value) async {
    await sharedPreferences.setString(key, value);
  }

  bool? getBool(String key) => sharedPreferences.getBool(key);

  Future<void> setBool(String key, bool value) async {
    await sharedPreferences.setBool(key, value);
  }

  double? getDouble(String key) => sharedPreferences.getDouble(key);

  Future<void> setDouble(String key, double value) async {
    await sharedPreferences.setDouble(key, value);
  }

  Future<void> remove(String key) async {
    await sharedPreferences.remove(key);
  }
}
