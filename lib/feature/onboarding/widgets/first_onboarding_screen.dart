import 'package:elbarara/core/utils/app_colors_extension.dart';
import 'package:elbarara/core/utils/app_fonts.dart';
import 'package:elbarara/feature/onboarding/widgets/onboarding_page_layout.dart';
import 'package:flutter_gap/flutter_gap.dart';
import 'package:material_ui/material_ui.dart';

class FirstOnboardingScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return OnboardingPageLayout(
      title: "القرآن والتدبّر",
      description: "اقرأ المصحف، وتدبّر معاني الكلمات كلمةً كلمة، وطالع التفسير ومتشابهات الآيات في مكان واحد.",
      illustrationBuilder: (context, maxWidth, maxHeight) {
        // كل المقاسات نسبة من عرض الكارت عشان تفضل متناسقة على أي شاشة
        final scale = (maxWidth / 360).clamp(0.8, 1.3);
        return Container(
          width: maxWidth,
          padding: EdgeInsets.symmetric(
            horizontal: 16 * scale,
            vertical: 24 * scale,
          ),
          decoration: BoxDecoration(
            color: context.colors.primary,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  "ٱلْحَمْدُ لِلَّهِ رَبِّ ٱلْعَٰلَمِينَ",
                  style: TextStyle(
                    fontFamily: AppFonts.amiriFont,
                    fontSize: 28 * scale,
                    color: context.colors.onCard,
                    height: 1.8,
                  ),
                ),
              ),
              Gap(12 * scale),
              Row(
                children: [
                  _WordBox(
                    word: "رَبِّ",
                    meaning: "المالك المربّي",
                    scale: scale,
                  ),
                  Gap(8 * scale),
                  _WordBox(
                    word: "ٱلْحَمْدُ",
                    meaning: "الثناء الكامل",
                    scale: scale,
                  ),
                  Gap(8 * scale),
                  _WordBox(
                    word: "ٱلْعَٰلَمِينَ",
                    meaning: "كل المخلوقات",
                    scale: scale,
                  ),
                ],
              ),
              Gap(16 * scale),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8 * scale,
                runSpacing: 8 * scale,
                children: [
                  for (final label in const [
                    "تفسير",
                    "معاني الكلمات",
                    "متشابهات",
                  ])
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12 * scale,
                        vertical: 4 * scale,
                      ),
                      decoration: BoxDecoration(
                        color: context.colors.gold.withValues(alpha: 0.20),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        label,
                        style: TextStyle(
                          color: context.colors.gold,
                          fontSize: 12 * scale,
                          fontWeight: FontWeight.bold,
                          fontFamily: AppFonts.cairoFont,
                        ),
                      ),
                    ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}

class _WordBox extends StatelessWidget {
  const _WordBox({
    required this.word,
    required this.meaning,
    required this.scale,
  });
  final String word;
  final String meaning;
  final double scale;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        // من غير طول ثابت: بياخد على قد الكلام عشان ميتقصّش
        padding: EdgeInsets.symmetric(vertical: 10 * scale, horizontal: 4),
        decoration: BoxDecoration(
          color: context.colors.onCard.withValues(alpha: 0.10),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: context.colors.border),
        ),
        child: Column(
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                word,
                style: TextStyle(
                  fontFamily: AppFonts.amiriFont,
                  color: context.colors.onCard,
                  fontSize: 22 * scale,
                ),
              ),
            ),
            Gap(2 * scale),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                meaning,
                style: TextStyle(
                  fontFamily: AppFonts.cairoFont,
                  color: context.colors.gold,
                  fontSize: 12 * scale,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
