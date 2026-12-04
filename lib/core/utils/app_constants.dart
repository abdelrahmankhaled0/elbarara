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
  // علامة "وقفت هنا" اللي المستخدم بيحطها بنفسه (مش بتتغير لوحدها)
  static const String readingMarkKey = "reading_mark"; // "surah:ayah"
  // آيات التدبر المعلّمة (JSON) والتاجز بتاعتها
  static const String ayahMarksKey = "ayah_marks";
  static const String tadabburTagsKey = "tadabbur_tags";
  static const String preferredTafsirKey = "preferred_tafsir";
  static const String adhanEnabledKey = "adhan_notifications_enabled";
  static const String adhanPrayersKey = "adhan_notifications_prayers";
  static const String adhanSoundKey = "adhan_sound_enabled";
  // تذكير الأذكار: كل تذكير محفوظ كـ JSON (enabled + الوقت)
  static const String morningAzkarKey = "azkar_reminder_morning";
  static const String eveningAzkarKey = "azkar_reminder_evening";
  static const String sleepAzkarKey = "azkar_reminder_sleep";
  static const String afterPrayerAzkarKey = "azkar_reminder_after_prayer";
  static const String customAzkarKey = "azkar_reminders_custom";
  static const String themeModeKey = "theme_mode";
  static const String onboardingSeenKey = "onboarding_seen";

  // القارئ الافتراضي (مشاري العفاسي)
  static const int defaultReciterId = 1;
}
