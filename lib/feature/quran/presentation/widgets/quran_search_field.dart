import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class QuranSearchField extends StatelessWidget {
  const QuranSearchField({
    super.key,
    required this.controller,
    required this.onChanged,
    required this.onSubmitted,
    required this.onClear,
  });
  final TextEditingController controller;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmitted;
  final VoidCallback onClear;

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
        controller: controller,
        onChanged: onChanged,
        onSubmitted: (_) => onSubmitted(),
        textInputAction: TextInputAction.search,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 14.sp,
          color: AppColors.textColorLight,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "ابحث في السور والآيات...",
          hintStyle: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 13.sp,
            color: AppColors.lightColorLight,
          ),
          prefixIcon: Icon(
            Icons.search_rounded,
            color: AppColors.goldColorLight,
          ),
          suffixIcon: ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, child) => value.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    onPressed: onClear,
                    icon: Icon(
                      Icons.close_rounded,
                      size: 18.sp,
                      color: AppColors.lightColorLight,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
