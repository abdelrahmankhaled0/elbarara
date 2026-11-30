import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/quran/data/models/surah_details/response/surah_details_response/quran_verse.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// وضع الدراسة: كل آية في كارت لوحدها ومعاها ترجمتها وأزرار
class StudyAyahCard extends StatelessWidget {
  const StudyAyahCard({
    super.key,
    required this.verse,
    required this.surahName,
    required this.isHighlighted,
    required this.onPlay,
    required this.onDetails,
  });
  final QuranVerse verse;
  final String surahName;
  final bool isHighlighted;
  final VoidCallback onPlay;
  final VoidCallback onDetails;

  @override
  Widget build(BuildContext context) {
    final ayah = toArabicDigits((verse.ayah ?? 0).toString());
    return Container(
      margin: EdgeInsets.only(bottom: 10.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: isHighlighted
            ? AppColors.goldColorLight.withValues(alpha: 0.12)
            : AppColors.cardColorLight,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isHighlighted
              ? AppColors.goldColorLight
              : AppColors.borderColorLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 28.r,
                height: 28.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: AppColors.goldColorLight.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  ayah,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.bold,
                    color: AppColors.goldColorLight,
                  ),
                ),
              ),
              const Spacer(),
              _action(Icons.play_arrow_rounded, onPlay),
              _action(Icons.menu_book_outlined, onDetails),
              _action(Icons.copy_rounded, () {
                Clipboard.setData(
                  ClipboardData(
                    text: "${verse.arabic?.trim()}\n[سورة $surahName: $ayah]",
                  ),
                );
                ScaffoldMessenger.of(context)
                  ..hideCurrentSnackBar()
                  ..showSnackBar(
                    SnackBar(
                      content: Text(
                        "تم النسخ",
                        style: TextStyle(fontFamily: AppFonts.cairoFont),
                      ),
                      duration: const Duration(seconds: 1),
                    ),
                  );
              }),
            ],
          ),
          Gap(8.h),
          GestureDetector(
            onTap: onDetails,
            child: Text(
              verse.arabic?.trim() ?? "",
              style: TextStyle(
                fontFamily: AppFonts.amiriFont,
                fontSize: 21.sp,
                height: 2,
                color: AppColors.textColorLight,
              ),
            ),
          ),
          if (verse.translation != null) ...[
            Gap(6.h),
            Text(
              verse.translation!,
              textDirection: TextDirection.ltr,
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 12.sp,
                height: 1.6,
                color: AppColors.lightColorLight,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _action(IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Padding(
        padding: EdgeInsets.all(6.r),
        child: Icon(icon, size: 18.sp, color: AppColors.primaryColorLight),
      ),
    );
  }
}
