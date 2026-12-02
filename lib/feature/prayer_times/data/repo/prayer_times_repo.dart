import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/today_prayer_times.dart';
import 'package:elbarara/core/utils/prayer_methods.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_response.dart';
import 'package:elbarara/feature/prayer_times/data/models/monthly_prayer_times/response/monthly_prayer_times_response/monthly_prayer_times_response.dart';
import 'package:elbarara/feature/prayer_times/data/models/prayer_methods/response/prayer_methods_response/prayer_methods_response.dart';
import 'package:elbarara/feature/prayer_times/data/models/ramadan/response/ramadan_response/ramadan_response.dart';

class PrayerTimesRepo {
  final WebService webService;
  final UserSettingsService userSettingsService;

  PrayerTimesRepo({
    required this.webService,
    required this.userSettingsService,
  });

  String get cityName => userSettingsService.location.cityName;
  String get prayerMethod => userSettingsService.prayerMethod;
  String get prayerMethodName => PrayerMethods.nameOf(prayerMethod);
  Stream<void> get onSettingsChanged => userSettingsService.onChanged;

  Future<void> updateLocation() async {
    await userSettingsService.updateLocation();
  }

  Future<void> setPrayerMethod(String method) async {
    await userSettingsService.setPrayerMethod(method);
  }

  Future<PrayerTimesResponse> getTodayPrayerTimes() async {
    final location = userSettingsService.location;
    return fetchTodayPrayerTimes(
      webService,
      lat: location.latitude,
      lng: location.longitude,
      method: prayerMethod,
    );
  }

  Future<MonthlyPrayerTimesResponse> getMonthlyPrayerTimes({
    required int month,
    required int year,
  }) async {
    final location = userSettingsService.location;
    final response = await webService.getMonthlyPrayerTimes(
      lat: location.latitude,
      lng: location.longitude,
      method: prayerMethod,
      month: month,
      year: year,
    );
    return response;
  }

  Future<RamadanResponse> getRamadan({required int year}) async {
    final location = userSettingsService.location;
    final response = await webService.getRamadan(
      year: year,
      lat: location.latitude,
      lng: location.longitude,
      method: prayerMethod,
    );
    return response;
  }

  Future<PrayerMethodsResponse> getPrayerMethods() async {
    final response = await webService.getPrayerMethods();
    return response;
  }
}
