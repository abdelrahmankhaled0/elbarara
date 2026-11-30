class AppConstants {
  // الموقع الافتراضي لحد ما المستخدم يدّينا إذن الموقع
  static const String defaultCityName = "القاهرة، مصر";
  static const double defaultLatitude = 30.0444;
  static const double defaultLongitude = 31.2357;

  // طريقة الحساب الافتراضية
  static const String defaultPrayerMethod = "Egyptian";

  // العملة اللي بنحسب بيها الزكاة
  static const String currency = "EGP";
  static const String currencySymbol = "ج.م";

  // مفاتيح التخزين المحلي (SharedPreferences)
  static const String bookmarksKey = "bookmarked_ayahs";
  static const String latitudeKey = "user_latitude";
  static const String longitudeKey = "user_longitude";
  static const String cityNameKey = "user_city_name";
  static const String prayerMethodKey = "prayer_method";
  static const String reciterIdKey = "reciter_id";
  static const String lastReadKey = "last_read"; // "surah:ayah"
  static const String adhanEnabledKey = "adhan_notifications_enabled";
  static const String adhanPrayersKey = "adhan_notifications_prayers";
  static const String themeModeKey = "theme_mode";
  static const String onboardingSeenKey = "onboarding_seen";

  // القارئ الافتراضي (مشاري العفاسي)
  static const int defaultReciterId = 1;
}
