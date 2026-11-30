import 'package:flutter/foundation.dart';
import 'package:flutter/painting.dart' show Color;
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

// غلاف حوالين flutter_local_notifications: تهيئة + صلاحيات + جدولة
class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  // الإشعارات مش مدعومة في نسخة الويب بتاعتنا
  bool get isSupported => !kIsWeb;

  Future<void> init() async {
    if (!isSupported) return;
    tz_data.initializeTimeZones();
    await _plugin.initialize(
      settings: const InitializationSettings(
        android: AndroidInitializationSettings('@drawable/ic_notification'),
        // الصلاحيات بنطلبها بنفسنا لما المستخدم يفعّل الإشعارات
        iOS: DarwinInitializationSettings(
          requestAlertPermission: false,
          requestBadgePermission: false,
          requestSoundPermission: false,
        ),
      ),
    );
  }

  // بترجع true لو المستخدم وافق
  // requestExactAlarms: على Android 14+ بيفتح صفحة إعدادات، فبنطلبه بس لما
  // المستخدم بنفسه يفعّل الإشعارات (مش أول ما الأبلكيشن يفتح)
  Future<bool> requestPermissions({bool requestExactAlarms = false}) async {
    if (!isSupported) return false;
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    if (android != null) {
      final granted = await android.requestNotificationsPermission() ?? false;
      // من Android 14 لازم إذن منفصل للمنبهات الدقيقة (عشان الأذان ميتأخرش)
      if (granted &&
          requestExactAlarms &&
          !(await android.canScheduleExactNotifications() ?? true)) {
        await android.requestExactAlarmsPermission();
      }
      return granted;
    }
    final ios = _plugin
        .resolvePlatformSpecificImplementation<
          IOSFlutterLocalNotificationsPlugin
        >();
    return await ios?.requestPermissions(alert: true, sound: true) ?? false;
  }

  Future<bool> _canScheduleExact() async {
    final android = _plugin
        .resolvePlatformSpecificImplementation<
          AndroidFlutterLocalNotificationsPlugin
        >();
    return await android?.canScheduleExactNotifications() ?? true;
  }

  Future<void> cancelAll() async {
    if (!isSupported) return;
    await _plugin.cancelAll();
  }

  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime at,
  }) async {
    if (!isSupported) return;
    // الوقت بييجي من الـ API بالـ offset بتاعه، فبنحوّله لـ UTC وده بيحدد اللحظة بالظبط
    final scheduledDate = tz.TZDateTime.from(at.toUtc(), tz.UTC);
    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      scheduledDate: scheduledDate,
      notificationDetails: const NotificationDetails(
        android: AndroidNotificationDetails(
          'adhan_channel',
          'الأذان',
          channelDescription: 'إشعار بموعد أذان كل صلاة',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@drawable/ic_notification',
          color: Color(0XFF0F5132),
        ),
        iOS: DarwinNotificationDetails(presentSound: true),
      ),
      // لو مفيش إذن المنبهات الدقيقة بنجدول بشكل تقريبي بدل ما الإشعار يضيع
      androidScheduleMode: await _canScheduleExact()
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }
}
