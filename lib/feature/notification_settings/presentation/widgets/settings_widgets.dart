import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// "٧:٠٠ ص"
String formatReminderTime(int hour, int minute) {
  final period = hour < 12 ? "ص" : "م";
  final displayHour = hour % 12 == 0 ? 12 : hour % 12;
  return toArabicDigits(
    "$displayHour:${minute.toString().padLeft(2, '0')} $period",
  );
}

Future<TimeOfDay?> pickReminderTime(
  BuildContext context, {
  required int hour,
  required int minute,
}) {
  return showTimePicker(
    context: context,
    initialTime: TimeOfDay(hour: hour, minute: minute),
    helpText: "اختار الوقت",
    cancelText: "إلغاء",
    confirmText: "تم",
  );
}

class SettingsSectionTitle extends StatelessWidget {
  const SettingsSectionTitle({super.key, required this.title, this.subtitle});
  final String title;
  final String? subtitle;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(top: 20.h, bottom: 8.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 16.sp,
              fontWeight: FontWeight.w800,
              color: context.colors.text,
            ),
          ),
          if (subtitle != null)
            Text(
              subtitle!,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 11.sp,
                color: context.colors.muted,
              ),
            ),
        ],
      ),
    );
  }
}

// صف إعداد: أيقونة + عنوان + وصف + Switch، والضغط عليه (لو فيه onTap) بيغيّر الوقت
class SettingsTile extends StatelessWidget {
  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    this.subtitle,
    required this.value,
    required this.onChanged,
    this.onTap,
    this.trailing,
    this.child,
  });
  final IconData icon;
  final String title;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool> onChanged;
  final VoidCallback? onTap;
  // زرار إضافي قبل الـ Switch (زي الحذف)
  final Widget? trailing;
  // محتوى إضافي تحت الصف (بيظهر بس لما الإعداد مفعّل)
  final Widget? child;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(color: context.colors.border),
      ),
      child: Column(
        children: [
          InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(18.r),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
              child: Row(
                children: [
                  Container(
                    width: 38.r,
                    height: 38.r,
                    decoration: BoxDecoration(
                      color: context.colors.tint,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                    child: Icon(
                      icon,
                      size: 20.sp,
                      color: context.colors.primary,
                    ),
                  ),
                  Gap(12.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                            color: context.colors.text,
                          ),
                        ),
                        if (subtitle != null)
                          Text(
                            subtitle!,
                            style: TextStyle(
                              fontFamily: AppFonts.cairoFont,
                              fontSize: 11.sp,
                              color: onTap != null
                                  ? context.colors.primary
                                  : context.colors.muted,
                              fontWeight: onTap != null
                                  ? FontWeight.bold
                                  : FontWeight.normal,
                            ),
                          ),
                      ],
                    ),
                  ),
                  ?trailing,
                  Switch(
                    value: value,
                    onChanged: onChanged,
                    activeThumbColor: Colors.white,
                    activeTrackColor: context.colors.primary,
                  ),
                ],
              ),
            ),
          ),
          if (value && child != null)
            Padding(
              padding: EdgeInsets.fromLTRB(14.w, 0, 14.w, 12.h),
              child: child,
            ),
        ],
      ),
    );
  }
}

// اختيارات صغيرة (الصلوات أو عدد الدقايق)
class SettingsChips<T> extends StatelessWidget {
  const SettingsChips({
    super.key,
    required this.options,
    required this.isSelected,
    required this.onTap,
  });
  final List<({T value, String label})> options;
  final bool Function(T value) isSelected;
  final ValueChanged<T> onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 6.w,
      runSpacing: 6.h,
      children: [
        for (final option in options)
          GestureDetector(
            onTap: () => onTap(option.value),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
              decoration: BoxDecoration(
                color: isSelected(option.value)
                    ? context.colors.primary
                    : context.colors.tint,
                borderRadius: BorderRadius.circular(20.r),
              ),
              child: Text(
                option.label,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.bold,
                  color: isSelected(option.value)
                      ? Colors.white
                      : context.colors.primary,
                ),
              ),
            ),
          ),
      ],
    );
  }
}
