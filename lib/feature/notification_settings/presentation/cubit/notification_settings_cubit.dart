import 'package:elbarara/core/models/azkar_reminder.dart';
import 'package:elbarara/core/services/adhan_scheduler_service.dart';
import 'package:elbarara/feature/notification_settings/presentation/cubit/notification_settings_states.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

// إعدادات الإشعارات: الأذان (وصوته) وتذكير الأذكار
class NotificationSettingsCubit extends Cubit<NotificationSettingsStates> {
  NotificationSettingsCubit({required this.scheduler})
    : super(NotificationSettingsInitialState());
  static NotificationSettingsCubit get(BuildContext context) =>
      BlocProvider.of(context);

  final AdhanSchedulerService scheduler;

  bool isAdhanSoundAvailable = false;

  // ---------------- Adhan ----------------
  bool get isAdhanEnabled => scheduler.isEnabled;
  Set<String> get adhanPrayers => scheduler.enabledPrayers;
  bool get isAdhanSoundEnabled => scheduler.isAdhanSoundEnabled;

  // ---------------- Azkar ----------------
  List<AzkarReminder> get dailyAzkar => [
    scheduler.morningAzkar,
    scheduler.eveningAzkar,
    scheduler.sleepAzkar,
  ];
  List<AzkarReminder> get customAzkar => scheduler.customAzkar;
  AfterPrayerAzkarSettings get afterPrayer => scheduler.afterPrayerAzkar;

  Future<void> init() async {
    isAdhanSoundAvailable = await scheduler.isAdhanSoundAvailable;
    emit(NotificationSettingsChangedState());
  }

  void _result(bool granted) {
    emit(
      granted
          ? NotificationSettingsChangedState()
          : NotificationSettingsPermissionDeniedState(),
    );
  }

  Future<void> toggleAdhan(bool enabled) async {
    _result(await scheduler.setEnabled(enabled));
  }

  Future<void> toggleAdhanPrayer(String prayerKey, bool enabled) async {
    await scheduler.setPrayerEnabled(prayerKey, enabled);
    emit(NotificationSettingsChangedState());
  }

  Future<void> toggleAdhanSound(bool enabled) async {
    await scheduler.setAdhanSoundEnabled(enabled);
    emit(NotificationSettingsChangedState());
  }

  Future<void> saveReminder(AzkarReminder reminder) async {
    _result(await scheduler.saveAzkarReminder(reminder));
  }

  Future<void> addCustomReminder({
    required String title,
    required TimeOfDay time,
  }) async {
    await saveReminder(
      AzkarReminder(
        id: "custom_${DateTime.now().millisecondsSinceEpoch}",
        title: title,
        enabled: true,
        hour: time.hour,
        minute: time.minute,
      ),
    );
  }

  Future<void> deleteCustomReminder(String id) async {
    await scheduler.deleteCustomAzkar(id);
    emit(NotificationSettingsChangedState());
  }

  Future<void> saveAfterPrayer(AfterPrayerAzkarSettings settings) async {
    _result(await scheduler.saveAfterPrayerAzkar(settings));
  }
}
