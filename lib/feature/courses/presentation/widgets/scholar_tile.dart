import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/courses/data/models/course.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ScholarTile extends StatelessWidget {
  const ScholarTile({
    super.key,
    required this.scholar,
    required this.subtitle,
    required this.onTap,
  });
  final Scholar scholar;
  final String subtitle;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20.r),
        child: Container(
          padding: EdgeInsets.all(12.r),
          decoration: BoxDecoration(
            color: context.colors.card,
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(color: context.colors.border),
          ),
          child: Row(
            children: [
              // أول حرف من الاسم بدل صورة (مفيش صور عشان الملف يفضل بسيط)
              Container(
                width: 44.r,
                height: 44.r,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(color: context.colors.gold),
                ),
                child: Text(
                  scholar.name.characters.first,
                  style: TextStyle(
                    fontFamily: AppFonts.amiriFont,
                    fontSize: 20.sp,
                    color: context.colors.gold,
                  ),
                ),
              ),
              Gap(10.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      scholar.name,
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 14.sp,
                        fontWeight: FontWeight.w800,
                        color: context.colors.text,
                      ),
                    ),
                    if (subtitle.isNotEmpty)
                      Text(
                        subtitle,
                        style: TextStyle(
                          fontFamily: AppFonts.cairoFont,
                          fontSize: 11.sp,
                          color: context.colors.muted,
                        ),
                      ),
                  ],
                ),
              ),
              if (onTap != null)
                Icon(Icons.chevron_left_rounded, color: context.colors.muted),
            ],
          ),
        ),
      ),
    );
  }
}
