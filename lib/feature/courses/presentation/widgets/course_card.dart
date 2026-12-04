import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/courses/data/models/course.dart';
import 'package:elbarara/feature/home/presentation/widgets/to_arabic_digits.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class CourseCard extends StatelessWidget {
  const CourseCard({
    super.key,
    required this.course,
    required this.scholarName,
    required this.categoryTitle,
    required this.progress,
    required this.onTap,
  });
  final Course course;
  final String scholarName;
  final String categoryTitle;
  final double progress;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final details = [
      if (scholarName.isNotEmpty) scholarName,
      if (categoryTitle.isNotEmpty) categoryTitle,
      "${toArabicDigits(course.lessons.length.toString())} درس",
    ].join(" · ");
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: InkWell(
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
                  CircleAvatar(
                    radius: 18.r,
                    backgroundColor: context.colors.gold.withValues(
                      alpha: 0.15,
                    ),
                    child: Icon(
                      Icons.school_outlined,
                      size: 18.sp,
                      color: context.colors.gold,
                    ),
                  ),
                  Gap(10.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          course.title,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 14.sp,
                            fontWeight: FontWeight.w800,
                            color: context.colors.text,
                          ),
                        ),
                        Text(
                          details,
                          style: TextStyle(
                            fontFamily: AppFonts.cairoFont,
                            fontSize: 11.sp,
                            color: context.colors.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              if (progress > 0) ...[
                Gap(10.h),
                CourseProgressBar(progress: progress),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class CourseProgressBar extends StatelessWidget {
  const CourseProgressBar({super.key, required this.progress});
  final double progress;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 6.h,
              color: context.colors.primary,
              backgroundColor: context.colors.border,
            ),
          ),
        ),
        Gap(8.w),
        Text(
          "${toArabicDigits((progress * 100).round().toString())}٪",
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 11.sp,
            fontWeight: FontWeight.bold,
            color: context.colors.primary,
          ),
        ),
      ],
    );
  }
}
