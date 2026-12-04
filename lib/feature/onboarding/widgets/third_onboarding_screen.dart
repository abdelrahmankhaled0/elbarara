import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/onboarding/data/third_onboarding_screen_model.dart';
import 'package:elbarara/feature/onboarding/widgets/onboarding_page_layout.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:material_ui/material_ui.dart';

class ThirdOnboardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingPageLayout(
      title: "أدوات المسلم الشاملة",
      description: "مواقيت الصلاة، بوصلة القبلة، حاسبة الزكاة، والتقويم الهجري في تطبيق واحد.",
      illustrationBuilder: (context, maxWidth, maxHeight) {
        const spacing = 14.0;
        // ٤ مربعات (٢×٢): المربع على قد العرض أو الطول المتاح، أيهم أصغر
        final tile = math.min(
          (maxWidth - spacing) / 2,
          (maxHeight - spacing) / 2,
        );
        final scale = (tile / 160).clamp(0.75, 1.3);
        Widget tileAt(int index) {
          final item = data[index];
          final isLight = index == 1 || index == 2;
          return Container(
            width: tile,
            height: tile,
            padding: EdgeInsets.all(10 * scale),
            decoration: BoxDecoration(
              color: isLight ? context.colors.card : context.colors.primary,
              border: Border.all(color: context.colors.border),
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(
                  item.icon,
                  size: 30 * scale,
                  color: isLight ? context.colors.gold : Colors.white,
                ),
                Gap(8 * scale),
                FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Text(
                    item.lable,
                    style: TextStyle(
                      color: isLight ? context.colors.text : Colors.white,
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 14 * scale,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [tileAt(0), const Gap(spacing), tileAt(1)],
            ),
            const Gap(spacing),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [tileAt(2), const Gap(spacing), tileAt(3)],
            ),
          ],
        );
      },
    );
  }
}
