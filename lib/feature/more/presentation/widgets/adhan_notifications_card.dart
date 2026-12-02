import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// بدل كارت "المظهر" اللي في التصميم: تفعيل إشعارات الأذان
class AdhanNotificationsCard extends StatelessWidget {
  const AdhanNotificationsCard({
    super.key,
    required this.isEnabled,
    required this.onChanged,
    required this.onTap,
  });
  final bool isEnabled;
  final ValueChanged<bool> onChanged;
  // فتح إعدادات الإشعارات (الأذان والأذكار)
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.colors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: context.colors.gold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.notifications_active_outlined,
                color: context.colors.gold,
              ),
            ),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "الأذان وتذكير الأذكار",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                    ),
                  ),
                  Text(
                    "صوت الأذان، الصلوات، وأوقات تذكير الأذكار",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_left_rounded, color: context.colors.muted),
            Switch(
              value: isEnabled,
              onChanged: onChanged,
              activeThumbColor: Colors.white,
              activeTrackColor: context.colors.primary,
            ),
          ],
        ),
      ),
    );
  }
}
