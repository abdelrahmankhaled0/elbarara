import 'dart:async';

import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/services/location_service.dart';
import 'package:elbarara/core/services/user_location.dart';
import 'package:elbarara/core/utils/app_constants.dart';

// إعدادات المستخدم المشتركة بين الشاشات (الموقع وطريقة حساب المواقيت)
// أي شاشة تغيّرها، الشاشات التانية بتعرف من خلال onChanged
class UserSettingsService {
  final LocalStorageService localStorageService;
  final LocationService locationService;

  UserSettingsService({
    required this.localStorageService,
    required this.locationService,
  });

  final _changesController = StreamController<void>.broadcast();
  Stream<void> get onChanged => _changesController.stream;

  // ---------------- Location ----------------
  bool get hasSavedLocation =>
      localStorageService.getDouble(AppConstants.latitudeKey) != null;

  // لو مفيش موقع محفوظ بنرجّع القاهرة كقيمة افتراضية
  UserLocation get location {
    return UserLocation(
      latitude:
          localStorageService.getDouble(AppConstants.latitudeKey) ??
          AppConstants.defaultLatitude,
      longitude:
          localStorageService.getDouble(AppConstants.longitudeKey) ??
          AppConstants.defaultLongitude,
      cityName:
          localStorageService.getString(AppConstants.cityNameKey) ??
          AppConstants.defaultCityName,
    );
  }

  // بيجيب الموقع من الـ GPS ويحفظه (بيرمي LocationException لو فشل)
  Future<UserLocation> updateLocation() async {
    final newLocation = await locationService.getCurrentLocation();
    await localStorageService.setDouble(
      AppConstants.latitudeKey,
      newLocation.latitude,
    );
    await localStorageService.setDouble(
      AppConstants.longitudeKey,
      newLocation.longitude,
    );
    await localStorageService.setString(
      AppConstants.cityNameKey,
      newLocation.cityName,
    );
    _changesController.add(null);
    return newLocation;
  }

  // ---------------- Prayer method ----------------
  String get prayerMethod =>
      localStorageService.getString(AppConstants.prayerMethodKey) ??
      AppConstants.defaultPrayerMethod;

  Future<void> setPrayerMethod(String method) async {
    await localStorageService.setString(AppConstants.prayerMethodKey, method);
    _changesController.add(null);
  }
}
