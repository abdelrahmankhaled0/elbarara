import 'package:elbarara/core/utils/app_colors.dart';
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
  // فتح اختيار الصلوات
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: isEnabled ? onTap : null,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: AppColors.cardColorLight,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColors.borderColorLight),
        ),
        child: Row(
          children: [
            Container(
              width: 42.r,
              height: 42.r,
              decoration: BoxDecoration(
                color: AppColors.goldColorLight.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Icon(
                Icons.notifications_active_outlined,
                color: AppColors.goldColorLight,
              ),
            ),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "إشعارات الأذان",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      color: AppColors.textColorLight,
                    ),
                  ),
                  Text(
                    isEnabled
                        ? "اضغط لاختيار الصلوات"
                        : "فعّلها عشان يوصلك تنبيه بكل أذان",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: AppColors.lightColorLight,
                    ),
                  ),
                ],
              ),
            ),
            Switch(
              value: isEnabled,
              onChanged: onChanged,
              activeThumbColor: Colors.white,
              activeTrackColor: AppColors.primaryColorLight,
            ),
          ],
        ),
      ),
    );
  }
}
