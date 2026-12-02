import 'dart:math' as math;

import 'package:elbarara/core/services/magnetic_declination.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/feature/qibla/data/models/qibla/response/qibla_response/qibla_data.dart';
import 'package:elbarara/feature/qibla/data/models/qibla/response/qibla_response/qibla_response.dart';

class QiblaRepo {
  final WebService webService;
  final UserSettingsService userSettingsService;

  QiblaRepo({required this.webService, required this.userSettingsService});

  // إحداثيات الكعبة المشرفة
  static const double _kaabaLat = 21.422487;
  static const double _kaabaLng = 39.826206;

  String get cityName => userSettingsService.location.cityName;

  // الفرق بين الشمال المغناطيسي (اللي البوصلة بتقيسه) والشمال الحقيقي
  // (اللي اتجاه القبلة محسوب منه) في مكان المستخدم
  Future<double> getMagneticDeclination() {
    final location = userSettingsService.location;
    return MagneticDeclination.get(
      latitude: location.latitude,
      longitude: location.longitude,
    );
  }

  Future<QiblaResponse> getQibla() async {
    final location = userSettingsService.location;
    try {
      final response = await webService.getQibla(
        lat: location.latitude,
        lng: location.longitude,
      );
      if (response.data?.qiblaDirection != null) return response;
    } on Exception catch (_) {
      // من غير نت: بنحسبها على الجهاز
    }
    return QiblaResponse(
      success: true,
      data: calculateQibla(location.latitude, location.longitude),
    );
  }

  // حساب اتجاه القبلة (great-circle bearing) والمسافة لمكة
  static QiblaData calculateQibla(double lat, double lng) {
    double rad(double degrees) => degrees * math.pi / 180;
    final phi1 = rad(lat);
    final phi2 = rad(_kaabaLat);
    final deltaLambda = rad(_kaabaLng - lng);

    final y = math.sin(deltaLambda);
    final x =
        math.cos(phi1) * math.tan(phi2) -
        math.sin(phi1) * math.cos(deltaLambda);
    final bearing = (math.atan2(y, x) * 180 / math.pi + 360) % 360;

    final deltaPhi = phi2 - phi1;
    final a =
        math.pow(math.sin(deltaPhi / 2), 2) +
        math.cos(phi1) *
            math.cos(phi2) *
            math.pow(math.sin(deltaLambda / 2), 2);
    final distance = 6371 * 2 * math.atan2(math.sqrt(a), math.sqrt(1 - a));

    const bearings = ["N", "NE", "E", "SE", "S", "SW", "W", "NW"];
    return QiblaData(
      qiblaDirection: bearing,
      compassBearing: bearings[((bearing + 22.5) % 360 ~/ 45)],
      distanceKm: distance,
    );
  }
}
