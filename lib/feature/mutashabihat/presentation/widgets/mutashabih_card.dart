import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:elbarara/feature/mutashabihat/data/models/ayah_mutashabihat/response/ayah_mutashabihat_response/mutashabih_verse.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class MutashabihCard extends StatelessWidget {
  const MutashabihCard({super.key, required this.index, required this.verse});
  final int index;
  final MutashabihVerse verse;

  @override
  Widget build(BuildContext context) {
    final similar = verse.similarVerses ?? [];
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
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
              Container(
                width: 28.r,
                height: 28.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: context.colors.gold.withValues(alpha: 0.15),
                  shape: BoxShape.circle,
                ),
                child: Text(
                  toArabicDigits(index.toString()),
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    color: context.colors.gold,
                  ),
                ),
              ),
              Gap(8.w),
              Expanded(
                child: Text(
                  "سورة ${verse.surahNameArabic ?? ''} · الآية ${toArabicDigits((verse.ayah ?? 0).toString())}",
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 14.sp,
                    fontWeight: FontWeight.w800,
                    color: context.colors.text,
                  ),
                ),
              ),
            ],
          ),
          Padding(
            padding: EdgeInsets.only(top: 4.h, bottom: 10.h),
            child: Text(
              "تتشابه مع ${toArabicDigits(similar.length.toString())} ${similar.length == 1 ? 'آية' : 'آيات'} في مواضع أخرى",
              style: TextStyle(
                fontFamily: AppFonts.cairoFont,
                fontSize: 11.sp,
                color: context.colors.muted,
              ),
            ),
          ),
          // الآية الأصلية مميزة باللون الأخضر الفاتح
          _VerseBox(
            label:
                "${verse.surahNameArabic ?? ''} ${toArabicDigits((verse.ayah ?? 0).toString())}",
            text: verse.arabic ?? "",
            highlighted: true,
          ),
          for (final item in similar)
            _VerseBox(
              label:
                  "${item.surahNameArabic ?? ''} ${toArabicDigits((item.ayah ?? 0).toString())}",
              text: item.arabic ?? "",
            ),
        ],
      ),
    );
  }
}

class _VerseBox extends StatelessWidget {
  const _VerseBox({
    required this.label,
    required this.text,
    this.highlighted = false,
  });
  final String label;
  final String text;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(top: 8.h),
      padding: EdgeInsets.all(12.r),
      decoration: BoxDecoration(
        color: highlighted ? context.colors.tint : context.colors.card,
        borderRadius: BorderRadius.circular(16.r),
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
              label,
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
    );
  }
}
