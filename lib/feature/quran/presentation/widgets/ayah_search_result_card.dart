import 'package:elbarara/core/utils/app_colors_extension.dart';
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
          color: context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
              decoration: BoxDecoration(
                color: context.colors.gold.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(12.r),
              ),
              child: Text(
                "سورة $surahName · الآية ${toArabicDigits(ayah.toString())}",
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 11.sp,
                  fontWeight: FontWeight.bold,
                  color: context.colors.gold,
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
                color: context.colors.text,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
