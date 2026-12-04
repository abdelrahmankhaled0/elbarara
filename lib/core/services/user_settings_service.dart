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

  // ---------------- Quran ----------------
  // دول مش بيبعتوا onChanged لأن مفيش شاشة محتاجة تعيد تحميل المواقيت عشانهم
  int get reciterId =>
      int.tryParse(
        localStorageService.getString(AppConstants.reciterIdKey) ?? "",
      ) ??
      AppConstants.defaultReciterId;

  Future<void> setReciterId(int id) async {
    await localStorageService.setString(
      AppConstants.reciterIdKey,
      id.toString(),
    );
  }

  // آخر آية المستخدم وقف عندها (surah, ayah)
  ({int surah, int ayah})? get lastRead =>
      _parseAyahKey(localStorageService.getString(AppConstants.lastReadKey));

  // علامة "وقفت هنا": بتتحط وتتشال بإيد المستخدم بس
  ({int surah, int ayah})? get readingMark =>
      _parseAyahKey(localStorageService.getString(AppConstants.readingMarkKey));

  Future<void> setReadingMark(int surah, int ayah) async {
    await localStorageService.setString(
      AppConstants.readingMarkKey,
      "$surah:$ayah",
    );
  }

  Future<void> clearReadingMark() async {
    await localStorageService.remove(AppConstants.readingMarkKey);
  }

  ({int surah, int ayah})? _parseAyahKey(String? value) {
    final parts = value?.split(":");
    if (parts == null || parts.length != 2) return null;
    final surah = int.tryParse(parts[0]);
    final ayah = int.tryParse(parts[1]);
    if (surah == null || ayah == null) return null;
    return (surah: surah, ayah: ayah);
  }

  Future<void> setLastRead(int surah, int ayah) async {
    await localStorageService.setString(
      AppConstants.lastReadKey,
      "$surah:$ayah",
    );
  }

  String? get preferredTafsir =>
      localStorageService.getString(AppConstants.preferredTafsirKey);

  Future<void> setPreferredTafsir(String key) async {
    await localStorageService.setString(AppConstants.preferredTafsirKey, key);
  }

  // ---------------- Onboarding ----------------
  // الـ onboarding بيظهر أول مرة بس
  bool get hasSeenOnboarding =>
      localStorageService.getBool(AppConstants.onboardingSeenKey) ?? false;

  Future<void> setOnboardingSeen() async {
    await localStorageService.setBool(AppConstants.onboardingSeenKey, true);
  }
}
