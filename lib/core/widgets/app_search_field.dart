import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// خانة بحث بشكل الـ Design System
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.hint,
    required this.onChanged,
  });
  final String hint;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: AppColors.cardColorLight,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: AppColors.borderColorLight),
      ),
      child: TextField(
        onChanged: onChanged,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 14.sp,
          color: AppColors.textColorLight,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 13.sp,
            color: AppColors.lightColorLight,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: AppColors.goldColorLight,
          ),
        ),
      ),
    );
  }
}
