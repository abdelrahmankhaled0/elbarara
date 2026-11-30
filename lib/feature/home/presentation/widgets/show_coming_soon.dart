import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:material_ui/material_ui.dart';

// للحاجات اللي لسه شاشتها متعملتش
void showComingSoon(BuildContext context) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(
        content: Text(
          "قريبًا إن شاء الله",
          style: TextStyle(fontFamily: AppFonts.cairoFont),
        ),
        duration: const Duration(seconds: 1),
      ),
    );
}
