import 'package:elbarara/core/utils/app_colors_extension.dart';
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
        color: context.colors.card,
        borderRadius: BorderRadius.circular(20.r),
        border: Border.all(color: context.colors.border),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        onSubmitted: (_) => onSubmitted(),
        textInputAction: TextInputAction.search,
        style: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 14.sp,
          color: context.colors.text,
        ),
        decoration: InputDecoration(
          border: InputBorder.none,
          hintText: "ابحث في السور والآيات...",
          hintStyle: TextStyle(
            fontFamily: AppFonts.cairoFont,
            fontSize: 13.sp,
            color: context.colors.muted,
          ),
          prefixIcon: Icon(Icons.search_rounded, color: context.colors.gold),
          suffixIcon: ValueListenableBuilder(
            valueListenable: controller,
            builder: (context, value, child) => value.text.isEmpty
                ? const SizedBox.shrink()
                : IconButton(
                    onPressed: onClear,
                    icon: Icon(
                      Icons.close_rounded,
                      size: 18.sp,
                      color: context.colors.muted,
                    ),
                  ),
          ),
        ),
      ),
    );
  }
}
