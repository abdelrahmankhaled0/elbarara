import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/models/surahs/response/surahs_response/surah_info.dart';
import 'package:elbarara/feature/quran/presentation/widgets/surah_number_badge.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SurahCard extends StatelessWidget {
  const SurahCard({
    super.key,
    required this.surah,
    required this.isPlaying,
    required this.onTap,
    required this.onPlayTap,
  });
  final SurahInfo surah;
  final bool isPlaying;
  final VoidCallback onTap;
  final VoidCallback onPlayTap;

  @override
  Widget build(BuildContext context) {
    final isMakki = surah.revelationPlace == "makkah";
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        margin: EdgeInsets.only(bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 10.h),
        decoration: BoxDecoration(
          color: AppColors.cardColorLight,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: AppColors.borderColorLight),
        ),
        child: Row(
          children: [
            SurahNumberBadge(number: surah.number ?? 0),
            Gap(12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    surah.nameArabic ?? "",
                    style: TextStyle(
                      fontFamily: AppFonts.amiriFont,
                      fontSize: 20.sp,
                      fontWeight: FontWeight.bold,
                      height: 1.5,
                      color: AppColors.textColorLight,
                    ),
                  ),
                  Row(
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 8.w,
                          vertical: 1.h,
                        ),
                        decoration: BoxDecoration(
                          color: isMakki
                              ? AppColors.goldColorLight.withValues(alpha: 0.15)
                              : AppColors.shadowColorLight,
                          borderRadius: BorderRadius.circular(10.r),
                        ),
                        child: Text(
                          isMakki ? "مكية" : "مدنية",
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 10.sp,
                            fontWeight: FontWeight.bold,
                            color: isMakki
                                ? AppColors.goldColorLight
                                : AppColors.primaryColorLight,
                          ),
                        ),
                      ),
                      Gap(6.w),
                      Flexible(
                        child: Text(
                          "${toArabicDigits((surah.versesCount ?? 0).toString())} آية · ترتيب النزول ${toArabicDigits((surah.revelationOrder ?? 0).toString())}",
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 10.sp,
                            color: AppColors.lightColorLight,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: onPlayTap,
              child: Container(
                width: 36.r,
                height: 36.r,
                decoration: BoxDecoration(
                  color: AppColors.primaryColorLight,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  isPlaying ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: AppColors.textOnCard,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
