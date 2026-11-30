import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QuranIndexHeader extends StatelessWidget {
  const QuranIndexHeader({super.key, this.onContinueReading});
  // null = مفيش قراءة سابقة فمش بنظهر الزرار
  final VoidCallback? onContinueReading;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "القرآن الكريم",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                  color: context.colors.text,
                  height: 1.4,
                ),
              ),
              Text(
                "١١٤ سورة · ٣٠ جزءًا · ٦٢٣٦ آية",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  color: context.colors.muted,
                ),
              ),
            ],
          ),
        ),
        if (onContinueReading != null)
          InkWell(
            onTap: onContinueReading,
            borderRadius: BorderRadius.circular(16.r),
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              decoration: BoxDecoration(
                color: context.colors.tint,
                borderRadius: BorderRadius.circular(16.r),
              ),
              child: Row(
                children: [
                  Icon(
                    Icons.bookmark_rounded,
                    size: 16.sp,
                    color: context.colors.gold,
                  ),
                  Gap(4.w),
                  Text(
                    "متابعة القراءة",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
