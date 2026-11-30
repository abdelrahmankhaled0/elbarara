import 'package:elbarara/core/router/app_navigation.dart';
import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

// الهيدر اللي فوق الشاشات الفرعية: سهم رجوع + عنوان + عنوان فرعي في النص
class AppHeader extends StatelessWidget {
  const AppHeader({
    super.key,
    required this.title,
    this.subtitle,
    this.trailing,
  });
  final String title;
  final String? subtitle;
  // زرار اختياري في الناحية التانية (زي السماعة في المصحف)
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 56.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                title,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  fontSize: 18.sp,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textColorLight,
                  height: 1.3,
                ),
              ),
              if (subtitle != null)
                Text(
                  subtitle!,
                  style: TextStyle(
                    fontFamily: AppFonts.cairoFont,
                    fontSize: 11.sp,
                    color: AppColors.lightColorLight,
                    height: 1.2,
                  ),
                ),
            ],
          ),
          Align(
            alignment: AlignmentDirectional.centerStart,
            child: IconButton(
              onPressed: () => AppNavigation.pop(context),
              icon: Icon(Icons.arrow_back, color: AppColors.textColorLight),
            ),
          ),
          if (trailing != null)
            Align(alignment: AlignmentDirectional.centerEnd, child: trailing),
        ],
      ),
    );
  }
}
