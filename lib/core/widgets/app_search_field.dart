import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// خانة بحث بشكل الـ Design System
class AppSearchField extends StatelessWidget {
  const AppSearchField({
    super.key,
    required this.hint,
    required this.onChanged,
    this.onSubmitted,
  });
  final String hint;
  final ValueChanged<String> onChanged;
  // اختياري: لما المستخدم يدوس "بحث" في الكيبورد
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.colors.border),
      ),
      child: TextField(
        onChanged: onChanged,
        onSubmitted: onSubmitted,
        textInputAction: TextInputAction.search,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 14.sp,
          color: context.colors.text,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: hint,
          hintStyle: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 13.sp,
            color: context.colors.muted,
          ),
          prefixIcon: Icon(Icons.search_rounded, color: context.colors.gold),
        ),
      ),
    );
  }
}
