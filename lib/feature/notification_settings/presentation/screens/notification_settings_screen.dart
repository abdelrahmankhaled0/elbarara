import 'package:elbarara/core/models/azkar_reminder.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/utils/next_prayer.dart';
import 'package:elbarara/core/widgets/app_header.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/notification_settings/presentation/cubit/notification_settings_cubit.dart';
import 'package:elbarara/feature/notification_settings/presentation/cubit/notification_settings_states.dart';
import 'package:elbarara/feature/notification_settings/presentation/widgets/settings_widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// إعدادات الإشعارات: الأذان + تذكير الأذكار على مدار اليوم
class NotificationSettingsScreen extends StatelessWidget {
  const NotificationSettingsScreen({super.key});

  static const _dailyIcons = {
    "morning": Icons.wb_sunny_outlined,
    "evening": Icons.nights_stay_outlined,
    "sleep": Icons.bedtime_outlined,
  };

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const AppHeader(
              title: "الإشعارات والتنبيهات",
              subtitle: "الأذان وتذكير الأذكار",
            ),
            Expanded(
              child:
                  BlocConsumer<
                    NotificationSettingsCubit,
                    NotificationSettingsStates
                  >(
                    listener: (context, state) {
                      if (state is NotificationSettingsPermissionDeniedState) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              "لازم تسمح بالإشعارات من إعدادات الموبايل عشان يوصلك التنبيه",
                              style: TextStyle(fontFamily: AppFonts.cairoFont),
                            ),
                          ),
                        );
                      }
                    },
                    builder: (context, state) {
                      final cubit = NotificationSettingsCubit.get(context);
                      return ListView(
                        padding: EdgeInsets.fromLTRB(16.w, 0, 16.w, 24.h),
                        children: [
                          ..._adhanSection(context, cubit),
                          ..._azkarSection(context, cubit),
                        ],
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }

  // ================= الأذان =================
  List<Widget> _adhanSection(
    BuildContext context,
    NotificationSettingsCubit cubit,
  ) {
    final prayers = cubit.adhanPrayers;
    return [
      const SettingsSectionTitle(title: "الأذان"),
      SettingsTile(
        icon: Icons.notifications_active_outlined,
        title: "إشعارات الأذان",
        subtitle: "تنبيه في موعد كل صلاة",
        value: cubit.isAdhanEnabled,
        onChanged: cubit.toggleAdhan,
        child: SettingsChips<String>(
          options: [
            for (final prayer in fivePrayers)
              (value: prayer.key, label: prayer.name),
          ],
          isSelected: prayers.contains,
          onTap: (key) => cubit.toggleAdhanPrayer(key, !prayers.contains(key)),
        ),
      ),
      if (cubit.isAdhanEnabled && cubit.isAdhanSoundAvailable)
        SettingsTile(
          icon: Icons.volume_up_outlined,
          title: "تشغيل صوت الأذان",
          subtitle: cubit.isAdhanSoundEnabled
              ? "الأذان بيشتغل كامل والأبلكيشن مفتوح أو مقفول، واضغط على الإشعار لإيقافه"
              : "هيوصلك إشعار بصوت التنبيه العادي",
          value: cubit.isAdhanSoundEnabled,
          onChanged: cubit.toggleAdhanSound,
        ),
    ];
  }

  // ================= الأذكار =================
  List<Widget> _azkarSection(
    BuildContext context,
    NotificationSettingsCubit cubit,
  ) {
    final afterPrayer = cubit.afterPrayer;
    return [
      const SettingsSectionTitle(
        title: "تذكير الأذكار",
        subtitle: "اضغط على الوقت لتغييره",
      ),
      for (final reminder in cubit.dailyAzkar)
        _ReminderTile(
          reminder: reminder,
          icon: _dailyIcons[reminder.id] ?? Icons.auto_awesome_outlined,
        ),
      SettingsTile(
        icon: Icons.mosque_outlined,
        title: "أذكار بعد الصلاة",
        subtitle:
            "بعد الأذان بـ ${toArabicDigits(afterPrayer.delayMinutes.toString())} دقيقة",
        value: afterPrayer.enabled,
        onChanged: (value) =>
            cubit.saveAfterPrayer(afterPrayer.copyWith(enabled: value)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _label(context, "بعد الأذان بكام دقيقة؟"),
            SettingsChips<int>(
              options: [
                for (final minutes in AfterPrayerAzkarSettings.delayOptions)
                  (
                    value: minutes,
                    label: "${toArabicDigits(minutes.toString())} د",
                  ),
              ],
              isSelected: (minutes) => afterPrayer.delayMinutes == minutes,
              onTap: (minutes) => cubit.saveAfterPrayer(
                afterPrayer.copyWith(delayMinutes: minutes),
              ),
            ),
            Gap(10.h),
            _label(context, "الصلوات"),
            SettingsChips<String>(
              options: [
                for (final prayer in fivePrayers)
                  (value: prayer.key, label: prayer.name),
              ],
              isSelected: afterPrayer.prayers.contains,
              onTap: (key) {
                final prayers = {...afterPrayer.prayers};
                prayers.contains(key) ? prayers.remove(key) : prayers.add(key);
                cubit.saveAfterPrayer(afterPrayer.copyWith(prayers: prayers));
              },
            ),
          ],
        ),
      ),
      const SettingsSectionTitle(
        title: "تذكيرات أخرى",
        subtitle: "أي ذكر في أي وقت خلال اليوم",
      ),
      for (final reminder in cubit.customAzkar)
        _ReminderTile(
          reminder: reminder,
          icon: Icons.auto_awesome_outlined,
          onDelete: () => cubit.deleteCustomReminder(reminder.id),
        ),
      OutlinedButton.icon(
        onPressed: () => _showAddReminderDialog(context),
        icon: const Icon(Icons.add_rounded),
        label: Text(
          "إضافة تذكير",
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontWeight: FontWeight.w800,
          ),
        ),
        style: OutlinedButton.styleFrom(
          foregroundColor: context.colors.primary,
          side: BorderSide(color: context.colors.primary),
          padding: EdgeInsets.symmetric(vertical: 12.h),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16.r),
          ),
        ),
      ),
    ];
  }

  Widget _label(BuildContext context, String text) {
    return Padding(
      padding: EdgeInsets.only(bottom: 6.h),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 11.sp,
          fontWeight: FontWeight.bold,
          color: context.colors.muted,
        ),
      ),
    );
  }

  Future<void> _showAddReminderDialog(BuildContext context) async {
    final cubit = NotificationSettingsCubit.get(context);
    final result = await showAddReminderDialog(context);
    // null = المستخدم قفل الـ popup (إلغاء أو زرار الرجوع)
    if (result == null) return;
    await cubit.addCustomReminder(title: result.title, time: result.time);
  }
}

