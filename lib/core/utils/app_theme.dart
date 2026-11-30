import 'package:elbarara/core/utils/app_colors.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData get lightMode {
    return ThemeData(
      useMaterial3: true,
      scaffoldBackgroundColor: AppColors.bgColorLight,
      cardColor: AppColors.cardColorLight,
      appBarTheme: AppBarThemeData(
        backgroundColor: AppColors.bgColorLight,
        scrolledUnderElevation: 0,
      ),

      colorScheme: ColorScheme.light(
        brightness: Brightness.light,
        primary: AppColors.primaryColorLight,
        onPrimary: AppColors.textColorLight,
        secondary: AppColors.goldColorLight,
        error: Colors.red,
        onError: AppColors.textColorLight,
        surface: AppColors.bgColorLight,
        onSurface: AppColors.textColorLight,
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: Colors.white,
        elevation: 0,
        selectedLabelStyle: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 12.sp,
          color: AppColors.textColorLight,
        ),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
