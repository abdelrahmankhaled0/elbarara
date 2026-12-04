import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/router/app_routes.dart';
import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// لينك صغير "ليه …؟" بيفتح مقال من "ليه؟"
class WhyLink extends StatelessWidget {
  const WhyLink({super.key, required this.label, required this.articleId});
  final String label;
  final String articleId;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () =>
          AppNavigation.push(context, AppRoutes.whyArticle, extra: articleId),
      borderRadius: BorderRadius.circular(16.r),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 6.w, vertical: 4.h),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.help_outline_rounded,
              size: 16.sp,
              color: context.colors.primary,
            ),
            Gap(4.w),
            // Flexible عشان النص يلف على الشاشات الضيقة بدل overflow
            Flexible(
              child: Text(
                label,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w800,
                  color: context.colors.primary,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
