import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:timezone/data/latest_all.dart' as tz_data;
import 'package:timezone/timezone.dart' as tz;

// أنواع الإشعارات: كل نوع ليه قناة (channel) في Android بإعدادات صوت مختلفة
enum NotificationKind {
  // الأذان بصوت المؤذن (الملف android/app/src/main/res/raw/adhan.mp3)
  adhanWithSound,
  // الأذان بصوت الإشعار العادي
  adhan,
  // تذكير بالأذكار
  azkar,
}

// غلاف حوالين flutter_local_notifications: تهيئة + صلاحيات + جدولة
class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin =
      FlutterLocalNotificationsPlugin();

  static const MethodChannel _resourcesChannel = MethodChannel(
    'elbarara/compass',
  );
  static const String adhanSoundName = 'adhan';
  static const String azkarPayloadPrefix = 'azkar:';

  // المستخدم داس على إشعار أذكار: القيمة = قسم الأذكار (morning, evening, ...)
  // أو "" لكل الأذكار. شاشة الأذكار بتقراها وترجّعها null
  final ValueNotifier<String?> pendingAzkarCategory = ValueNotifier(null);

  // الإشعارات مش مدعومة في نسخة الويب بتاعتنا
  bool get isSupported => !kIsWeb;

  bool? _hasAdhanSound;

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
      onDidReceiveNotificationResponse: (response) =>
          _onTapped(response.payload),
    );
    // لو الأبلكيشن اتفتح من إشعار وهو مقفول خالص
    final launchDetails = await _plugin.getNotificationAppLaunchDetails();
    if (launchDetails?.didNotificationLaunchApp ?? false) {
      _onTapped(launchDetails?.notificationResponse?.payload);
    }
  }

  void _onTapped(String? payload) {
    if (payload == null || !payload.startsWith(azkarPayloadPrefix)) return;
    pendingAzkarCategory.value = payload.substring(azkarPayloadPrefix.length);
  }

  // هل ملف صوت الأذان موجود في الأبلكيشن؟ (لو مش موجود بنستخدم صوت الإشعار العادي)
  Future<bool> hasAdhanSound() async {
    if (_hasAdhanSound != null) return _hasAdhanSound!;
    if (kIsWeb || defaultTargetPlatform != TargetPlatform.android) {
      return _hasAdhanSound = false;
    }
    try {
      _hasAdhanSound =
          await _resourcesChannel.invokeMethod<bool>('hasRawResource', {
            'name': adhanSoundName,
          }) ??
          false;
    } on Exception catch (_) {
      _hasAdhanSound = false;
    }
    return _hasAdhanSound!;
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

  // بتلغي المجدول بس، مش الإشعار الظاهر دلوقتي
  // (عشان لو الأذان شغال والمستخدم فتح الأبلكيشن الصوت ميقفش)
  Future<void> cancelAllPending() async {
    if (!isSupported) return;
    await _plugin.cancelAllPendingNotifications();
  }

  NotificationDetails _details(NotificationKind kind, String body) {
    return switch (kind) {
      NotificationKind.adhanWithSound => const NotificationDetails(
        android: AndroidNotificationDetails(
          // القناة بتتعمل مرة واحدة بصوتها، فلو غيّرنا الصوت لازم id جديد
          'adhan_sound_channel_v1',
          'الأذان بصوت المؤذن',
          channelDescription: 'تشغيل الأذان كامل في موعد كل صلاة',
          importance: Importance.max,
          priority: Priority.high,
          icon: '@drawable/ic_notification',
          color: Color(0XFF0F5132),
          sound: RawResourceAndroidNotificationSound(adhanSoundName),
          playSound: true,
          category: AndroidNotificationCategory.alarm,
          // الضغط على الإشعار أو مسحه بيوقف صوت الأذان
          autoCancel: true,
        ),
        iOS: DarwinNotificationDetails(presentSound: true),
      ),
      NotificationKind.adhan => const NotificationDetails(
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
      NotificationKind.azkar => NotificationDetails(
        android: AndroidNotificationDetails(
          'azkar_channel',
          'تذكير الأذكار',
          channelDescription: 'تذكير بأذكار الصباح والمساء وبعد الصلاة',
          importance: Importance.high,
          priority: Priority.high,
          icon: '@drawable/ic_notification',
          color: Color(0XFF0F5132),
          // نص الذكر بيظهر كامل لما تفرد الإشعار
          styleInformation: BigTextStyleInformation(body),
        ),
        iOS: const DarwinNotificationDetails(presentSound: true),
      ),
    };
  }

  Future<void> schedule({
    required int id,
    required String title,
    required String body,
    required DateTime at,
    NotificationKind kind = NotificationKind.adhan,
    String? payload,
  }) async {
    if (!isSupported) return;
    // بنحوّل الوقت لـ UTC وده بيحدد اللحظة بالظبط (والموبايل بيظبط التوقيت الصيفي)
    final scheduledDate = tz.TZDateTime.from(at.toUtc(), tz.UTC);
    await _plugin.zonedSchedule(
      id: id,
      title: title,
      body: body,
      payload: payload,
      scheduledDate: scheduledDate,
      notificationDetails: _details(kind, body),
      // لو مفيش إذن المنبهات الدقيقة بنجدول بشكل تقريبي بدل ما الإشعار يضيع
      androidScheduleMode: await _canScheduleExact()
          ? AndroidScheduleMode.exactAllowWhileIdle
          : AndroidScheduleMode.inexactAllowWhileIdle,
    );
  }
}
