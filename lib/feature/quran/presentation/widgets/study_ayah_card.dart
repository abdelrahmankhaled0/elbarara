import 'package:elbarara/core/utils/app_colors_extension.dart';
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
    this.isReadingMark = false,
    this.isTadabburMarked = false,
    required this.onPlay,
    required this.onDetails,
  });
  final QuranVerse verse;
  final String surahName;
  final bool isHighlighted;
  final bool isReadingMark;
  final bool isTadabburMarked;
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
            ? context.colors.gold.withValues(alpha: 0.12)
            : context.colors.card,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(
          color: isHighlighted ? context.colors.gold : context.colors.border,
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
                  color: context.colors.gold.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  ayah,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 11.sp,
                    fontWeight: FontWeight.bold,
                    color: context.colors.gold,
                  ),
                ),
              ),
              if (isReadingMark) ...[
                Gap(6.w),
                Icon(
                  Icons.where_to_vote_rounded,
                  size: 18.sp,
                  color: context.colors.gold,
                ),
              ],
              if (isTadabburMarked) ...[
                Gap(4.w),
                Icon(
                  Icons.bookmark_rounded,
                  size: 16.sp,
                  color: context.colors.gold,
                ),
              ],
              const Spacer(),
              _action(context, Icons.play_arrow_rounded, onPlay),
              _action(context, Icons.menu_book_outlined, onDetails),
              _action(context, Icons.copy_rounded, () {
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
                color: context.colors.text,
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
                color: context.colors.muted,
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _action(BuildContext context, IconData icon, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Padding(
        padding: EdgeInsets.all(6.r),
        child: Icon(icon, size: 18.sp, color: context.colors.primary),
      ),
    );
  }
}
