import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class WaterSourceSelector extends StatelessWidget {
  const WaterSourceSelector({
    super.key,
    required this.selected,
    required this.onChanged,
  });
  final String selected;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final options = [
      (key: "rain", title: "تُسقى بالمطر", rate: "١٠٪"),
      (key: "irrigation", title: "تُسقى بالري", rate: "٥٪"),
    ];
    return Row(
      children: [
        for (var i = 0; i < options.length; i++) ...[
          if (i != 0) Gap(8.w),
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(options[i].key),
              child: Container(
                padding: EdgeInsets.symmetric(vertical: 10.h),
                decoration: BoxDecoration(
                  color: selected == options[i].key
                      ? AppColors.shadowColorLight
                      : AppColors.cardColorLight,
                  borderRadius: BorderRadius.circular(16.r),
                  border: Border.all(
                    color: selected == options[i].key
                        ? AppColors.primaryColorLight
                        : AppColors.borderColorLight,
                  ),
                ),
                child: Column(
                  children: [
                    Text(
                      options[i].title,
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 13.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textColorLight,
                      ),
                    ),
                    Text(
                      options[i].rate,
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        fontSize: 12.sp,
                        color: AppColors.goldColorLight,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }
}
