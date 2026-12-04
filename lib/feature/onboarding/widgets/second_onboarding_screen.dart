import 'dart:math' as math;

import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/onboarding/widgets/onboarding_page_layout.dart';
import 'package:elbarara/feature/onboarding/widgets/tasbih_ring_painter.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:material_ui/material_ui.dart';

class SecondOnboardingScreen extends StatelessWidget {
  const SecondOnboardingScreen({
    super.key,
    this.number = '٣٣',
    this.label = 'سبحان الله',
  });

  final String number, label;

  @override
  Widget build(BuildContext context) {
    return OnboardingPageLayout(
      title: "الأذكار والأدعية والسنن",
      description: "ورد يومي يرافقك، مع مسبحة إلكترونية ومكتبة أحاديث موثقة من أمهات كتب السنة.",
      illustrationBuilder: (context, maxWidth, maxHeight) {
        final scale = (maxWidth / 360).clamp(0.8, 1.3);
        // المسبحة على قد المساحة: مش أكبر من نص العرض ولا من نص الطول المتاح
        final ringSize = math.min(maxWidth * 0.55, maxHeight * 0.55);
        return Column(
          children: [
            SizedBox(
              width: ringSize,
              height: ringSize,
              child: CustomPaint(
                painter: TasbihRingPainter(
                  borderColor: context.colors.border,
                  goldColor: context.colors.gold,
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      number,
                      style: TextStyle(
                        fontFamily: AppFonts.cairoFont,
                        color: context.colors.primary,
                        fontSize: ringSize * 0.22,
                        fontWeight: FontWeight.bold,
                        height: 1.3,
                      ),
                    ),
                    Text(
                      label,
                      style: TextStyle(
                        fontFamily: AppFonts.amiriFont,
                        color: context.colors.muted,
                        fontSize: ringSize * 0.09,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Gap(20 * scale),
            Container(
              padding: EdgeInsets.symmetric(
                horizontal: 14 * scale,
                vertical: 14 * scale,
              ),
              decoration: BoxDecoration(
                color: context.colors.card,
                border: Border.all(color: context.colors.border),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 18 * scale,
                    backgroundColor: const Color(0XFFF4EDDC),
                    child: Icon(
                      Icons.format_quote_rounded,
                      size: 16 * scale,
                      color: context.colors.gold,
                    ),
                  ),
                  Gap(12 * scale),
                  Expanded(
                    child: Text(
                      "ٱلْكَلِمَةُ ٱلطَّيِّبَةُ صَدَقَةٌ",
                      style: TextStyle(
                        fontFamily: AppFonts.amiriFont,
                        fontSize: 20 * scale,
                        color: context.colors.text,
                      ),
                    ),
                  ),
                  Gap(8 * scale),
                  Text(
                    "البخاري",
                    style: TextStyle(
                      fontFamily: AppFonts.cairoFont,
                      fontSize: 12 * scale,
                      fontWeight: FontWeight.bold,
                      color: context.colors.primary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
