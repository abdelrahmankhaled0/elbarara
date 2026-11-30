import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class ZakatInputField extends StatelessWidget {
  const ZakatInputField({
    super.key,
    required this.label,
    required this.controller,
    required this.suffix,
    this.icon = Icons.check_rounded,
  });
  final String label;
  final TextEditingController controller;
  final String suffix;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 8.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: context.colors.card,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: context.colors.border),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 12.sp,
                    fontWeight: FontWeight.bold,
                    color: context.colors.muted,
                  ),
                ),
                TextField(
                  controller: controller,
                  keyboardType: const TextInputType.numberWithOptions(
                    decimal: true,
                  ),
                  // أرقام ونقطة عشرية بس
                  inputFormatters: [
                    FilteringTextInputFormatter.allow(RegExp(r'[0-9.]')),
                  ],
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w800,
                    color: context.colors.text,
                  ),
                  decoration: InputDecoration(
                    isDense: true,
                    border: InputBorder.none,
                    hintText: "0",
                    suffixText: suffix,
                    suffixStyle: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12.sp,
                      color: context.colors.muted,
                    ),
                  ),
                ),
              ],
            ),
          ),
          Gap(8.w),
          Container(
            width: 28.r,
            height: 28.r,
            decoration: BoxDecoration(
              color: context.colors.tint,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 16.sp, color: context.colors.primary),
          ),
        ],
      ),
    );
  }
}
