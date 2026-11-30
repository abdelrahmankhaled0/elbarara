import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class SectionHeader extends StatelessWidget {
  const SectionHeader({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 4.w,
          height: 20.h,
          decoration: BoxDecoration(
            color: context.colors.gold,
            borderRadius: BorderRadius.circular(4.r),
          ),
        ),
        Gap(8.w),
        Text(
          title,
          style: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 18.sp,
            fontWeight: FontWeight.w800,
            color: context.colors.text,
          ),
        ),
      ],
    );
  }
}
