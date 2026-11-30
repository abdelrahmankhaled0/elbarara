import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class PrayerTimeChip extends StatelessWidget {
  const PrayerTimeChip({
    super.key,
    required this.name,
    required this.time,
    required this.isNext,
  });
  final String name;
  final String time;
  final bool isNext;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 64.w,
      padding: EdgeInsets.symmetric(vertical: 6.h),
      decoration: BoxDecoration(
        color: isNext ? context.colors.primary : context.colors.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(
          color: isNext ? context.colors.primary : context.colors.border,
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            name,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 12.sp,
              fontWeight: FontWeight.w800,
              color: isNext ? context.colors.onCard : context.colors.text,
            ),
          ),
          Text(
            time,
            style: TextStyle(
              fontFamily: AppFonts.cairoFont,
              fontSize: 10.sp,
              color: isNext ? context.colors.onCard : context.colors.muted,
            ),
          ),
        ],
      ),
    );
  }
}
