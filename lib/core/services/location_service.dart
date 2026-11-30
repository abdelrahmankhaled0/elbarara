import 'package:elbarara/core/services/user_location.dart';
import 'package:geocoding/geocoding.dart';
import 'package:geolocator/geolocator.dart';
import 'package:material_ui/material_ui.dart' show Locale;

// بيجيب موقع المستخدم من الـ GPS واسم المدينة بالعربي
class LocationService {
  Future<UserLocation> getCurrentLocation() async {
    final serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw LocationException("خدمة الموقع مقفولة، شغّلها من الإعدادات");
    }

    var permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
    }
    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      throw LocationException("محتاجين إذن الموقع عشان نحسب المواقيت لمدينتك");
    }

    // دقة متوسطة كفاية للمواقيت والقبلة وأسرع وأوفر في البطارية
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.medium,
        timeLimit: Duration(seconds: 20),
      ),
    );

    return UserLocation(
      latitude: position.latitude,
      longitude: position.longitude,
      cityName: await _getCityName(position.latitude, position.longitude),
    );
  }

  Future<String> _getCityName(double latitude, double longitude) async {
    try {
      // بنطلب الاسم بالعربي
      final geocoding = Geocoding(locale: const Locale("ar"));
      final places = await geocoding.placemarkFromCoordinates(
        latitude,
        longitude,
      );
      if (places.isEmpty) return "موقعك الحالي";
      final place = places.first;
      final city =
          [
            place.locality,
            place.subAdministrativeArea,
            place.administrativeArea,
          ].whereType<String>().firstWhere(
            (name) => name.isNotEmpty,
            orElse: () => "",
          );
      final country = place.country ?? "";
      if (city.isEmpty) return country.isEmpty ? "موقعك الحالي" : country;
      return country.isEmpty ? city : "$city، $country";
    } catch (_) {
      // لو تحويل الإحداثيات لاسم فشل (مثلاً مفيش نت) مش هنوقف المواقيت عشانه
      return "موقعك الحالي";
    }
  }
}

class LocationException implements Exception {
  final String message;
  LocationException(this.message);

  @override
  String toString() => message;
}
