import 'package:elbarara/core/utils/app_colors_extension.dart';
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
        color: isNext ? context.colors.tint : Colors.transparent,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          Container(
            width: 34.r,
            height: 34.r,
            decoration: BoxDecoration(
              color: context.colors.gold.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18.sp, color: context.colors.gold),
          ),
          Gap(12.w),
          Text(
            name,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 15.sp,
              fontWeight: FontWeight.w800,
              color: context.colors.text,
            ),
          ),
          if (isNext) ...[
            Gap(8.w),
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: context.colors.primary.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "التالية",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 10.sp,
                  fontWeight: FontWeight.bold,
                  color: context.colors.primary,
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
              color: isNext ? context.colors.primary : context.colors.text,
            ),
          ),
        ],
      ),
    );
  }
}
