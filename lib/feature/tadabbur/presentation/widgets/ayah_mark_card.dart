import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/tadabbur/data/models/ayah_mark.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// كارت آية معلّمة في شاشة "تدبراتي"
class AyahMarkCard extends StatelessWidget {
  const AyahMarkCard({
    super.key,
    required this.mark,
    required this.onTap,
    required this.onEdit,
    required this.onTagTap,
  });
  final AyahMark mark;
  final VoidCallback onTap;
  final VoidCallback onEdit;
  final ValueChanged<String> onTagTap;

  @override
  Widget build(BuildContext context) {
    final surahName = mark.surahName.isNotEmpty
        ? mark.surahName
        : "رقم ${toArabicDigits(mark.surah.toString())}";
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20.r),
      child: Container(
        padding: EdgeInsets.all(14.r),
        decoration: BoxDecoration(
          color: context.colors.card,
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(color: context.colors.border),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(
                  Icons.bookmark_rounded,
                  size: 16.sp,
                  color: context.colors.gold,
                ),
                Gap(6.w),
                Expanded(
                  child: Text(
                    "سورة $surahName · الآية ${toArabicDigits(mark.ayah.toString())}",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 13.sp,
                      fontWeight: FontWeight.w800,
                      color: context.colors.text,
                    ),
                  ),
                ),
                InkWell(
                  onTap: onEdit,
                  borderRadius: BorderRadius.circular(20.r),
                  child: Padding(
                    padding: EdgeInsets.all(4.r),
                    child: Icon(
                      Icons.edit_outlined,
                      size: 18.sp,
                      color: context.colors.primary,
                    ),
                  ),
                ),
              ],
            ),
            if (mark.text.isNotEmpty) ...[
              Gap(8.h),
              Text(
                mark.text,
                maxLines: 3,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  fontSize: 18.sp,
                  height: 1.9,
                  color: context.colors.text,
                ),
              ),
            ],
            if (mark.note.isNotEmpty) ...[
              Gap(8.h),
              Container(
                width: double.infinity,
                padding: EdgeInsets.all(10.r),
                decoration: BoxDecoration(
                  color: context.colors.tint,
                  borderRadius: BorderRadius.circular(12.r),
                ),
                child: Text(
                  mark.note,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    height: 1.6,
                    color: context.colors.text,
                  ),
                ),
              ),
            ],
            if (mark.tags.isNotEmpty) ...[
              Gap(8.h),
              Wrap(
                spacing: 6.w,
                runSpacing: 6.h,
                children: [
                  for (final tag in mark.tags)
                    GestureDetector(
                      onTap: () => onTagTap(tag),
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 3.h,
                        ),
                        decoration: BoxDecoration(
                          color: context.colors.gold.withValues(alpha: 0.15),
                          borderRadius: BorderRadius.circular(12.r),
                        ),
                        child: Text(
                          "# $tag",
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.bold,
                            color: context.colors.gold,
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }
}
