import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/widgets/app_card.dart';
import 'package:elbarara/feature/azkar/presentation/widgets/azkar_names.dart';
import 'package:elbarara/feature/home/data/models/random_hadith/response/random_hadith_response/hadith.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class HadithCard extends StatelessWidget {
  const HadithCard({
    super.key,
    required this.hadith,
    required this.collectionName,
    required this.onTap,
  });
  final Hadith hadith;
  final String collectionName;
  final VoidCallback onTap;

  Widget _badge(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 2.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 11.sp,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final grade = hadithGradeName(hadith.grade?.toString());
    return Padding(
      padding: EdgeInsets.only(bottom: 12.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: AppCard(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  _badge(collectionName, context.colors.primary),
                  if (grade != null) ...[
                    Gap(6.w),
                    _badge(grade, context.colors.gold),
                  ],
                  const Spacer(),
                  Text(
                    "رقم ${toArabicDigits((hadith.hadithnumber ?? 0).toString())}",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ],
              ),
              Gap(10.h),
              Text(
                hadith.arabic ?? "",
                maxLines: 4,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  fontSize: 18.sp,
                  height: 2,
                  color: context.colors.text,
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "اقرأ الحديث",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      fontWeight: FontWeight.bold,
                      color: context.colors.primary,
                    ),
                  ),
                  Icon(
                    Icons.chevron_right_rounded,
                    color: context.colors.primary,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
