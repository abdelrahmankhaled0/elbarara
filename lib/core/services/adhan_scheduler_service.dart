import 'dart:async';

import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/services/notification_service.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/core/utils/next_prayer.dart';
import 'package:elbarara/feature/prayer_times/data/models/monthly_prayer_times/response/monthly_prayer_times_response/prayer_day.dart';

// مسؤول عن جدولة إشعار لكل أذان في الأيام الجاية
// بيعيد الجدولة لوحده لما الموقع أو طريقة الحساب يتغيروا
class AdhanSchedulerService {
  final WebService webService;
  final UserSettingsService userSettingsService;
  final NotificationService notificationService;
  final LocalStorageService localStorageService;

  AdhanSchedulerService({
    required this.webService,
    required this.userSettingsService,
    required this.notificationService,
    required this.localStorageService,
  });

  // iOS بيسمح بـ ٦٤ إشعار مجدول بس، فـ ٧ أيام × ٥ صلوات = ٣٥ كفاية وآمن
  static const int daysToSchedule = 7;

  StreamSubscription<void>? _settingsSubscription;

  // ---------------- Settings ----------------
  // null = المستخدم لسه مختارش (أول مرة)
  bool? get _savedEnabled {
    final value = localStorageService.getString(AppConstants.adhanEnabledKey);
    return value == null ? null : value == "true";
  }

  bool get isEnabled => _savedEnabled ?? false;

  Set<String> get enabledPrayers {
    final saved = localStorageService.getStringList(
      AppConstants.adhanPrayersKey,
    );
    // افتراضيًا الخمس صلوات مفعّلين
    return saved.isEmpty
        ? fivePrayers.map((prayer) => prayer.key).toSet()
        : saved.toSet();
  }

  // ---------------- Lifecycle ----------------
  // بتتنده مرة واحدة من main
  Future<void> start() async {
    await notificationService.init();
    _settingsSubscription = userSettingsService.onChanged.listen(
      (_) => reschedule(),
    );
    await reschedule();
  }

  // أول مرة: نطلب الإذن، ولو وافق نفعّل الإشعارات
  Future<void> setupIfFirstTime() async {
    if (_savedEnabled != null || !notificationService.isSupported) return;
    final granted = await notificationService.requestPermissions();
    await localStorageService.setString(
      AppConstants.adhanEnabledKey,
      granted.toString(),
    );
    await reschedule();
  }

  // بترجع false لو المستخدم رفض الإذن
  Future<bool> setEnabled(bool enabled) async {
    if (enabled &&
        !await notificationService.requestPermissions(
          requestExactAlarms: true,
        )) {
      return false;
    }
    await localStorageService.setString(
      AppConstants.adhanEnabledKey,
      enabled.toString(),
    );
    await reschedule();
    return true;
  }

  Future<void> setPrayerEnabled(String prayerKey, bool enabled) async {
    final prayers = enabledPrayers;
    enabled ? prayers.add(prayerKey) : prayers.remove(prayerKey);
    await localStorageService.setStringList(
      AppConstants.adhanPrayersKey,
      prayers.toList(),
    );
    await reschedule();
  }

  // ---------------- Scheduling ----------------
  Future<void> reschedule() async {
    if (!notificationService.isSupported) return;
    try {
      await notificationService.cancelAll();
      if (!isEnabled || enabledPrayers.isEmpty) return;

      final days = await _getNextDays();
      final location = userSettingsService.location;
      final prayers = enabledPrayers;
      final now = DateTime.now();

      for (var dayIndex = 0; dayIndex < days.length; dayIndex++) {
        final datetimes = days[dayIndex].prayerDatetimes;
        for (var i = 0; i < fivePrayers.length; i++) {
          final prayer = fivePrayers[i];
          if (!prayers.contains(prayer.key)) continue;
          final at = switch (prayer.key) {
            "fajr" => datetimes?.fajr,
            "dhuhr" => datetimes?.dhuhr,
            "asr" => datetimes?.asr,
            "maghrib" => datetimes?.maghrib,
            _ => datetimes?.isha,
          };
          if (at == null || at.isBefore(now)) continue;
          await notificationService.schedule(
            // id ثابت لكل (يوم، صلاة) عشان ميحصلش تكرار
            id: dayIndex * 10 + i,
            title: "حان الآن موعد أذان ${prayer.name}",
            body: "حيّ على الصلاة · ${location.cityName}",
            at: at,
          );
        }
      }
    } catch (_) {
      // لو مفيش نت دلوقتي، هنحاول تاني المرة الجاية اللي الأبلكيشن يتفتح فيها
    }
  }

  // مواقيت النهارده و٦ أيام بعده (ممكن يحتاجوا شهرين لو قربنا من آخر الشهر)
  Future<List<PrayerDay>> _getNextDays() async {
    final location = userSettingsService.location;
    final today = DateTime.now();
    final days = <PrayerDay>[];
    var month = DateTime(today.year, today.month);
    while (days.length < daysToSchedule) {
      final response = await webService.getMonthlyPrayerTimes(
        lat: location.latitude,
        lng: location.longitude,
        method: userSettingsService.prayerMethod,
        month: month.month,
        year: month.year,
      );
      for (final day in response.data?.days ?? <PrayerDay>[]) {
        final date = DateTime.tryParse(day.date ?? "");
        if (date == null) continue;
        if (!date.isBefore(DateTime(today.year, today.month, today.day))) {
          days.add(day);
        }
      }
      month = DateTime(month.year, month.month + 1);
    }
    return days.take(daysToSchedule).toList();
  }

  void dispose() {
    _settingsSubscription?.cancel();
  }
}
