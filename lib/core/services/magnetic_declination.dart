import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

// حساس البوصلة في Android بيقيس الاتجاه من الشمال المغناطيسي، واتجاه القبلة
// محسوب من الشمال الحقيقي. الفرق بينهم (الانحراف المغناطيسي) بيختلف حسب
// المكان (في مصر حوالي ٥ درجات)، فبنجيبه من Android (GeomagneticField)
// من خلال MainActivity.kt
class MagneticDeclination {
  static const MethodChannel _channel = MethodChannel('elbarara/compass');

  static Future<double> get({
    required double latitude,
    required double longitude,
  }) async {
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) return 0;
    try {
      final value = await _channel.invokeMethod<double>('getDeclination', {
        'latitude': latitude,
        'longitude': longitude,
      });
      return value ?? 0;
    } on Exception catch (_) {
      return 0;
    }
  }
}
