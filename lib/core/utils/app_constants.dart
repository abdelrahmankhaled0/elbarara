// قيم ثابتة مؤقتة لحد ما نضيف تحديد الموقع (GPS) في شاشة المواقيت
class AppConstants {
  static const String cityName = "القاهرة، مصر";
  static const double latitude = 30.0444;
  static const double longitude = 31.2357;
  static const String timezone = "Africa/Cairo";

  // طريقة الحساب اللي بتتبعت للـ API واسمها اللي بيظهر في الـ UI
  static const String prayerMethod = "Egyptian";
  static const String prayerMethodName = "الهيئة المصرية";

  // العملة اللي بنحسب بيها الزكاة
  static const String currency = "EGP";
  static const String currencySymbol = "ج.م";

  // مفاتيح التخزين المحلي (SharedPreferences)
  static const String bookmarksKey = "bookmarked_ayahs";
}
