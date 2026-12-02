import 'package:elbarara/core/services/adhan_scheduler_service.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/today_prayer_times.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/core/utils/prayer_methods.dart';
import 'package:elbarara/feature/home/data/models/hijri_date/response/hijri_date_response/hijri_date_response.dart';
import 'package:elbarara/feature/home/data/models/prayer_times/response/prayer_times_response/prayer_times_response.dart';
import 'package:elbarara/feature/home/data/models/random_allah_name/response/random_allah_name_response/random_allah_name_response.dart';
import 'package:elbarara/feature/home/data/models/random_ayah/response/random_ayah_response/random_ayah_response.dart';
import 'package:elbarara/feature/home/data/models/random_dua/response/random_dua_response/random_dua_response.dart';
import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/random_hadith_response.dart';

class HomeRepo {
  final WebService webService;
  final LocalStorageService localStorageService;
  final UserSettingsService userSettingsService;
  final AdhanSchedulerService adhanSchedulerService;

  HomeRepo({
    required this.webService,
    required this.localStorageService,
    required this.userSettingsService,
    required this.adhanSchedulerService,
  });

  String get cityName => userSettingsService.location.cityName;
  String get prayerMethodName =>
      PrayerMethods.nameOf(userSettingsService.prayerMethod);
  Stream<void> get onSettingsChanged => userSettingsService.onChanged;

  // أول مرة بس: بنطلب إذن الموقع، ولو اترفض بنكمل على الموقع الافتراضي
  // وبعده إذن الإشعارات عشان إشعارات الأذان
  Future<void> detectLocationIfNeeded() async {
    if (!userSettingsService.hasSavedLocation) {
      try {
        await userSettingsService.updateLocation();
      } catch (_) {}
    }
    await adhanSchedulerService.setupIfFirstTime();
  }

  Future<HijriDateResponse> getHijriDate() async {
    final response = await webService.getHijriDate();
    return response;
  }

  Future<PrayerTimesResponse> getPrayerTimes() async {
    final location = userSettingsService.location;
    return fetchTodayPrayerTimes(
      webService,
      lat: location.latitude,
      lng: location.longitude,
      method: userSettingsService.prayerMethod,
    );
  }

  Future<RandomAyahResponse> getRandomAyah() async {
    final response = await webService.getRandomAyah();
    return response;
  }

  Future<RandomHadithResponse> getRandomHadith() async {
    final response = await webService.getRandomHadith();
    return response;
  }

  Future<RandomDuaResponse> getRandomDua() async {
    final response = await webService.getRandomDua();
    return response;
  }

  Future<RandomAllahNameResponse> getRandomAllahName() async {
    final response = await webService.getRandomAllahName();
    return response;
  }

  // ---------------- Bookmarks (محفوظة على الجهاز) ----------------
  bool isAyahBookmarked(String verseKey) {
    return localStorageService
        .getStringList(AppConstants.bookmarksKey)
        .contains(verseKey);
  }

  // بترجع true لو الآية اتحفظت و false لو اتشالت
  Future<bool> toggleAyahBookmark(String verseKey) async {
    final bookmarks = localStorageService.getStringList(
      AppConstants.bookmarksKey,
    );
    final isBookmarked = bookmarks.contains(verseKey);
    if (isBookmarked) {
      bookmarks.remove(verseKey);
    } else {
      bookmarks.add(verseKey);
    }
    await localStorageService.setStringList(
      AppConstants.bookmarksKey,
      bookmarks,
    );
    return !isBookmarked;
  }
}
