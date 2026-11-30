import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AyahSearchResultCard extends StatelessWidget {
  const AyahSearchResultCard({
    super.key,
    required this.surahName,
    required this.ayah,
    required this.text,
    required this.onTap,
  });
  final String surahName;
  final int ayah;
  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        width: double.infinity,
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: AppColors.cardColorLight,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColors.borderColorLight),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: AppColors.goldColorLight.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "سورة $surahName · الآية ${toArabicDigits(ayah.toString())}",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                  color: AppColors.goldColorLight,
                ),
              ),
            ),
            Gap(6.h),
            Text(
              text,
              style: TextStyle(
                fontFamily: AppFonts.amiriFont,
                fontSize: 18.sp,
                height: 2,
                color: AppColors.textColorLight,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