// بترجع null لو المستخدم قفل الـ popup (إلغاء أو زرار الرجوع)
Future<({String title, TimeOfDay time})?> showAddReminderDialog(
  BuildContext context,
) {
  return showDialog<({String title, TimeOfDay time})>(
    context: context,
    builder: (_) => const _AddReminderDialog(),
  );
}

// popup إضافة تذكير: بيمسك الـ TextEditingController بتاعه ويقفله في dispose
// (بعد ما الـ popup يتشال خالص) عشان ميحصلش crash لو اتقفل بزرار الرجوع
class _AddReminderDialog extends StatefulWidget {
  const _AddReminderDialog();

  @override
  State<_AddReminderDialog> createState() => _AddReminderDialogState();
}

class _AddReminderDialogState extends State<_AddReminderDialog> {
  final _controller = TextEditingController(text: "الصلاة على النبي ﷺ");
  var _time = const TimeOfDay(hour: 12, minute: 0);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _pickTime() async {
    final picked = await pickReminderTime(
      context,
      hour: _time.hour,
      minute: _time.minute,
    );
    if (picked != null && mounted) setState(() => _time = picked);
  }

  void _save() {
    final title = _controller.text.trim();
    Navigator.pop(context, (
      title: title.isEmpty ? "ذكر الله" : title,
      time: _time,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: context.colors.bg,
      title: Text(
        "تذكير جديد",
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontWeight: FontWeight.w800,
          color: context.colors.text,
        ),
      ),
      // بيسكرول لو الكيبورد غطّى جزء منه
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _controller,
              style: TextStyle(fontFamily: AppFonts.cairoFont),
              decoration: InputDecoration(
                labelText: "اسم التذكير",
                labelStyle: TextStyle(fontFamily: AppFonts.cairoFont),
              ),
            ),
            Gap(12.h),
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: Icon(
                Icons.schedule_outlined,
                color: context.colors.primary,
              ),
              title: Text(
                formatReminderTime(_time.hour, _time.minute),
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontWeight: FontWeight.w800,
                  color: context.colors.primary,
                ),
              ),
              subtitle: Text(
                "اضغط لتغيير الوقت",
                style: TextStyle(fontFamily: AppFonts.cairoFont),
              ),
              onTap: _pickTime,
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: Text(
            "إلغاء",
            style: TextStyle(fontFamily: AppFonts.cairoFont),
          ),
        ),
        FilledButton(
          onPressed: _save,
          style: FilledButton.styleFrom(
            backgroundColor: context.colors.primary,
          ),
          child: Text("حفظ", style: TextStyle(fontFamily: AppFonts.cairoFont)),
        ),
      ],
    );
  }
}

// تذكير بوقت ثابت: Switch للتفعيل، والضغط بيغيّر الوقت
class _ReminderTile extends StatelessWidget {
  const _ReminderTile({
    required this.reminder,
    required this.icon,
    this.onDelete,
  });
  final AzkarReminder reminder;
  final IconData icon;
  final VoidCallback? onDelete;

  @override
  Widget build(BuildContext context) {
    final cubit = NotificationSettingsCubit.get(context);
    return SettingsTile(
      icon: icon,
      title: reminder.title,
      subtitle:
          "كل يوم الساعة ${formatReminderTime(reminder.hour, reminder.minute)}",
      value: reminder.enabled,
      onChanged: (value) =>
          cubit.saveReminder(reminder.copyWith(enabled: value)),
      onTap: () async {
        final picked = await pickReminderTime(
          context,
          hour: reminder.hour,
          minute: reminder.minute,
        );
        if (picked == null) return;
        // تغيير الوقت بيفعّل التذكير كمان
        await cubit.saveReminder(
          reminder.copyWith(
            hour: picked.hour,
            minute: picked.minute,
            enabled: true,
          ),
        );
      },
      trailing: onDelete == null
          ? null
          : IconButton(
              onPressed: onDelete,
              icon: Icon(
                Icons.delete_outline_rounded,
                color: context.colors.muted,
              ),
            ),
    );
  }
}
