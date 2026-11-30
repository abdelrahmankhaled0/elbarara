import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_theme.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/utils/next_prayer.dart';
import 'package:elbarara/feature/home/presentation/widgets/format_prayer_time.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class NextPrayerCard extends StatelessWidget {
  const NextPrayerCard({super.key, required this.next, required this.time});
  final NextPrayer next;
  final String? time;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(18.r),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0XFF0B3D26), Color(0XFF1B6E47)],
          begin: AlignmentGeometry.topRight,
          end: AlignmentGeometry.bottomLeft,
        ),
        image: AppTheme.greenCardPattern,
        borderRadius: BorderRadius.circular(24.r),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "الصلاة القادمة",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    color: context.colors.onCard.withValues(alpha: 0.8),
                  ),
                ),
                Text(
                  next.name,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 30.sp,
                    height: 1.4,
                    fontWeight: FontWeight.w800,
                    color: context.colors.onCard,
                  ),
                ),
                Text(
                  formatPrayerTime(time),
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: context.colors.gold,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                formatCountdown(next.remaining),
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 26.sp,
                  fontWeight: FontWeight.w800,
                  color: context.colors.gold,
                ),
              ),
              Text(
                "متبقٍ على الأذان",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 11.sp,
                  color: context.colors.onCard.withValues(alpha: 0.8),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
