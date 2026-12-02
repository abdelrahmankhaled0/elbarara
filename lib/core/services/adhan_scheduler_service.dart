import 'dart:async';

import 'package:elbarara/core/models/azkar_reminder.dart';
import 'package:elbarara/core/services/local_storage_service.dart';
import 'package:elbarara/core/services/notification_service.dart';
import 'package:elbarara/core/services/user_settings_service.dart';
import 'package:elbarara/core/services/web_service.dart';
import 'package:elbarara/core/utils/app_constants.dart';
import 'package:elbarara/core/utils/next_prayer.dart';
import 'package:elbarara/feature/prayer_times/data/models/monthly_prayer_times/response/monthly_prayer_times_response/prayer_day.dart';
import 'package:flutter/foundation.dart';

// مسؤول عن جدولة كل الإشعارات: الأذان + تذكير الأذكار
// بيعيد الجدولة لوحده لما الموقع أو طريقة الحساب أو الإعدادات يتغيروا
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

  static const int daysToSchedule = 7;
  // iOS بيسمح بـ ٦٤ إشعار مجدول بس، فبنجدول الأقرب الأول ونسيب هامش
  static const int _iosMaxPending = 60;
  // Android حده حوالي ٥٠٠ منبه للأبلكيشن
  static const int _androidMaxPending = 250;

  StreamSubscription<void>? _settingsSubscription;
  // عشان لو اتنده reschedule كذا مرة ورا بعض ميتداخلوش
  Future<void> _scheduling = Future.value();

  // ================= Adhan settings =================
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

  // تشغيل صوت الأذان كامل مع الإشعار (افتراضيًا شغال)
  bool get isAdhanSoundEnabled =>
      localStorageService.getBool(AppConstants.adhanSoundKey) ?? true;

  // ملف الأذان موجود في الأبلكيشن؟ (Android بس)
  Future<bool> get isAdhanSoundAvailable => notificationService.hasAdhanSound();

  // ================= Azkar settings =================
  static const _morningDefault = AzkarReminder(
    id: "morning",
    title: "أذكار الصباح",
    enabled: false,
    hour: 7,
    minute: 0,
    category: "morning",
  );
  static const _eveningDefault = AzkarReminder(
    id: "evening",
    title: "أذكار المساء",
    enabled: false,
    hour: 17,
    minute: 0,
    category: "evening",
  );
  static const _sleepDefault = AzkarReminder(
    id: "sleep",
    title: "أذكار النوم",
    enabled: false,
    hour: 22,
    minute: 30,
    category: "sleep",
  );

  AzkarReminder get morningAzkar =>
      AzkarReminder.decode(
        localStorageService.getString(AppConstants.morningAzkarKey),
      ) ??
      _morningDefault;

  AzkarReminder get eveningAzkar =>
      AzkarReminder.decode(
        localStorageService.getString(AppConstants.eveningAzkarKey),
      ) ??
      _eveningDefault;

  AzkarReminder get sleepAzkar =>
      AzkarReminder.decode(
        localStorageService.getString(AppConstants.sleepAzkarKey),
      ) ??
      _sleepDefault;

  AfterPrayerAzkarSettings get afterPrayerAzkar =>
      AfterPrayerAzkarSettings.decode(
        localStorageService.getString(AppConstants.afterPrayerAzkarKey),
      ) ??
      AfterPrayerAzkarSettings(
        enabled: false,
        delayMinutes: 20,
        prayers: fivePrayers.map((prayer) => prayer.key).toSet(),
      );

  // تذكيرات المستخدم في أي وقت خلال اليوم
  List<AzkarReminder> get customAzkar => localStorageService
      .getStringList(AppConstants.customAzkarKey)
      .map(AzkarReminder.decode)
      .whereType<AzkarReminder>()
      .toList();

  // ================= Lifecycle =================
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
  Future<bool> _ensurePermission() =>
      notificationService.requestPermissions(requestExactAlarms: true);

  // بترجع false لو المستخدم رفض الإذن
  Future<bool> setEnabled(bool enabled) async {
    if (enabled && !await _ensurePermission()) return false;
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

  Future<void> setAdhanSoundEnabled(bool enabled) async {
    await localStorageService.setBool(AppConstants.adhanSoundKey, enabled);
    await reschedule();
  }

  // بترجع false لو المستخدم رفض الإذن
  Future<bool> saveAzkarReminder(AzkarReminder reminder) async {
    if (reminder.enabled && !await _ensurePermission()) return false;
    final key = switch (reminder.id) {
      "morning" => AppConstants.morningAzkarKey,
      "evening" => AppConstants.eveningAzkarKey,
      "sleep" => AppConstants.sleepAzkarKey,
      _ => null,
    };
    if (key != null) {
      await localStorageService.setString(key, reminder.encode());
    } else {
      final list = customAzkar;
      final index = list.indexWhere((item) => item.id == reminder.id);
      index == -1 ? list.add(reminder) : list[index] = reminder;
      await _saveCustom(list);
    }
    await reschedule();
    return true;
  }

  Future<void> deleteCustomAzkar(String id) async {
    await _saveCustom(customAzkar..removeWhere((item) => item.id == id));
    await reschedule();
  }

  Future<void> _saveCustom(List<AzkarReminder> list) async {
    await localStorageService.setStringList(
      AppConstants.customAzkarKey,
      list.map((item) => item.encode()).toList(),
    );
  }

  // بترجع false لو المستخدم رفض الإذن
  Future<bool> saveAfterPrayerAzkar(AfterPrayerAzkarSettings settings) async {
    if (settings.enabled && !await _ensurePermission()) return false;
    await localStorageService.setString(
      AppConstants.afterPrayerAzkarKey,
      settings.encode(),
    );
    await reschedule();
    return true;
  }

  // ================= Scheduling =================
  Future<void> reschedule() {
    _scheduling = _scheduling.then((_) => _reschedule()).catchError((_) {});
    return _scheduling;
  }

  Future<void> _reschedule() async {
    if (!notificationService.isSupported) return;
    await notificationService.cancelAllPending();

    final now = DateTime.now();
    final items = <_ScheduledItem>[];

    // ---- الأذان وأذكار بعد الصلاة (محتاجين مواقيت الصلاة من الـ API) ----
    final afterPrayer = afterPrayerAzkar;
    final needsPrayerTimes =
        (isEnabled && enabledPrayers.isNotEmpty) ||
        (afterPrayer.enabled && afterPrayer.prayers.isNotEmpty);
    if (needsPrayerTimes) {
      try {
        items.addAll(await _prayerItems(now, afterPrayer));
      } catch (_) {
        // لو مفيش نت دلوقتي، هنحاول تاني المرة الجاية اللي الأبلكيشن يتفتح فيها
        // (وتذكيرات الأذكار اللي بوقت ثابت بتتجدول عادي تحت)
      }
    }

    // ---- الأذكار بوقت ثابت كل يوم ----
    final reminders = [
      morningAzkar,
      eveningAzkar,
      sleepAzkar,
      ...customAzkar,
    ].where((reminder) => reminder.enabled);
    for (var day = 0; day < daysToSchedule; day++) {
      for (final reminder in reminders) {
        final at = DateTime(
          now.year,
          now.month,
          now.day + day,
          reminder.hour,
          reminder.minute,
        );
        if (!at.isAfter(now)) continue;
        items.add(
          _ScheduledItem(
            at: at,
            title: reminder.title,
            body: _azkarBody(reminder.category),
            kind: NotificationKind.azkar,
            payload:
                "${NotificationService.azkarPayloadPrefix}${reminder.category ?? ""}",
          ),
        );
      }
    }

    // الأقرب الأول، ونلتزم بحد النظام
    items.sort((a, b) => a.at.compareTo(b.at));
    final max = defaultTargetPlatform == TargetPlatform.iOS
        ? _iosMaxPending
        : _androidMaxPending;
    final toSchedule = items.take(max).toList();
    for (var i = 0; i < toSchedule.length; i++) {
      final item = toSchedule[i];
      await notificationService.schedule(
        id: i,
        title: item.title,
        body: item.body,
        at: item.at,
        kind: item.kind,
        payload: item.payload,
      );
    }
  }

  Future<List<_ScheduledItem>> _prayerItems(
    DateTime now,
    AfterPrayerAzkarSettings afterPrayer,
  ) async {
    final days = await _getNextDays();
    final location = userSettingsService.location;
    final adhanPrayers = isEnabled ? enabledPrayers : <String>{};
    final azkarPrayers = afterPrayer.enabled ? afterPrayer.prayers : <String>{};
    final adhanKind = isAdhanSoundEnabled && await isAdhanSoundAvailable
        ? NotificationKind.adhanWithSound
        : NotificationKind.adhan;
    final items = <_ScheduledItem>[];

    for (final day in days) {
      final datetimes = day.prayerDatetimes;
      for (final prayer in fivePrayers) {
        final at = switch (prayer.key) {
          "fajr" => datetimes?.fajr,
          "dhuhr" => datetimes?.dhuhr,
          "asr" => datetimes?.asr,
          "maghrib" => datetimes?.maghrib,
          _ => datetimes?.isha,
        };
        if (at == null) continue;
        if (adhanPrayers.contains(prayer.key) && at.isAfter(now)) {
          items.add(
            _ScheduledItem(
              at: at,
              title: "حان الآن موعد أذان ${prayer.name}",
              body: "حيّ على الصلاة · ${location.cityName}",
              kind: adhanKind,
            ),
          );
        }
        final azkarAt = at.add(Duration(minutes: afterPrayer.delayMinutes));
        if (azkarPrayers.contains(prayer.key) && azkarAt.isAfter(now)) {
          items.add(
            _ScheduledItem(
              at: azkarAt,
              title: "أذكار بعد صلاة ${prayer.name}",
              body: _azkarBody("after_prayer"),
              kind: NotificationKind.azkar,
              payload: "${NotificationService.azkarPayloadPrefix}after_prayer",
            ),
          );
        }
      }
    }
    return items;
  }

  // ذكر قصير بيظهر في الإشعار نفسه
  String _azkarBody(String? category) => switch (category) {
    "morning" =>
      "أصبحنا وأصبح الملك لله، والحمد لله، لا إله إلا الله وحده لا شريك له",
    "evening" =>
      "أمسينا وأمسى الملك لله، والحمد لله، لا إله إلا الله وحده لا شريك له",
    "sleep" => "باسمك اللهم أموت وأحيا",
    "after_prayer" => "أستغفر الله (٣) · اللهم أنت السلام ومنك السلام، تباركت يا ذا الجلال والإكرام",
    _ => "سبحان الله وبحمده، سبحان الله العظيم",
  };

  // مواقيت النهارده و٦ أيام بعده (ممكن يحتاجوا شهرين لو قربنا من آخر الشهر)
  Future<List<PrayerDay>> _getNextDays() async {
    final location = userSettingsService.location;
    final today = DateTime.now();
    final days = <PrayerDay>[];
    var month = DateTime(today.year, today.month);
    // بحد أقصى ٣ شهور عشان لو الـ API رجّعت شهر فاضي منلفّش للأبد
    var attempts = 0;
    while (days.length < daysToSchedule && attempts++ < 3) {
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

class _ScheduledItem {
  final DateTime at;
  final String title;
  final String body;
  final NotificationKind kind;
  final String? payload;

  _ScheduledItem({
    required this.at,
    required this.title,
    required this.body,
    required this.kind,
    this.payload,
  });
}
