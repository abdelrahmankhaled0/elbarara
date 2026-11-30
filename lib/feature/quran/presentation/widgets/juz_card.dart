import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/presentation/widgets/surah_number_badge.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class JuzCard extends StatelessWidget {
  const JuzCard({
    super.key,
    required this.number,
    required this.startSurahName,
    required this.startAyah,
    required this.onTap,
  });
  final int number;
  final String startSurahName;
  final int startAyah;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.colors.border),
        ),
        child: Row(
          children: [
            SurahNumberBadge(number: number),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "الجزء ${toArabicDigits(number.toString())}",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                    ),
                  ),
                  Text(
                    "يبدأ من سورة $startSurahName · آية ${toArabicDigits(startAyah.toString())}",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.arrow_back_ios_new_rounded,
              size: 14.sp,
              color: context.colors.gold,
            ),
          ],
        ),
      ),
    );
  }
}
