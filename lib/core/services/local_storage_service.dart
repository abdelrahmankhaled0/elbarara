import 'package:shared_preferences/shared_preferences.dart';

// غلاف بسيط حوالين SharedPreferences عشان نحفظ داتا صغيرة على الجهاز (زي العلامات المرجعية)
class LocalStorageService {
  final SharedPreferences sharedPreferences;

  LocalStorageService({required this.sharedPreferences});

  List<String> getStringList(String key) {
    return sharedPreferences.getStringList(key) ?? [];
  }

  Future<void> setStringList(String key, List<String> value) async {
    await sharedPreferences.setStringList(key, value);
  }
}
