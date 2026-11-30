import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/core/utils/app_images.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart';

class AppTheme {
  static ThemeData get lightMode =>
      _build(brightness: Brightness.light, colors: AppColorsExtension.light);

  static ThemeData get darkMode =>
      _build(brightness: Brightness.dark, colors: AppColorsExtension.dark);

  // الوضعين نفس الشكل، الفرق في الألوان بس
  static ThemeData _build({
    required Brightness brightness,
    required AppColorsExtension colors,
  }) {
    return ThemeData(
      useMaterial3: true,
      brightness: brightness,
      scaffoldBackgroundColor: colors.bg,
      cardColor: colors.card,
      extensions: [colors],
      appBarTheme: AppBarThemeData(
        backgroundColor: colors.bg,
        scrolledUnderElevation: 0,
      ),
      colorScheme: ColorScheme(
        brightness: brightness,
        primary: colors.primary,
        onPrimary: colors.onCard,
        secondary: colors.gold,
        onSecondary: colors.text,
        error: Colors.red,
        onError: Colors.white,
        surface: colors.bg,
        onSurface: colors.text,
      ),
      dividerColor: colors.border,
      bottomSheetTheme: BottomSheetThemeData(backgroundColor: colors.bg),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: colors.text,
        contentTextStyle: TextStyle(
          fontFamily: AppFonts.cairoFont,
          color: colors.bg,
        ),
      ),
      bottomNavigationBarTheme: BottomNavigationBarThemeData(
        backgroundColor: colors.card,
        elevation: 0,
        selectedItemColor: colors.primary,
        unselectedItemColor: colors.muted,
        selectedLabelStyle: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 12.sp,
          fontWeight: FontWeight.bold,
        ),
        unselectedLabelStyle: TextStyle(
          fontFamily: AppFonts.cairoFont,
          fontSize: 12.sp,
          color: colors.text,
        ),
        type: BottomNavigationBarType.fixed,
      ),
    );
  }

  // الألوان الثابتة (نفسها في الوضعين)
  static const Color gradientStart = Color(0XFF0B3D26);
  static const Color gradientEnd = Color(0XFF1B6E47);
  static const Color kaaba = Color(0XFF1A1A1A);

  // نقشة النجوم الثمانية فوق التدرّج الأخضر (من الـ Design System: شفافية ٥–١٠٪)
  // بتتحط في BoxDecoration جنب الـ gradient: image: AppTheme.greenCardPattern
  static const DecorationImage greenCardPattern = DecorationImage(
    image: AssetImage(AppImages.starPattern),
    repeat: ImageRepeat.repeat,
    // الصورة مرسومة بدقة ×٣، فكل بلاطة = ٣٦ بكسل منطقي
    scale: 3,
  );
}
