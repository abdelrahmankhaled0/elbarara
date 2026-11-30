import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/islamic_names/data/models/islamic_names/response/islamic_names_response/islamic_name.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class IslamicNameCard extends StatelessWidget {
  const IslamicNameCard({super.key, required this.name});
  final IslamicName name;

  // الـ API بترجع الأصل بالإنجليزي
  String _origin(String? origin) => switch (origin) {
    "Arabic" => "عربي",
    "Persian" => "فارسي",
    "Hebrew" => "عبري",
    "Turkish" => "تركي",
    "Aramaic" => "آرامي",
    "Syriac" => "سرياني",
    _ => origin ?? "",
  };

  Widget _badge(String text, Color color) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 1.h),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.13),
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 10.sp,
          fontWeight: FontWeight.bold,
          color: color,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isMale = name.gender == "male";
    final color = isMale
        ? AppColors.primaryColorLight
        : AppColors.goldColorLight;
    final arabic = name.arabic ?? "";
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: AppColors.cardColorLight,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.borderColorLight),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44.r,
            height: 44.r,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: color.withValues(alpha: 0.12),
              shape: BoxShape.circle,
            ),
            child: Text(
              arabic.isEmpty ? "" : arabic.characters.first,
              style: TextStyle(
                fontFamily: AppFonts.amiriFont,
                fontSize: 22.sp,
                color: color,
              ),
            ),
          ),
          Gap(12.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      arabic,
                      style: TextStyle(
                        fontFamily: AppFonts.amiriFont,
                        fontSize: 20.sp,
                        fontWeight: FontWeight.bold,
                        color: AppColors.textColorLight,
                      ),
                    ),
                    Gap(8.w),
                    _badge(isMale ? "ولد" : "بنت", color),
                    Gap(4.w),
                    _badge(_origin(name.origin), AppColors.lightColorLight),
                  ],
                ),
                Text(
                  "${name.name ?? ''} · ${name.meaning ?? ''}",
                  textDirection: TextDirection.ltr,
                  textAlign: TextAlign.right,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 13.sp,
                    fontWeight: FontWeight.w800,
                    color: AppColors.textColorLight,
                  ),
                ),
                if (name.root != null)
                  Text(
                    "الجذر: ${name.root}",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: AppColors.lightColorLight,
                    ),
                  ),
                if (name.note != null)
                  Text(
                    name.note!,
                    textDirection: TextDirection.ltr,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 11.sp,
                      color: AppColors.lightColorLight,
                    ),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
