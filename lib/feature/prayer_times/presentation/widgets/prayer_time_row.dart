import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class PrayerTimeRow extends StatelessWidget {
  const PrayerTimeRow({
    super.key,
    required this.name,
    required this.time,
    required this.icon,
    required this.isNext,
  });
  final String name;
  final String time;
  final IconData icon;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: isNext ? AppColors.shadowColorLight : Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            width: 34.r,
            height: 34.r,
            decoration: BoxDecoration(
              color: AppColors.goldColorLight.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18.sp, color: AppColors.goldColorLight),
          ),
          Gap(12.w),
          Text(
            name,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 15.sp,
              fontWeight: FontWeight.w800,
              color: AppColors.textColorLight,
            ),
          ),
          if (isNext) ...[
            Gap(8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppColors.primaryColorLight.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "التالية",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColorLight,
                ),
              ),
            ),
          ],
          const Spacer(),
          Text(
            time,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 14.sp,
              fontWeight: isNext ? FontWeight.w800 : FontWeight.normal,
              color: isNext
                  ? AppColors.primaryColorLight
                  : AppColors.textColorLight,
            ),
          ),
        ],
      ),
    );
  }
}
